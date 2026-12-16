class BrewSafeUpgrade < Formula
  desc "Upgrade Homebrew packages with --greedy without closing the apps you have open"
  homepage "https://github.com/Cfrolich13/homebrew-smart-upgrader/tree/main/tools/brew-safe-upgrade"
  url "https://github.com/Cfrolich13/homebrew-smart-upgrader.git",
      tag:      "brew-safe-upgrade-1.0",
      revision: "9430207994926a320a87cf840aa77aa52b49e852"
  version "1.0"

  depends_on :macos

  def install
    # Runs on /usr/bin/python3 from the Xcode Command Line Tools on purpose:
    # Homebrew upgrades never replace that interpreter in the middle of a run.
    bin.install "tools/brew-safe-upgrade/brew-safe-upgrade"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/brew-safe-upgrade --version")
  end
end
