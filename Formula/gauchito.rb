class Gauchito < Formula
  desc "A Lua API to build your own terminal editor"
  homepage "https://github.com/smartinellimarco/gauchito"
  version "0.3.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.3.2/gauchito-cli-aarch64-apple-darwin.tar.xz"
      sha256 "b41144584ca8acccdc5a1ef57ad2b5685a85db9a3f294d1b2d36acb10c57147d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.3.2/gauchito-cli-x86_64-apple-darwin.tar.xz"
      sha256 "a5ebb7f79be5b40b3513a7923f511164f33aad1a236f196c17eb4b78527f3b5e"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.3.2/gauchito-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "2ab99c9490cf2393b8ccacbee19486a545bf6a65b7dd62a665c7cceddb68f542"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.3.2/gauchito-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "28341de5ad25f34163e2d1a2723d1cc0a4ab3a0d7f8148ae14ce105dff54c900"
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
