class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.19.1/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "95ae01041e4348c69f9f432e29ea5cfa51a2e20c16cb82d7bbbe4f431784d00d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.19.1/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "c2ed4fd90974701a343c935a3c7575798fca7f769ff4d145f1a28ff297ab5255"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.19.1/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "445134619fed2753a9970cec58a1d0d3df5de81e308e5c0a8323253c3bef6168"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.19.1/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9a791f0d6be20c424a0dff4f4ef3ae2a10089b0802b1deb33edcd3d00c5f6d3d"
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
