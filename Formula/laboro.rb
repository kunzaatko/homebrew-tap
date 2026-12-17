class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.5.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "36097ade01b47eac67183c88720551368c4f99f39d7f8cbd54e595c1583bd89d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.5.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "fdf0345783c6830be1954cb134e2de911f46958fe1306701a47f52a57c8553fd"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.5.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "c2f0f731ccd7e16335713bb79170ce965063085fd3d08dec47b3e53137aa97f4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.5.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e48c46b8ad3232ebd985699715974c083af731e3c2b86144e22dece5baedfe20"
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
