cask "chalant" do
  version :latest
  sha256 :no_check

  url "https://github.com/chetanjon/chalant/releases/latest/download/Chalant.zip"
  name "Chalant"
  desc "AI-native dynamic island for the Mac notch"
  homepage "https://chetanjon.github.io/chalant/"

  # The app keeps itself current via Sparkle since 1.0.86.
  auto_updates true

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Chalant.app"

  caveats <<~EOS
    Chalant is not notarized (free and independent), so macOS challenges it
    on first open unless it was installed without the quarantine flag:

      brew install --cask chetanjon/chalant/chalant --no-quarantine

    Installed the plain way instead? Open it once, click Done rather than
    Move to Trash, then System Settings, Privacy and Security, scroll to
    the bottom, Open Anyway.
  EOS
end
