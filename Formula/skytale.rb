class Skytale < Formula
  desc "Encrypted vulnerability search for lockfiles, SBOMs and vendored source"
  homepage "https://skytalelabs.com/?c=homebrew"
  version "0.0.25"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/skytalelabs/skytale/releases/download/v0.0.25/skytale-darwin-arm64.tar.gz"
      sha256 "6ae961d4138397f17fe17d9de64f9f392509c242418a14f4ce4e3e09ea2c2228"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/skytalelabs/skytale/releases/download/v0.0.25/skytale-linux-x86_64.tar.gz"
      sha256 "104f14a462538b6880ab24de66de7e7f9ead2ae5252617f08dee049509cd8339"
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
