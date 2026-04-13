class ChromePerfReader < Formula
  desc "CLI that parses Chrome DevTools heap snapshots, traces, and Lighthouse reports into human- and LLM-friendly summaries"
  homepage "https://github.com/nixuuu/chrome-perf-reader"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/nixuuu/chrome-perf-reader/releases/download/v0.2.0/chrome-perf-reader-aarch64-apple-darwin.tar.xz"
      sha256 "7ac3a09f56d1942c1b6f53ebec1ae6a1382ab03ccabd644cfbab6b9a339f61f7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nixuuu/chrome-perf-reader/releases/download/v0.2.0/chrome-perf-reader-x86_64-apple-darwin.tar.xz"
      sha256 "aef09c6b858cecd93e070fc7c9ec2ced9ee5fe6e98486254885b6693e8779063"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/nixuuu/chrome-perf-reader/releases/download/v0.2.0/chrome-perf-reader-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "544048e006185dfc38fe877895954bc6e6384d911f88b9d4ef948f50b4de8cee"
    end
    if Hardware::CPU.intel?
      url "https://github.com/nixuuu/chrome-perf-reader/releases/download/v0.2.0/chrome-perf-reader-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "b15928afaf76a9eab99f79eeef568bdcb9413dbf2af4b184ad1cda759c168bfe"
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
    bin.install "chrome-perf-reader" if OS.mac? && Hardware::CPU.arm?
    bin.install "chrome-perf-reader" if OS.mac? && Hardware::CPU.intel?
    bin.install "chrome-perf-reader" if OS.linux? && Hardware::CPU.arm?
    bin.install "chrome-perf-reader" if OS.linux? && Hardware::CPU.intel?

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
