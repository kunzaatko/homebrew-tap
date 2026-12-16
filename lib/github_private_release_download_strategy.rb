# typed: strict
# frozen_string_literal: true

require "download_strategy"
require "time"

# Downloads a release asset from a GitHub repository that may be private.
#
# The formula `url` stays a normal release-download URL:
#   https://github.com/<owner>/<repo>/releases/download/<tag>/<asset>
# Instead of fetching it directly (which GitHub answers with 404 when the
# repository is private), the strategy resolves the asset through the
# GitHub API and streams it from the release-assets endpoint.
#
# Credentials are resolved exactly like Homebrew resolves them for its own
# GitHub API calls (GitHub::API.credentials):
#   1. the HOMEBREW_GITHUB_API_TOKEN environment variable (fine-grained
#      token with Contents: Read-only access to the repository, or a classic
#      token with the `repo` scope)
#   2. the token of an authenticated `gh` CLI
#   3. a github.com password stored in the macOS keychain, if it is a token
#
# The token is only ever sent to api.github.com: curl drops the
# Authorization header when it follows the redirect to the signed asset URL
# on a different origin.
class GitHubPrivateRepositoryReleaseDownloadStrategy < CurlDownloadStrategy
  GITHUB_RELEASE_URL = %r{
    \Ahttps://github\.com/
    (?<owner>[^/]+)/(?<repository>[^/]+)
    /releases/download/(?<tag>[^/]+)/(?<filename>.+)\z
  }x

  # Resolve download metadata through the GitHub API instead of a HEAD
  # request to github.com, which cannot authenticate API tokens and answers
  # 404 for private repositories. `is_redirection` is false because the
  # actual download below goes straight to the API endpoint, so Homebrew
  # keeps any Authorization headers instead of dropping them for a
  # cross-origin redirect it never sees.
  def resolve_url_basename_time_file_size(url, timeout: nil)
    [url, filename, Time.parse(asset["updated_at"]), asset["size"], asset["content_type"], false]
  end

  # Stream the asset from the release-assets API endpoint. `curl` follows
  # the redirect to the signed URL and drops the Authorization header when
  # crossing origins, so the token only ever reaches api.github.com.
  def _fetch(url:, resolved_url:, timeout:)
    headers = ["Accept: application/octet-stream"]
    token = GitHub::API.credentials
    headers << "Authorization: token #{token}" if token

    curl_download(
      asset["url"],
      to:      temporary_path,
      timeout: timeout,
      header:  headers,
      secrets: Array(token),
    )
  end

  private

  def owner = url_match[:owner]

  def repository = url_match[:repository]

  def tag = url_match[:tag]

  def filename = url_match[:filename]

  def url_match
    @url_match ||= GITHUB_RELEASE_URL.match(url)
    return @url_match if @url_match

    raise CurlDownloadStrategyError.new(url, "URL is not a GitHub release download URL")
  end

  def asset
    @asset ||= begin
      found = release["assets"].to_a.find { |candidate| candidate["name"] == filename }
      unless found
        message = "release #{tag} of #{owner}/#{repository} has no asset named #{filename}"
        raise CurlDownloadStrategyError.new(url, message)
      end

      found
    end
  end

  def release
    @release ||= begin
      if Homebrew::EnvConfig.no_github_api?
        message = "HOMEBREW_NO_GITHUB_API is set, but resolving this asset requires the GitHub API"
        raise CurlDownloadStrategyError.new(url, message)
      end

      GitHub::API.open_rest(
        "https://api.github.com/repos/#{owner}/#{repository}/releases/tags/#{tag}",
        scopes: ["repo"],
      )
    end
  rescue GitHub::API::Error => e
    raise CurlDownloadStrategyError.new(url, <<~EOS)
      could not resolve release #{tag} of #{owner}/#{repository}: #{e.message}
      If the repository is private, provide GitHub credentials with read access:
      set HOMEBREW_GITHUB_API_TOKEN, or authenticate `gh`, or store a token in the macOS keychain.
    EOS
  end
end
