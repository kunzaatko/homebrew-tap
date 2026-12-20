class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.16.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "39e55db57b3114c96785eb9590ca5a46c425d4b71ba4f52e53656cf51b73bf7f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.16.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "70d0d38b08fe8aba8dd061ac8dedd213327155bcb87194e133d7a3d3b72cd132"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.16.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d6ad9aecdc818574920e41170e414ebced021535e743d72e9cdb24d08624dd3f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.16.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6483409b09c0fe23783accabf8b9b14db28ccba108d6e3ea370b50f47a6eeb80"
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
