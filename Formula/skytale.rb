class Skytale < Formula
  desc "Encrypted vulnerability search for lockfiles, SBOMs and vendored source"
  homepage "https://skytalelabs.com/?c=homebrew"
  version "0.0.24"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/skytalelabs/skytale/releases/download/v0.0.24/skytale-darwin-arm64.tar.gz"
      sha256 "09a16b0c753893e311e08788938f32b37c081dfed23e52d74c0bb1b436577b8d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/skytalelabs/skytale/releases/download/v0.0.24/skytale-linux-x86_64.tar.gz"
      sha256 "dce8d0aa76709e0b71085ade277cc6b2f60a6c0f16f893ffc932afa32edddace"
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
      Or sign up with Google, GitHub or your email: https://skytalelabs.com/?c=homebrew
      To use it as an MCP server: claude mcp add skytale -- skytale
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skytale --version")
  end
end
