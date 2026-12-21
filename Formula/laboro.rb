class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.21.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "d4128f6416c082ac32cadd31d75fdb484d55feba625f04dc8d3920986b82016c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.21.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "130b5c3fff1f7b4b6f8321a4378a13610a873bd713a987fbaa7f226d67004a80"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.21.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3cf7e2e47e39e4c0672beb4b92dc8e644af10b2689737ee63c20c7ea72bd8fdd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.21.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "28be42041de1d015fa54a52ddefc4bb9a565367bffd684fe708204028264758e"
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
