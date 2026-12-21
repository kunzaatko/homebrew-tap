class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.22.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "3dc68ea9c12d43257dbbcc4de9e06568ecc0e7a1267b70d47ec4ea3e47d3fee3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.22.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "28e50517731ce6a170273ce579ac24161c37075d2196899f527860ffd13f70b7"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.22.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2e59b291912d7afdb12a648bb96cc81feb572a560c13abeef1c17989c68f401d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.22.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6ddd5ca51dff09527af8394d2f9e944486d20fe481d950345c5cfefc88a83574"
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
