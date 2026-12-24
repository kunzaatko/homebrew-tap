class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.24.2/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "579f21ffa8131ddb8db47d944c9319c016db93d8e09d75c340d5425a555ada5d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.24.2/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "98ecd3b88623910c4c909c18e13acc27dbc9ee0275b978bad9848a5b38ffee5b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.24.2/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "12a4872d45145fbc283ea2e30faaa19e5817e43941547599ae190d8a2efc402d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.24.2/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2a578d9ef085aa03a32e54fad992840f63963975354d6aa0fb88940254895ce9"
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
