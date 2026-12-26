cask "fungi-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026.12.26.032842"
  sha256 arm:   "aeab5789e986cd802e7ca3d9c45edc5985a52c5da6e6feb46ce392e87c985f9f",
         intel: "22a9af370f4d31a4fe5883b5dc9cbce0ecab53eee95153e2dce543beaf93068c"

  url "https://github.com/enbop/fungi/releases/download/nightly/fungi-macos-#{arch}.tar.gz",
      verified: "github.com/enbop/fungi/"
  name "Fungi Nightly"
  desc "Nightly CLI and daemon for multi-device service access"
  homepage "https://github.com/enbop/fungi"

  binary "fungi", target: "fungi-nightly"

  postflight do
    system_command "xattr",
                   args: ["-d", "com.apple.quarantine", "#{staged_path}/fungi"]
  end
end
