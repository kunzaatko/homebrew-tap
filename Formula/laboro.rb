class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.24.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "6f066747e57ce4a21e08ffadfed85641f5d0cf1b7c47062a29c895701cdba651"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.24.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "da1ed004be4db666ef10d7627ebc6854a0d9041f2e409279d6ceedf6adb5f53c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.24.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "18aa58ef937129b4ca0ee823fd57e7a8a1304472badc8619247b65af3b19de8a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.24.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "c59daf5b3dc8fb64e2586bd6bc68325966b6b81feb0a9a29e6e4709609479a05"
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
