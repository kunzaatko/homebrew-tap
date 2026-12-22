class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.23.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "ba5fc77c92ea89e0f34abda70decd0151051fb9960d4e97d9d39e871a48fb188"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.23.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "09ea42aaf5b83c9eda4072a3e25dc51f62fe88e9331e6ac29252ae76042b22dd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.23.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f27b43107d99d8bffe10f727fff62022fd1f2517fd0fd1243d7e172f9077cdb4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.23.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3bc5ecd6968f09c255355c26f028eba9aa309a5a34c08038d72984a63e751e95"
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
