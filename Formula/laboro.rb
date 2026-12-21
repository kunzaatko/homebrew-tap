class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.21.2/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "49113419839383e412d1bf85c17eef80c90c586c38816199106a28e008d432d1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.21.2/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "593dc4cc7dc69371ba72e4599ef5f8cdd1ebcb003fe9421df807586b26b4c2d5"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.21.2/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c1d96ba818fa6d2b014d9907ba16a1fad9fa4b960c65f097e8e291d2507dc0e0"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.21.2/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "aa6d1fef0f84d4ec53eb8abb66879cd43ca980453dfa50f02fc84c2c2095d3d5"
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
