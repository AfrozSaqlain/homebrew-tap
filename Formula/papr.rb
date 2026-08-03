class Papr < Formula
  desc "A keyboard-first terminal workspace for academic papers"
  homepage "https://github.com/AfrozSaqlain/Papr"
  version "0.1.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.0/papr-tui-aarch64-apple-darwin.tar.gz"
      sha256 "e76f8a5b7eb773e27c8acc57eff77022ffa5bc9267ae65270890eef02f98f5d9"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.0/papr-tui-x86_64-apple-darwin.tar.gz"
      sha256 "5e84cda3c816c1348efbeb48de0f7147b42c7054e95c9c9dc118bbc22fb90398"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.0/papr-tui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4f3c8731d24fc7a02b17fe3c24255553d410599f5201c7641be9cd88f931a34c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.0/papr-tui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bb8290fd0485283006d88d956c1e87d2a8ab483c860aee492a410d29842e6fa2"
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
