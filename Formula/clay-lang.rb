# Installs the prebuilt release archives from github.com/mseminatore/clay.
# Updated by the clay release workflow (url/sha256/version); see README.md.
class ClayLang < Formula
  desc "Prototype-based, pure object-oriented language compiling to C or bytecode"
  homepage "https://github.com/mseminatore/clay"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.21/clay-0.3.21-macos-arm64.tar.gz"
      sha256 "d050255fe54861f9978ee867bca6e8febd5d651e678ed1230074392aa7f03108"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.21/clay-0.3.21-macos-x86_64.tar.gz"
      sha256 "ce3d77e9c41bc010b9b7a4456dffe65227ed07f57e579c7b31f4edff76389e8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.21/clay-0.3.21-linux-arm64.tar.gz"
      sha256 "f84e5f95858fe168b69977e008051290aa2171304f01b9508df3893eadc36344"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.21/clay-0.3.21-linux-x86_64.tar.gz"
      sha256 "79753b54841bb80218708adbf8f7bca0cd655e639da8c803fa99006743b8f155"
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
