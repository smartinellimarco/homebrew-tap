class Gauchito < Formula
  desc "A Lua API to build your own terminal editor"
  homepage "https://github.com/smartinellimarco/gauchito"
  version "0.3.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.3.3/gauchito-cli-aarch64-apple-darwin.tar.xz"
      sha256 "5e0f93b65a3a67b88b619157b607a5180a9f45b200fd05a92e614a317ab4e507"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.3.3/gauchito-cli-x86_64-apple-darwin.tar.xz"
      sha256 "13f777108e08b1cf003c5e5f3aec220ba5b83ddddc1feb1f0557d3d99a35c662"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.3.3/gauchito-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "011e58699c09f10ae552f77f5eb5822e76d6be03673daa3a770623a8f047d16d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.3.3/gauchito-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "9c9b44a842999b9aae50b32248da3f4898ccd9243e933a48c0d188721079a444"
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
