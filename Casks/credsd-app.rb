cask "credsd-app" do
  version "0.2.0"
  sha256 "244478d6c371ab128a2ea7133ec9bbbe8fb973982bd2208f90ac7d8762ddfddf"

  url "https://github.com/Qbandev/credsd-app/releases/download/v#{version}/credsd-app-v#{version}-macos-arm64.zip"
  name "credsd-app"
  desc "Menu-bar app for the AWS credential daemon (credsd)"
  homepage "https://github.com/Qbandev/credsd-app"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "credsd-app.app"

  zap trash: [
    "~/Library/Application Support/credsd-app",
    "~/Library/Caches/io.github.qbandev.credsd-app",
    "~/Library/Preferences/io.github.qbandev.credsd-app.plist",
  ]

  caveats <<~EOS
    credsd-app is ad-hoc signed, not notarized. On first launch, right-click it and choose Open.

    This release drives the AWS credential daemon and needs credsd 0.3.x and the AWS CLI. This
    cask installs neither.

    The download is checked against a pinned sha256. To also check that the zip was built from the
    signed release tag, run:
      gh attestation verify <zip> -R Qbandev/credsd-app
  EOS
end
