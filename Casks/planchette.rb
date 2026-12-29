cask "planchette" do
  version "0.2.61"
  sha256 "096b0449cd64a819bcf91d42f3653177653054409529db69b6126964c477c6b0"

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
