cask "mac-harmonium" do
  version "1.0"
  sha256 "372ac462fbf6278ccd52e279542f3bc6aa84115c26ddaa4a0c6dd0b50eec6af5"

  url "https://github.com/sj9911/Mac-Harmonium/releases/download/v#{version}/Mac-Harmonium-#{version}.dmg"
  name "Mac Harmonium"
  desc "MacBook lid is the bellows: a harmonium played by keyboard and lid"
  homepage "https://github.com/sj9911/Mac-Harmonium"

  app "Mac Harmonium.app"

  # The app is ad-hoc signed (not Apple-notarized). Drop the quarantine flag so it
  # opens without a Gatekeeper prompt when installed via Homebrew.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Mac Harmonium.app"]
  end
end
