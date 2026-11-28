cask "storvey" do
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/svdarren/homebrew-tap/releases/download/storvey-v#{version}/Storvey-#{version}.zip"
  name "Storvey"
  desc "Storage survey for macOS"
  homepage "https://github.com/svdarren/homebrew-tap"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Storvey.app"
  binary "#{appdir}/Storvey.app/Contents/MacOS/storvey"

  # Signed ad hoc, not notarized: without this, Gatekeeper refuses the first launch.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Storvey.app"]
  end
end
