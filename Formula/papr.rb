class Papr < Formula
  desc "A keyboard-first terminal workspace for researchers"
  homepage "https://github.com/AfrozSaqlain/Papr"
  version "0.1.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.1/papr-tui-aarch64-apple-darwin.tar.gz"
      sha256 "f5648371546f0f6c0fa012f58737aad7d812d3e5262665f1b14959da211c58fd"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.1/papr-tui-x86_64-apple-darwin.tar.gz"
      sha256 "325ad26e9b2c298ea6dd96573ee1665e8693f89eda75f57a601fb5df4fbd6444"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.1/papr-tui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f176d75c451b659319bfc0903df786692b32647eb90459536fa6d918ad8d4040"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.1/papr-tui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3213ed679a2356ac6896f0bd1a1d6ecb9b91015e226d55f1a5643d9865b634a4"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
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
      bin.install "papr"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "papr"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "papr"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "papr"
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
