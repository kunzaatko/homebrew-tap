class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.13.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "5988ee1ff5dc2abab9984605bfbdfc26f8deab1bc41a90b7588b0e9b73a9397d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.13.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "7be7b0261ea9122d6def4350cd1e69892211840f2f2fd9f9b8464ed3b5efbb4d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.13.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ae0a8188adb02e4c6211aeb5eb96a75ac2c56958e568d45c4b3de1f12b80741e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.13.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8ad59170c4efae6cdedb28c65df354a67dbb61d6fccb24b780075c77392325dd"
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
