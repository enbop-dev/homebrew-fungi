cask "fungi-app" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.8.1+7"
  sha256 arm:   "bb4991083224d71b0387ac4f921edbf3cfca396d21804a21c704af3f1b16abf8",
         intel: "f356dbae7d1fed61b37d5e85b8914b559554ff70b37cff95fbb486c768ad2e8b"

  url "https://github.com/enbop/fungi-app/releases/download/v#{version}/fungi-app-macos-#{arch}.tar.gz",
      verified: "github.com/enbop/fungi-app/"
  name "Fungi"
  desc "Official Flutter desktop app for Fungi"
  homepage "https://github.com/enbop/fungi-app"

  app "Fungi.app"

  postflight do
    system_command "xattr",
                   args: ["-c", "#{appdir}/Fungi.app"]
  end

  zap trash: [
    "~/Library/Application Support/rs.fungi.FungiApp",
    "~/Library/Preferences/rs.fungi.FungiApp.plist",
  ]
end
