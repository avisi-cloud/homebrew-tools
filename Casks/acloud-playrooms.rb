cask "acloud-playrooms" do
  version "0.31.1"
  sha256 "e018e3804ea58a22fc4f1726234483cd76afef3416ffeb65efebdfca66c8d6fb"

  url "https://github.com/avisi-cloud/acloud-playrooms/releases/download/v#{version}/acloud-playrooms_#{version}_darwin_universal.zip"
  name "Acloud Playrooms"
  desc "Desktop interface for Acloud AI development environments"
  homepage "https://github.com/avisi-cloud/acloud-playrooms"

  # No acloud dependency: Homebrew cannot depend on acloud or acloud-beta, and they conflict.
  depends_on macos: :monterey

  app "Acloud Playrooms.app"

  # This app is ad-hoc signed, but not Apple-notarized.
  # Remove quarantine only from this installed app, as in acloud-toolkit.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Acloud Playrooms.app"]
  end

  caveats <<~EOS
    This app is in alpha: things may change or break between versions.
    Report problems or ideas at https://github.com/avisi-cloud/acloud-playrooms/issues

    Requires the acloud CLI (acloud or acloud-beta) and an Acloud account.
    No acloud yet? Install it and sign in with:
      brew install --cask avisi-cloud/tools/acloud
      acloud auth login
  EOS
end
