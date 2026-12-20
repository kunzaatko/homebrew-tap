class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.18.2/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "de933ec63d12440c214e3a00367d6b53a4bdf9280b1f9caa8c4c95a7faf4b8c0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.18.2/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "80732dc171cdbab1a067fa58a91466c2fbf48a629c2db413754edb1742c771a9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.18.2/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e0d79b300b88e63d34683731868c3af40a3c47507ea105eef84361ac35e81501"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.18.2/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "93fa6e98c7026bb4dcfa2d9956ba7e01cb29ca81faf14c538c20f5d5c8c7f325"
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
