class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.12.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "bd3ac0d490e613bcc89461886c0967724ba5371a963e148c0909cb0d0440912c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.12.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "f0ac9de62c49ea875adbfff98f4358570bb87eeb0a5abbeb6da7b6ccf7971d11"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.12.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "82946c11f943c104083fb705801a6b43481a41321ff93ffdded07eed611511f7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.12.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "4e4922932b1aa4fb2e42a21ed4217f839275bc03fad049c4615d9b5f1a303b96"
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
