class Papr < Formula
  desc "A keyboard-first terminal workspace for academic papers"
  homepage "https://github.com/AfrozSaqlain/Papr"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.0/papr-tui-aarch64-apple-darwin.tar.gz"
      sha256 "116ec3c492d22475381bb1aec2d489d730ef4179431594af45c8a8351025ceb1"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.0/papr-tui-x86_64-apple-darwin.tar.gz"
      sha256 "cdfeb244d9fa016220c28711b5299a48230d413d259ec33266d1f4d0a1e4855d"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.0/papr-tui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0a62739fd86035ae89ff266927dacfcaeaeb3038c63ab91cc2de9a9d19663614"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.0/papr-tui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f317c4f0c9549951fd1e33fb15567fdf2c7fe000895711956098370722d39b5b"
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
    bin.install "papr" if OS.mac? && Hardware::CPU.arm?
    bin.install "papr" if OS.mac? && Hardware::CPU.intel?
    bin.install "papr" if OS.linux? && Hardware::CPU.arm?
    bin.install "papr" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
