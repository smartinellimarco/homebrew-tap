class Gauchito < Formula
  desc "A Lua API to build your own terminal editor"
  homepage "https://github.com/smartinellimarco/gauchito"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.1.0/gauchito-cli-aarch64-apple-darwin.tar.xz"
      sha256 "6d4abc171dd7f5ee8a80f20234345dd18bccbc6f07f1e634358a84c5d7c187e1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.1.0/gauchito-cli-x86_64-apple-darwin.tar.xz"
      sha256 "b9a218f79a4f25fdc7c2b47cc18a17f09a4f32c731423944e08c5be1a1e00b27"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.1.0/gauchito-cli-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "78a392abef44380959a5b27811427fd352f0d0b79a2b185d1e4d10385b93e617"
    end
    if Hardware::CPU.intel?
      url "https://github.com/smartinellimarco/gauchito/releases/download/v0.1.0/gauchito-cli-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "cdd62c9f0399003bd38f830814025c542fd36860f5799473a57a2ef24efef63b"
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
