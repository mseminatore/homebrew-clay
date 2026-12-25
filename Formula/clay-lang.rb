# Installs the prebuilt release archives from github.com/mseminatore/clay.
# Updated by the clay release workflow (url/sha256/version); see README.md.
class ClayLang < Formula
  desc "Prototype-based, pure object-oriented language compiling to C or bytecode"
  homepage "https://github.com/mseminatore/clay"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.25/clay-0.3.25-macos-arm64.tar.gz"
      sha256 "d33e0a4246ecb3af5bd6d45b12c2787519e81eb56072d912a5f9160b70d993b3"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.25/clay-0.3.25-macos-x86_64.tar.gz"
      sha256 "a9eb5ddb922514f43202d64460ddb6717dd93adc79002a24e02ff161851080f1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.25/clay-0.3.25-linux-arm64.tar.gz"
      sha256 "e956a22ebe96c5b0e418e2f0f09c482ba5d977fb523f9b54054e319ec5f4be4e"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.25/clay-0.3.25-linux-x86_64.tar.gz"
      sha256 "2195ba1aa7b9ae93fe0e3616566e039bf54b4d47861e7b86e141d435276f2f2c"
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
