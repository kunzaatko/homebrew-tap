class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.17.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "ace15c1c882a8c0ead59eb4df2ce604cd5b3af8bac217d338f3515deba0c262d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.17.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "a5ce8f1d485837fa7308b511b7bd555845fdf80b8ef893e90b82905136a22c5e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.17.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "3d8f2922e936095bd54fb916a991ff5c9bb15ce929dc4c2583ea90a8311c19f0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.17.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9aa7d18cbf0ebf6bc9813d26857f05e92c34546bf9bda4d01535617fa7af25cf"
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
