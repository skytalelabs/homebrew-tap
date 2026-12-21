class Skytale < Formula
  desc "Encrypted vulnerability search for lockfiles, SBOMs and vendored source"
  homepage "https://skytalelabs.com/?c=homebrew"
  version "0.0.22"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/skytalelabs/skytale/releases/download/v0.0.22/skytale-darwin-arm64.tar.gz"
      sha256 "3b36c3bdd179d55dbf123f435ec75a22e9cb1b2e266b36b2d3c2f6a1867e7918"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/skytalelabs/skytale/releases/download/v0.0.22/skytale-linux-x86_64.tar.gz"
      sha256 "4b3b048f68e45d5d4b64b50618e5f8242e5258a744f32113744d34ba74168e67"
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
