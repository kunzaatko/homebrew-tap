class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.25.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "cc5cd134a8b5a5122b61d78779078b07c35d22a3c73db51453f47e829bb7262d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.25.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "39e84bdd13cd83b08dc157be5a912fa9d33b57422a278f88181148afd08984cf"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.25.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "134b420046073d909668e2091c04f69b45ca3d0c21c3de8e22f8bc18003e5423"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.25.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6cb3b961ee170e67f12fc6a008c19f6708915d197b2124d85320a066b9534fa2"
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
