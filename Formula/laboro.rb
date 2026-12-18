class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.6.1/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "a5d125b339da9c2c565db2d67f17947771f460d30eb64cdbe7f4ef2285b3c504"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.6.1/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "c61c3a87b0bbe1a688fff791b51a3ccd5efb516b5e20fde3bf674616ed14e8b8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.6.1/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "760331ac1995f71850ad7ef115b054eb36d1c421a75e01616eb8b01699071ff2"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.6.1/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "8868415a7ed56140311b10a4cad5f15dff61b9164d450c714b8e393e717b8a42"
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
