cask "unduck" do
  version "0.2.3"
  sha256 "af14c027bc94652461a329069bc96cfe9ebeebc3bc10a6c06a3f1e871c8d72fa"

  url "https://github.com/SidPad03/unduck/releases/download/v#{version}/Unduck-#{version}.dmg"
  name "Unduck"
  desc "Restores normal media volume during FaceTime and other VoIP calls"
  homepage "https://github.com/SidPad03/unduck"

  # Unduck replaces its own bundle from "Check for Updates…", so the version on
  # disk can move ahead of the cask. Without this, brew keeps trying to "upgrade"
  # an app that already updated itself.
  auto_updates true
  # The app's Info.plist sets LSMinimumSystemVersion 14.2, where process taps and
  # tap-backed aggregate devices arrived. Sonoma is macOS 14.
  depends_on macos: :sonoma

  app "Unduck.app"

  caveats <<~EOS
    Unduck needs macOS 14.2 or later. It asks for Accessibility permission to
    use ⌘ + Volume, and for System Audio Recording permission on your first call.
  EOS
end
