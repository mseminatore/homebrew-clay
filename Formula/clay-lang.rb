# Installs the prebuilt release archives from github.com/mseminatore/clay.
# Updated by the clay release workflow (url/sha256/version); see README.md.
class ClayLang < Formula
  desc "Prototype-based, pure object-oriented language compiling to C or bytecode"
  homepage "https://github.com/mseminatore/clay"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.17/clay-0.3.17-macos-arm64.tar.gz"
      sha256 "5b8c1183a7f6c15241aa5e285c69e4197ba0cb7039af284099d2c642b3965b64"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.17/clay-0.3.17-macos-x86_64.tar.gz"
      sha256 "830c428f1a1c6c175e8f44fa7085fbe5b3baeb04383867f50dce559d7a499da7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.17/clay-0.3.17-linux-arm64.tar.gz"
      sha256 "744877639534f560dcbde9933e7e3a3161a5ff53a5da0933ef0643f792a3d2a6"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.17/clay-0.3.17-linux-x86_64.tar.gz"
      sha256 "52a361da3c3263a1101ab3fd3d616902684c459f4e81bc29ac94ea32d7788ee7"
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
