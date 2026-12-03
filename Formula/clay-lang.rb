# Installs the prebuilt release archives from github.com/mseminatore/clay.
# Updated by the clay release workflow (url/sha256/version); see README.md.
class ClayLang < Formula
  desc "Prototype-based, pure object-oriented language compiling to C or bytecode"
  homepage "https://github.com/mseminatore/clay"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.16/clay-0.3.16-macos-arm64.tar.gz"
      sha256 "0abf64960320d305ae440511c1102e0761df351eceeab7b2fa6cfa81017fd1d3"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.16/clay-0.3.16-macos-x86_64.tar.gz"
      sha256 "931490dac4876e71c5f12403b009bacc6ca0b10fb09dcaac74d2777f0a5ea01b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.16/clay-0.3.16-linux-arm64.tar.gz"
      sha256 "ae0532d8959cdfa869609d27bd65bbe67098b0ac481b5307fec4a40914954360"
    end
    on_intel do
      url "https://github.com/mseminatore/clay/releases/download/v0.3.16/clay-0.3.16-linux-x86_64.tar.gz"
      sha256 "68d052a19b1ed803296535f2a0012a8f9a934520fa910bbe0710c54f400693c0"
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
