class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.18.1/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "7feaf6431e146027199787abccb672abb817d24aafe57c740debd6b3c3acc5b1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.18.1/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "b330a1855179fa8f84fdc219969b6086e57de9ed1dda733e3cf4efd8cd6b282b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.18.1/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "9288b40e84b0bacd4a2922be5cf95d1efe11ca0123672d17800f683a1f4aa03b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.18.1/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f80c1ea9b33914be6ff53c008db2d080168b09b708f328bf5d330a395558fb31"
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
