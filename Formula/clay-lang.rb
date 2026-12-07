# Installs the prebuilt release archives from github.com/mseminatore/clay.
# Updated by the clay release workflow (url/sha256/version); see README.md.
class ClayLang < Formula
  desc "Prototype-based, pure object-oriented language compiling to C or bytecode"
  homepage "https://github.com/mseminatore/clay"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.18/clay-0.3.18-macos-arm64.tar.gz"
      sha256 "dc0eef86292f6d3a88079e4c0ee7ddedf3984bfbbb5d49cf599511de2b2d922d"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.18/clay-0.3.18-macos-x86_64.tar.gz"
      sha256 "324df0c05e20698c0f762c04bb8ca726c9fa0b9cdefb758119077cd0d3ba714c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.18/clay-0.3.18-linux-arm64.tar.gz"
      sha256 "6f039c4d67c27447b29d173057c7e03721e020e8a96603d5a5aeb1247a8a66cd"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.18/clay-0.3.18-linux-x86_64.tar.gz"
      sha256 "f525b12eb9b6919594def21e170da9d8873c0d859f9aecb33d5ac6d7faaed15b"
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
