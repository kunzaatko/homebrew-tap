class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.18.3/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "c25b7235a0a66b9437e9d77003b79f4b55bad0aee4d9198e5bf29d894186bd01"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.18.3/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "fd78318df3affb0e0babf472d9fe7adf415c53d6a4c6c95c75fd6b2d12aef6bb"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.18.3/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f7a01f1a883ad292de5a0d1536f77e49d3d8a6edb8d16d5808760725636a11ee"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.18.3/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9abc719b625a453f824da931ba9b156e387aa66e4746feccbcb92b500ef02664"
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
