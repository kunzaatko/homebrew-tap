class ZoteroMcp < Formula
  desc "MCP server and RAG indexing pipeline for Zotero"
  homepage "https://github.com/kunzaatko/zotero-mcp"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/zotero-mcp/releases/download/v0.1.0/zotero-mcp-aarch64-apple-darwin.tar.xz"
      sha256 "94e0af1711a3a4cdf89628a231bff31faa9b0dfc6f56d40451fdb67dd3fdca51"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/zotero-mcp/releases/download/v0.1.0/zotero-mcp-x86_64-apple-darwin.tar.xz"
      sha256 "86003132049262cb878b6ac6ec2641aee0fa33e897df2eaf4290ce8085ffa3ea"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/zotero-mcp/releases/download/v0.1.0/zotero-mcp-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "6fc1259d2d947ab401e57e0c899e7ee06b3739f4243cd6da678d286db5460d41"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/zotero-mcp/releases/download/v0.1.0/zotero-mcp-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8f32e68a9b4b6a7109d701e6aae7bb4e204b80bf443bde119ed50e158b0e60d8"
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
