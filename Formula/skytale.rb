class Skytale < Formula
  desc "Encrypted vulnerability search for lockfiles, SBOMs and vendored source"
  homepage "https://skytalelabs.com/?c=homebrew"
  version "0.0.14"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/skytalelabs/skytale/releases/download/v0.0.14/skytale-darwin-arm64.tar.gz"
      sha256 "7edf14554653fda2c5bf85242e8dd19e34c97ae9c1c71cfc947dd778f5e6d7eb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/skytalelabs/skytale/releases/download/v0.0.14/skytale-linux-x86_64.tar.gz"
      sha256 "a5088afa8954faffe344b60fd3ce7fe5553500e141821ec1b27d2b6c502f3608"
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
      Searching needs a key: sign up at https://skytalelabs.com/ and copy it from
      your account page, then export SKYTALE_API_KEY or add api_key=YOUR_KEY to
      ~/.skytale/config. To use it as an MCP server: claude mcp add skytale -- skytale
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skytale --version")
  end
end
