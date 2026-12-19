# Installs the prebuilt release archives from github.com/mseminatore/clay.
# Updated by the clay release workflow (url/sha256/version); see README.md.
class ClayLang < Formula
  desc "Prototype-based, pure object-oriented language compiling to C or bytecode"
  homepage "https://github.com/mseminatore/clay"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.23/clay-0.3.23-macos-arm64.tar.gz"
      sha256 "183e4a24d2eb742677cb1355ba564d1959899aa824af53016a414f197163bf05"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.23/clay-0.3.23-macos-x86_64.tar.gz"
      sha256 "9a59271bd20040b9e7fafc09dd519c6e18a5cbf60467bb527a19cf41f09f128f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.23/clay-0.3.23-linux-arm64.tar.gz"
      sha256 "0b907166e71fdea629a67cc07f7d47bdd3525e825262e76363df16ed9d26005a"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.23/clay-0.3.23-linux-x86_64.tar.gz"
      sha256 "5f13d687f38e74e27e04cb0726edbb8562bf744048e136be5c656607c1836119"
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
