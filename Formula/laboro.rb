class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.22.1/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "a069d08b476fb6f5c9a14bdd92844849e65e4dc640ed3f618b02e2c2ae628155"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.22.1/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "462f1c39f291c9bc295b5dc71cb42b943ce48611ba3b21373f2b566e1f1a8c52"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.22.1/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e2f6d9be395265c8d2e43d15a79a0808981851c697569b6e8aa91d04397caf5c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.22.1/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c9cfd306210fd5ab56273759fb343eece4e001e09e25d49225b56215030dc9c7"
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
