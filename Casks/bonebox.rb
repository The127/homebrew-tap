# The release workflow of The127/bonebox writes this file. Don't edit it here.
cask "bonebox" do
  version "0.4.0"
  sha256 "456f48dd08f0cb3714346c710f46d1ed052d6d53c8626e6aa75a4c177154a953"

  url "https://github.com/The127/bonebox/releases/download/v#{version}/Bonebox.zip"
  name "Bonebox"
  desc "Play and record your own songs"
  homepage "https://github.com/The127/bonebox"

  livecheck do
    skip "Written on every release"
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Bonebox.app"

  # macOS blocks a downloaded app that isn't signed with a paid developer account.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Bonebox.app"]
  end

  # The songs in ~/Music/Bonebox always stay.
  zap trash: "~/Library/Preferences/dev.bonebox.app.plist"
end
