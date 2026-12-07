cask "acloud-playrooms" do
  version "0.31.0"
  sha256 "77f76a614cccc93d5ba8941206056c42da8f9a638ec9ecaa11786bc0191f2054"

  url "https://github.com/avisi-cloud/acloud-playrooms/releases/download/v#{version}/acloud-playrooms_#{version}_darwin_universal.zip"
  name "Acloud Playrooms"
  desc "Desktop interface for Acloud AI development environments"
  homepage "https://github.com/avisi-cloud/acloud-playrooms"

  depends_on macos: :monterey
  depends_on cask: "avisi-cloud/tools/acloud"

  app "Acloud Playrooms.app"

  # This app is ad-hoc signed, but not Apple-notarized.
  # Remove quarantine only from this installed app, as in acloud-toolkit.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Acloud Playrooms.app"]
  end

  caveats <<~EOS
    This app is in alpha: things may change or break between versions.
    Report problems or ideas at https://github.com/avisi-cloud/acloud-playrooms/issues

    Requires an Acloud account. Homebrew installed the acloud CLI with this app.
    Sign in with: acloud auth login
  EOS
end
