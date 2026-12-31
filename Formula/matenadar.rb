class Matenadar < Formula
  desc "Typesetting engine for anything that prints, for people and agents"
  homepage "https://github.com/lvnr/matenadar"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lvnr/matenadar/releases/download/v0.7.0/matenadar-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "1cf8874181e4dd9ee4dce44d7622c711c618424bd30682022815859f8bc674a3"
    end
    on_intel do
      url "https://github.com/lvnr/matenadar/releases/download/v0.7.0/matenadar-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "258e07bb76195f715040c16e658dfefda18d1aa5b0523dbec97fa8bb3b192f0f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lvnr/matenadar/releases/download/v0.7.0/matenadar-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "059562715d297647874fc79df56d59b78b19187a8ebd75bbee1c6ea564020f4f"
    end
    on_intel do
      url "https://github.com/lvnr/matenadar/releases/download/v0.7.0/matenadar-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e4c5e583f86fc2376958ed1030d518e15b55752971e96e24ba7a072c4d44d575"
    end
  end

  def install
    bin.install "matenadar"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/matenadar --version")
  end
end
