class Skytale < Formula
  desc "Encrypted vulnerability search for lockfiles, SBOMs and vendored source"
  homepage "https://skytalelabs.com/?c=homebrew"
  version "0.0.15"
  license "BUSL-1.1"

  on_macos do
    on_arm do
      url "https://github.com/skytalelabs/skytale/releases/download/v0.0.15/skytale-darwin-arm64.tar.gz"
      sha256 "3c7861c9a709175a4f20b808b8310f11fc2f7079c1b2322b57c8a94d36576c73"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/skytalelabs/skytale/releases/download/v0.0.15/skytale-linux-x86_64.tar.gz"
      sha256 "f110788f829fd8f56157d56184240f3a05b37e4b2da1ffad1dc9c551940e4276"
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
      Searching needs a key: sign up at https://skytalelabs.com/?c=homebrew and copy it from
      your account page, then export SKYTALE_API_KEY or add api_key=YOUR_KEY to
      ~/.skytale/config. To use it as an MCP server: claude mcp add skytale -- skytale
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skytale --version")
  end
end
