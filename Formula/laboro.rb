class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.24.1/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "3ad15728826e70f51ed20bc7382b112f541625f33dfe84e6e91df8cdf411f2e6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.24.1/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "e123fdc7ddc6128561946ce315767acbc8f413b079ef4c3e899f6666671923bf"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.24.1/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "756567d0cc2fa5ca648723e4688d96fa3e36b04fbe07ed17f7925048b2803bae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.24.1/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a3663b4032f610d99a744540fb3165f1ee098bc5a00b12bf4e32b5c6f4084255"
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
