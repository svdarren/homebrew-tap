cask "storvey" do
  version "0.1.1"
  sha256 "3439e59df1a89d718cd6b525181a1500b30adabeae8783db5fb83d7d6b1e6d85"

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
