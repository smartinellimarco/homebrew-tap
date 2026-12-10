class Gauchito < Formula
  desc "A Lua API to build your own terminal editor"
  homepage "https://github.com/smartinellimarco/gauchito"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.2.0/gauchito-cli-aarch64-apple-darwin.tar.xz"
      sha256 "5601f8872bd7e6bdd7141e5ca4568fe437c1cae33c2bc0d323a1b3ed7ffc08e4"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.2.0/gauchito-cli-x86_64-apple-darwin.tar.xz"
      sha256 "faa29ea2693ca4b6385b2fe1143a84ef503395ed479a5d3b818ed5a2cb4cbe32"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.2.0/gauchito-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "acbd0883a14e5f022bd33911bd797551697323bd2e65af06932bd157c79b4569"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.2.0/gauchito-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "6dbbf7d884041abdcf079b2a7bd4524f2acd441ac745a7014c6a65e878706b16"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-unknown-linux-gnu":  {},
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
      bin.install "gau"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "gau"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "gau"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "gau"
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
