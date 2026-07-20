cask "mac-harmonium" do
  version "1.2"
  sha256 "a90128f6730de3e5bc44e02dcab1bf8abfccfa279555409319cacb2669faaa33"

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
