# Installs the prebuilt release archives from github.com/mseminatore/clay.
# Updated by the clay release workflow (url/sha256/version); see README.md.
class ClayLang < Formula
  desc "Prototype-based, pure object-oriented language compiling to C or bytecode"
  homepage "https://github.com/mseminatore/clay"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.19/clay-0.3.19-macos-arm64.tar.gz"
      sha256 "e33bc1a21defde3687475118aba13951bafedde5999f9f5e7a2473acdd5179dc"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.19/clay-0.3.19-macos-x86_64.tar.gz"
      sha256 "b067ca022a453a996b90e60c7b4df215b42f9bcdb8e84b2b73c14f4d0f5ae7ef"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.19/clay-0.3.19-linux-arm64.tar.gz"
      sha256 "d0b1a1380f0246f16c3bd0b177e5166672f2c0e51239105dba375ea4da21c068"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.19/clay-0.3.19-linux-x86_64.tar.gz"
      sha256 "6ab0f827f6088fa7c38247d77b8ebde95f1e099f5eeaaf68494ed53f871a7f04"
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
