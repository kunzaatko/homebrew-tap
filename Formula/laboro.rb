class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.4.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "68972652ea23388492a8ede9c949ad8260a96a2ea89b03e1e7cbb925fc616ed8"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.4.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "aafccc80b11849c40a9af3f51fb7dc9a11b6c8c4194a3332bfbaaa44a83616d9"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.4.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b3288e016744819c6744fe8b237b2e44210bc3570f59b276eea455b87820ac6d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.4.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "1495cce87257e9799c91b4d8f75ec966dff67f681dee693f839ff3968901fbbf"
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
