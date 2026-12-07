class Matenadar < Formula
  desc "Typesetting engine for anything that prints, for people and agents"
  homepage "https://github.com/lvnr/matenadar"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/lvnr/matenadar/releases/download/v0.4.1/matenadar-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "b4e449fc45b698a034d5d8f657949eda4d4e3d2d9664e3be0f67f01afdc750f1"
    end
    on_intel do
      url "https://github.com/lvnr/matenadar/releases/download/v0.4.1/matenadar-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "c2398d55a49612169b5e758d5dfb662f2fb7f5ab8263db1cd85fc8c6b761dd6d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/lvnr/matenadar/releases/download/v0.4.1/matenadar-v0.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a31bcdf2e6ea0510d3880187af2fb57f6b83328c1c3a570f5459b67f9291884"
    end
    on_intel do
      url "https://github.com/lvnr/matenadar/releases/download/v0.4.1/matenadar-v0.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1103cb45223009c9b4e31c0b8f9fb127e763656272c382a717accf5aef359795"
    end
  end

  def install
    bin.install "matenadar"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/matenadar --version")
  end
end
