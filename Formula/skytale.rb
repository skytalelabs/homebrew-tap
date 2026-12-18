class Skytale < Formula
  desc "Encrypted vulnerability search for lockfiles, SBOMs and vendored source"
  homepage "https://skytalelabs.com/?c=homebrew"
  version "0.0.17"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/skytalelabs/skytale/releases/download/v0.0.17/skytale-darwin-arm64.tar.gz"
      sha256 "bf48f751fb05f290fac27b04ccf90a98607f0c7cd4a085317c65b2bb1c3765a8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/skytalelabs/skytale/releases/download/v0.0.17/skytale-linux-x86_64.tar.gz"
      sha256 "732cbbae2686fe498c8a15b01e1c267e2f0b7469912b6f497d8e91e5409e5b38"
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
