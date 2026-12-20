class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.13.1/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "912d79028b427d38bb5f1e6e67176dc01e260ae8ab8fdc82dd7149666e03a15b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.13.1/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "9a4942e402c76df7184ae66037be8774464622878e2a6f9cd69ff4e7c852e798"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.13.1/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ac02b5b657a5e5fbc6d69b16dd1d7f5ad87c2f7bc2529549e9a061ec21c49e1c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.13.1/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "aa70fee17b8098fcbacb92e1f8d957991b1583c4a4313e4fc9aae44d6c9a8727"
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
