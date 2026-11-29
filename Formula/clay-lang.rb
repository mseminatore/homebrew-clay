# Installs the prebuilt release archives from github.com/mseminatore/clay.
# Updated by the clay release workflow (url/sha256/version); see README.md.
class ClayLang < Formula
  desc "Prototype-based, pure object-oriented language compiling to C or bytecode"
  homepage "https://github.com/mseminatore/clay"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.15/clay-0.3.15-macos-arm64.tar.gz"
      sha256 "535f480b46cca7200ad7ecfa9622697dfbadfe6b1afc71cca2c59855b24e1327"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.15/clay-0.3.15-macos-x86_64.tar.gz"
      sha256 "ada9d59098941d185db2d802672c268be0f7e28186bd579ec5479811264873cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.15/clay-0.3.15-linux-arm64.tar.gz"
      sha256 "01e10098f6c036f9fc86bf4a8021694f059858297ca9efdb0b6a39d81f1fb0c8"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.15/clay-0.3.15-linux-x86_64.tar.gz"
      sha256 "8e285a1b668ec7b1bb1c91041835d7544c4de2031d5477ceaa73c5c2df7dff77"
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
