# Installs the prebuilt release archives from github.com/mseminatore/clay.
# Updated by the clay release workflow (url/sha256/version); see README.md.
class ClayLang < Formula
  desc "Prototype-based, pure object-oriented language compiling to C or bytecode"
  homepage "https://github.com/mseminatore/clay"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.20/clay-0.3.20-macos-arm64.tar.gz"
      sha256 "959215e3ae7698921f5812180260a4932c53c287791c597cd4cc551bcfbddaa6"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.20/clay-0.3.20-macos-x86_64.tar.gz"
      sha256 "1dad697df651aad2f73e3a30d2f674600e3ede999ba1b2dde0e3503942cf212c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.20/clay-0.3.20-linux-arm64.tar.gz"
      sha256 "dc8f7fd67fabdc6901e3b0fbc83adf4db87a805f046ed4ca263b95a224cd5378"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.20/clay-0.3.20-linux-x86_64.tar.gz"
      sha256 "e07920fc916fa29d9e697a0188832a71ae63e052075a35a3ebb037c4653d711a"
    end
  end

  def install
    # The archive is bin/clay + lib/clay/{stdlib,web,native} + share/doc/clay;
    # clay finds lib/clay relative to its resolved (Cellar) path.
    prefix.install Dir["*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clay --version")
    (testpath/"t.clay").write <<~CLAY
      import("stdlib/json")
      (Json stringify([1, 2])) println
      (3 + 4) println
    CLAY
    assert_match "7", shell_output("#{bin}/clay t.clay")
    system bin/"clay", "--compile", "-o", "t", "t.clay"
    assert_match "7", shell_output("./t")
  end
end
