require_relative "../lib/github_private_release_download_strategy"

class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.3.0/laboro-aarch64-apple-darwin.tar.xz",
          using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "520865efa05b74263dd4bdd078849486302565d80eefd4f7fe773365d748c1dc"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.3.0/laboro-x86_64-apple-darwin.tar.xz",
          using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "f589633179a60acfb3faa6ecc4d08e6eab4ec2b3ddf8526510bb61ece51f20a7"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.3.0/laboro-aarch64-unknown-linux-gnu.tar.xz",
          using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "3d8e68218d9d20608d65620fb6b0e5171916286c11aadaf2acb54fa4febab136"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.3.0/laboro-x86_64-unknown-linux-gnu.tar.xz",
          using: GitHubPrivateRepositoryReleaseDownloadStrategy
      sha256 "cf973721765c52982f4ed5dcd7e129a86cde1da5cb320af16ffbf12d91b020be"
    end
  end
  license "MIT"

  def install
    bin.install "laboro"
    generate_completions_from_executable(bin/"laboro", shell_parameter_format: :clap)

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end

  test do
    system bin/"laboro", "--help"
  end
end
