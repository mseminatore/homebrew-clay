# Installs the prebuilt release archives from github.com/mseminatore/clay.
# Updated by the clay release workflow (url/sha256/version); see README.md.
class ClayLang < Formula
  desc "Prototype-based, pure object-oriented language compiling to C or bytecode"
  homepage "https://github.com/mseminatore/clay"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.22/clay-0.3.22-macos-arm64.tar.gz"
      sha256 "1fbd513588daa478cab76f3967bfbacb61b7be1b298b0035c71b53d03893d2a8"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.22/clay-0.3.22-macos-x86_64.tar.gz"
      sha256 "7f7215d870db7abdb49fb626722808427ab2995ed3f6893be7f5b5db87844f93"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.22/clay-0.3.22-linux-arm64.tar.gz"
      sha256 "e98ddd4b1b6bf68070a76d10e1960a7829c04648ec792aa2d6ca3a49a3db4486"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.22/clay-0.3.22-linux-x86_64.tar.gz"
      sha256 "c3e48b1caac81d6b5de10f0227cd09fe3f115cc70175f9cb380dd53de053fa61"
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
