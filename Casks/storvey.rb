cask "storvey" do
  version "0.1.0"
  sha256 "ce58e43ac21b799c62e324128a50e7bceafa6bc79e2ea03be98de4097dba3aa1"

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
