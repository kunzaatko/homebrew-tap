class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.20.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "ea8f04fdda0ba3bb3df11818209393d2b716ffa0d38116b046ff4b24cfed91cd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.20.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "96ace06589b875cafd3aafcbf103214cff7a9b27b71aeb7b60496c26b5ee8a65"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.20.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ba02ab0a424893db6b7cd1a7716578d548039ed655a3ef2dcf5a77222537a922"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.20.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "bd5e1885342371b6175392327a4d0c9343dedc92831b6c2ad4bc8e1eb540988b"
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
