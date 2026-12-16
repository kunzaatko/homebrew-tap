class ZoteroMcp < Formula
  desc "MCP server and RAG indexing pipeline for Zotero"
  homepage "https://github.com/kunzaatko/zotero-mcp"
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

  def install
    bin.install "zotero-mcp"
    generate_completions_from_executable(bin/"zotero-mcp", shell_parameter_format: :clap)

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end

  test do
    system bin/"zotero-mcp", "--help"
  end
end
