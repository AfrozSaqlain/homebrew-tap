class Papr < Formula
  desc "A keyboard-first terminal workspace for researchers"
  homepage "https://github.com/AfrozSaqlain/Papr"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.2/papr-tui-aarch64-apple-darwin.tar.gz"
      sha256 "4112eb3bf93ca14971d5e211a9dfc01413e72ddd92b59b20f6456d74a50b56ba"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.2/papr-tui-x86_64-apple-darwin.tar.gz"
      sha256 "b7205ed57d79d1e9cccd067872823241c12b0c0c7023e87cf13979957f48acd6"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.2/papr-tui-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "957f82ec2174ee2bfbd8293d3781edc258f8f2b825983f13cf9f0c94bd22b60c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/AfrozSaqlain/Papr/releases/download/v0.1.2/papr-tui-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "599fa54d09f9f6a509830603b866de58d4a87e14c0ef7e4ce8a6f2f7fab2d046"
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
