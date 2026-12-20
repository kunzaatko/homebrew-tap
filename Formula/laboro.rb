class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.15.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "c355c718655d8a63e6178efa273b973ce5abb5e682e6a3c2397274882ce016b8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.15.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "b234f6b82a299f8c6f65250747df43f5da2c61425b06867ff69308a8eadf5e14"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.15.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3aa4f23ad608b04d9bb98709197bebc4f88c8cc082b4ef355f5e9d12ee1075f8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.15.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "d4963d7c2286aedf0ff3f34eadf12f03249ff9ab494741c7db0661f1788ba035"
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
