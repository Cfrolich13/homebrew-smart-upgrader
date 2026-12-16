class BrewSafeUpgrade < Formula
  desc "Upgrade Homebrew packages with --greedy without closing the apps you have open"
  homepage "https://github.com/Cfrolich13/homebrew-smart-upgrader/tree/main/tools/brew-safe-upgrade"
  url "https://github.com/Cfrolich13/homebrew-smart-upgrader.git",
      revision: "37579b092e7212997bd42cd892c066a5f949888a"
  version "1.1"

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
