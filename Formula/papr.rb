class Papr < Formula
  desc "A keyboard-first terminal workspace for researchers"
  homepage "https://github.com/AfrozSaqlain/Papr"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.3/papr-tui-aarch64-apple-darwin.tar.gz"
      sha256 "d81bb3e2b31c69a73dd323fb444ca106f090b363f2fd33f4cdcce37a888bfde3"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.3/papr-tui-x86_64-apple-darwin.tar.gz"
      sha256 "cd8e840783c23b27128be9554a3045f0b1d8346f584c92603695fdfe96436914"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.3/papr-tui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "427a21224f0650e4fc9a03b42838aa620f227e3a0b95a4550157e1923d5388ee"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.3/papr-tui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "62a684644035eeff8d75f35d0e3af9f1b3a42d74f06037d2badac0cac1218dfa"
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
  test do
    assert_match "papr #{version}", shell_output("#{bin}/papr --version")
  end
end
