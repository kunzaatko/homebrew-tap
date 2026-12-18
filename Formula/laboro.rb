class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.9.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "3ae8fb57c0b763b902bcfcd76ffb3548a496f568fb4656f62938ae1a87906772"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.9.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "dc95a039fba51fd5883ff18695ef810daa0af37199230b67f566702f71656476"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.9.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "30bc5124406791f1181be8dede8050f261888ec95918143a2c74f89f2d733922"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.9.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "daf5e930e17b28bc296f0279c60ff380b525d1bd90fc99980be8fcdaf2bc7883"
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
