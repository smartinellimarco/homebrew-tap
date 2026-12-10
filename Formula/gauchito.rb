class Gauchito < Formula
  desc "A Lua API to build your own terminal editor"
  homepage "https://github.com/smartinellimarco/gauchito"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.1.1/gauchito-cli-aarch64-apple-darwin.tar.xz"
      sha256 "a88cdd7d7dce79ad10cc6b18d621e19fd5a8a2996ee28d14ee3a58daa9e92b68"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.1.1/gauchito-cli-x86_64-apple-darwin.tar.xz"
      sha256 "7175d04a87537b795d8a5069636cb762e1d9e3f393e6203d68db63701c36dd84"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.1.1/gauchito-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "f246d11bf4919701b35ea9e69200da3edb2014aa0e983e5d9629beb96c9874ae"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.1.1/gauchito-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "f06a26beb66fa844b7e567e5e877855cafcd95015de98bd7d2298e5293c1debe"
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
