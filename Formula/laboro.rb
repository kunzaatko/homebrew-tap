class Laboro < Formula
  desc "Zotero research workflows over MCP, with a semantic index of your library's PDFs"
  homepage "https://github.com/kunzaatko/laboro"
  version "0.14.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.14.0/laboro-aarch64-apple-darwin.tar.xz"
      sha256 "c675039a805e8384210ab0590d714696d19456fead1db66c4484143eb46580eb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.14.0/laboro-x86_64-apple-darwin.tar.xz"
      sha256 "7417f88346999019b8af70e18bcfe45bb8d853a975c597b33e5819a810cd5007"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.14.0/laboro-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2b1e87155bfa1fb02257024c2ba14a1b98b29313de2b2ad78ec80eea3c2c41c1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/kunzaatko/laboro/releases/download/v0.14.0/laboro-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "49a9d93de136f04a04cb24b459816347959a24feca91165565f37be29a351de8"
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
