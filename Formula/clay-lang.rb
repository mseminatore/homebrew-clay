# Installs the prebuilt release archives from github.com/mseminatore/clay.
# Updated by the clay release workflow (url/sha256/version); see README.md.
class ClayLang < Formula
  desc "Prototype-based, pure object-oriented language compiling to C or bytecode"
  homepage "https://github.com/mseminatore/clay"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.24/clay-0.3.24-macos-arm64.tar.gz"
      sha256 "fef2249021b9754f83d3e4b30ecd44b848aaf2320dc7316863ee5d882bd03847"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.24/clay-0.3.24-macos-x86_64.tar.gz"
      sha256 "0838c91a264afc2b73213e07be1cde0bc1dd98cb385944d59f0495c9cbdf9200"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.24/clay-0.3.24-linux-arm64.tar.gz"
      sha256 "2165a4b24d252271c89211e2e0a81bfb42edb4aa1af379ba5e88fd6e68808ea9"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.24/clay-0.3.24-linux-x86_64.tar.gz"
      sha256 "9846053d6e1b15a45303707b02a3dc3ba5aba3a94b3426156e7e42eac28cf8cb"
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
