class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.19.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "a519d9fe57d0890dcf61045f8c57a63d133c531678b4516f375d1955277301d0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.19.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "ed9bd93455c4d4b9e71417cbac082f4fa2f88f8d56ae04986375ce6bb5151e99"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.19.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "5adfd35852725657108673de671a81def9a8e81cbcdad2e8675a6596509efd43"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.19.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "93885b458ae25ec8931c0ff65028ce582f08c24e67230b1b4fc8fc80b5466df7"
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
