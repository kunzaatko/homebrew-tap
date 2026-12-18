class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.7.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "8d67bcc8c4ddcdadbc9db9e8eab52282eff251f820af105ebe39f4b4310b9087"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.7.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "9435704a4de0b4c634539ed3f8d6c3d8dd43c4aba942edfafaa4e1619b752fa3"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.7.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a3a08c9e328021d4f71ca207aa587b0308ab9b74e97e525ad90fd25fbdc04f57"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.7.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3b154c58ffb04722863d26293d90f851156a1cc8e220d75689e13e4fab7eabef"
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
