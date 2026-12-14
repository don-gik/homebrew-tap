class Bf < Formula
  desc "A cranelift + hand-tuned compiler for brainfuck."
  homepage "https://github.com/don-gik/bf"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/don-gik/bf/releases/download/v0.1.0/bf-aarch64-apple-darwin.tar.xz"
      sha256 "aa81bcdae3f750ae19944c89eea8bdafc1aee65f6114de43c6f7b1482ed34227"
    end
    if Hardware::CPU.intel?
      url "https://github.com/don-gik/bf/releases/download/v0.1.0/bf-x86_64-apple-darwin.tar.xz"
      sha256 "9258e81568f66be352bc990020f6180cb5a0bac16fb5065ef64dd67f8986c46d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/don-gik/bf/releases/download/v0.1.0/bf-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "30cb49c8e81678544d5f8fc8512cdc208946e84b0d7027008e8750cd0ecaeb9b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/don-gik/bf/releases/download/v0.1.0/bf-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "2794ea92b120ad3087fafdb79ce55c58b9df28d20050d467102ae31e12d12bb0"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":              {},
    "aarch64-unknown-linux-gnu":         {},
    "x86_64-apple-darwin":               {},
    "x86_64-pc-windows-gnu":             {},
    "x86_64-unknown-linux-gnu":          {},
    "x86_64-unknown-linux-musl-dynamic": {},
    "x86_64-unknown-linux-musl-static":  {},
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
      bin.install "bf"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "bf"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "bf"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "bf"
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
