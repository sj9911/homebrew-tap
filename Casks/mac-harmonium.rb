cask "mac-harmonium" do
  version "1.2.1"
  sha256 "b5cc589c597fa5308fcf9e5f2bc8184006640c07fa59f2f16168c63bc4ac6cec"

  url "https://github.com/sj9911/Mac-Harmonium/releases/download/v#{version}/Mac-Harmonium.dmg"
  name "Mac Harmonium"
  desc "MacBook lid is the bellows: a harmonium played by keyboard and lid"
  homepage "https://github.com/sj9911/Mac-Harmonium"

  depends_on macos: ">= :sonoma"

  app "Mac Harmonium.app"

  # The app is ad-hoc signed (not Apple-notarized). Drop the quarantine flag so it
  # opens without a Gatekeeper prompt when installed via Homebrew.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Mac Harmonium.app"]
  end
end
