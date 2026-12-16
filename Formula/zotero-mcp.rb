class ZoteroMcp < Formula
  desc "MCP server and RAG indexing pipeline for Zotero"
  homepage "https://github.com/kunzaatko/zotero-mcp"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/zotero-mcp/releases/download/v0.2.0/zotero-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "8cd6088ccf9db968104dddd76afea7a8250e678845e3db9beb5895e00f28e023"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/zotero-mcp/releases/download/v0.2.0/zotero-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "63ab99dfc4723820f8c812e1a2dfc8f4138847522c553c6f4b0951bc046a6d07"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/zotero-mcp/releases/download/v0.2.0/zotero-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3534ea4deb9c7098fee5c9fced4fe9df2e60800f543d6b7810c113ff5bb396e4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/zotero-mcp/releases/download/v0.2.0/zotero-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "eeb5f894afcd7732e9bd1d185a1d9a91802d40c4c85e49026f76cb22aa32cbe4"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "zotero-mcp"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "zotero-mcp"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "zotero-mcp"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "zotero-mcp"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
