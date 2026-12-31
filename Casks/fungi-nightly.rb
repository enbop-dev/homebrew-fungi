cask "fungi-nightly" do
  arch arm: "aarch64", intel: "x86_64"

  version "2026.12.31.164227"
  sha256 arm:   "9097285a373cd5d5e091fdc7d0d5a09cb899b6c4f8e4e6c21446f33b23b28530",
         intel: "380b8cfd8cb705e6af7a5c9c979b09be55b8c9c0f43fee0e972ba25fea63e26e"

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
