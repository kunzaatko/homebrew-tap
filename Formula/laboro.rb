class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  version "0.8.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.8.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "8999a44ef8615d30fd80db4d51204f5b04b7415ffcc0511efb7e4ab16f6098f9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.8.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "4f43d1f0eb8dd0ec8b9b85c14d8c73e4598b87292b8c627295e2637e64c92d94"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.8.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f587efd6c6ec6d532f5cd2ce9ade0fa0c293aefa75fc71bb2a05f51215bed7ac"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.8.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "0612c1fa257f1c58c17149089bbb651eddf32d47470986099779fa8972e5ec07"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-pc-windows-gnu":              {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "laboro"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "laboro"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "laboro"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "laboro"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
