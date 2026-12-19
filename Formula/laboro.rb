class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.11.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "f8f8fe5d8339330e0c3491b397096fc9e679b0d4a3368deab4768a557734a08e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.11.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "ae50afd95730db6c1454e9fc8580906db491ccc4d8a7bdffd5eea622672033b7"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.11.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c5a7c073f25d986012697dc5f073d8aaa929f53789dec9f45994364bfb2d763b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.11.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0a488012eca5920fa7c5fb2f783fa1b608a77ea7fbcaf896f019ad12b820a8d0"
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
