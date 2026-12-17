class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.6.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "bb822b2782dc07f0dca2a4e57d14d1587ed0db0f15696dd763d1f35b0674dfa3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.6.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "fcea18d12e1da2da69a50b54b715565f0a2b402c1de037ec875b21228c392348"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.6.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f5cdba0c6d7bcd0ba52a1f5c49616836f8cf29f989a13824c84eae0a13fadf08"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.6.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1d5e284104a0e02ea63fe7a0834bee20c5c11afa3663430a17e73c8262af7111"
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
