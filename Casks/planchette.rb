cask "planchette" do
  version "0.2.60"
  sha256 "8efd05703590bc7dedff06813c8c9621767f675333fa7b729cf7027d578a5d78"

  url "https://github.com/marcello-a/Planchette/releases/download/v#{version}/Planchette.zip"
  name "Planchette"
  desc "Terminal for running many AI coding agents at once, built on Ghostty"
  homepage "https://marcello-a.github.io/Planchette/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Planchette.app"

  # The app is ad-hoc signed, not notarized yet: clear the quarantine flag, as the
  # project's own scripts/install.sh does. Remove this block once releases are notarized.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Planchette.app"]
  end

  zap trash: [
    "~/.planchette",
    "~/Library/Application Support/Planchette",
    "~/Library/Caches/build.planchette.app",
    "~/Library/Preferences/build.planchette.app.plist",
    "~/Library/Saved Application State/build.planchette.app.savedState",
  ]

  caveats <<~EOS
    Planchette adds its hooks to the settings of the coding agents it finds
    (for example ~/.claude/settings.json). `brew uninstall --zap` does not remove
    them.
  EOS
end
