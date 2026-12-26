cask "fungi-app-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026.12.26.110923"
  sha256 arm:   "7ed2090529b7613607df588f5d9294030baff84cca792cb84306eb79ec95f6e9",
         intel: "97bce06bcaf9eed4df7c4057c9778c4b1dbbd5522a8df639d47e53098832b5a3"

  url "https://github.com/enbop/fungi-app/releases/download/nightly/fungi-app-macos-#{arch}.tar.gz",
      verified: "github.com/enbop/fungi-app/"
  name "Fungi Dev"
  desc "Nightly Flutter desktop app for Fungi"
  homepage "https://github.com/enbop/fungi-app"

  app "Fungi Dev.app"

  postflight do
    system_command "xattr",
                   args: ["-c", "#{appdir}/Fungi Dev.app"]
  end

  zap trash: [
    "~/Library/Application Support/rs.fungi.FungiApp.nightly",
    "~/Library/Preferences/rs.fungi.FungiApp.nightly.plist",
  ]
end
