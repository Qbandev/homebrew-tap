cask "credsd-app" do
  version "0.3.0"
  sha256 "526d34f0dbe7db32c791c2413d30f1eecb040d849167785c8bfc8d46067f5959"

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

    This release drives the AWS credential daemon and needs credsd 0.4.x. It no longer needs the
    AWS CLI. This cask does not install credsd.

    The download is checked against a pinned sha256. To also check that the zip was built from the
    signed release tag, run:
      gh attestation verify <zip> -R Qbandev/credsd-app
  EOS
end
