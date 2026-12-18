class Skytale < Formula
  desc "Encrypted vulnerability search for lockfiles, SBOMs and vendored source"
  homepage "https://skytalelabs.com/?c=homebrew"
  version "0.0.16"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/skytalelabs/skytale/releases/download/v0.0.16/skytale-darwin-arm64.tar.gz"
      sha256 "5176a99c05bb1feb23557b174ccafa27e04d9e4c6160d838f311ddea5b755423"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/skytalelabs/skytale/releases/download/v0.0.16/skytale-linux-x86_64.tar.gz"
      sha256 "1b4d283c808139fa58d5916d0d5e8955af21b1bcacc3e16eda188bc8ad259da8"
    end
  end

  # The scanner finds its planner in lib/ beside the executable, so both stay in libexec.
  def install
    libexec.install "skytale", "lib"
    system "codesign", "--force", "--sign", "-", libexec/"skytale" if OS.mac?
    bin.write_exec_script libexec/"skytale"
  end

  def caveats
    <<~EOS
      Searching needs a key. Get one here: skytale --signup YOUR_EMAIL mails a
      6-digit code, and skytale --signup-code 123456 saves the key to ~/.skytale/config.
      Or sign up on the site: https://skytalelabs.com/?c=homebrew
      To use it as an MCP server: claude mcp add skytale -- skytale
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skytale --version")
  end
end
