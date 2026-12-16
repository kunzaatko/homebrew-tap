# Kunzaatko Tap

## Formulae

- `laboro`: Zotero research workflows over MCP, with a semantic index of your
  library's PDFs (<https://github.com/kunzaatko/laboro>). Formerly `zotero-mcp`;
  existing installs are migrated by `brew upgrade`.

## Release downloads

`laboro` downloads its release assets through the GitHub API using
[`lib/github_private_release_download_strategy.rb`](lib/github_private_release_download_strategy.rb).
No credentials are needed while the repository is public. If it is
private, make GitHub credentials with read access to it available:

- set `HOMEBREW_GITHUB_API_TOKEN` to a fine-grained token with
  `Contents: Read-only` access to the repository (or a classic token with
  the `repo` scope), or
- authenticate the `gh` CLI (`gh auth login`), or
- store a token as the github.com password in the macOS keychain.

Homebrew resolves credentials in that order, and a token is only ever
sent to `api.github.com`.

## How do I install these formulae?

`brew install kunzaatko/tap/<formula>`

Or `brew tap kunzaatko/tap` and then `brew install <formula>`.

Or, in a `brew bundle` `Brewfile`:

```ruby
tap "kunzaatko/tap"
brew "<formula>"
```

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).
