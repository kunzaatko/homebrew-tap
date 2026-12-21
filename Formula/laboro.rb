class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.21.1/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "56b4bc97423ce2ed37b7faeb1cc9335893130bb37187446b3c14179cba257790"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.21.1/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "149869c823b131e649ce81ec3628fe1f4ace43b636aff554017542650b3be7c8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.21.1/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4965b7aad7a1eaf39c26ce817eb79d41d10315f08f4fbb5da69dc2be39b7ac1a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.21.1/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "69436d147b394f66dec79e38f55d03c2ceff0fb2031a5c2bc83121ceafdd6e7c"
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
