class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.10.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "7c63bd5e70d42c28e115d14c48d0b9d34189a5b1b4781f739ddc4b75033f8a2b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.10.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "1fc5b37fd6f0847ea50edd41b61da24db07e3c7388eee40d4e27e4db949684db"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.10.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "bc288cb49de715159bdf2b672bedaa92b1ed45c0c971df3ecf62d480fdc729bb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.10.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e674a298e7e5ebdea19459d584c0258bcde714bab34cd0bdab44819b18c5db29"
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
