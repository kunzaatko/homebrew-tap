class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.18.4/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "a73a198ed0ff8760cd1c340bb5fe44d68d660ffc24a8d18e8cbbf324d796ce68"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.18.4/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "dc628b378bb03866d460bbe681a48c31940c90693fd7cdb394f266704ad19489"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.18.4/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "ef1d5bf6ccb1c79650b0079c19f1371b1f0aa9bfb0708b306cb44508c7e1400e"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.18.4/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "75b8c6a486aa87064ca416d83a0131164afc35dd846d759cbd912658f02a8df6"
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
