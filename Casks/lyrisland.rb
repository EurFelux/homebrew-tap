cask "lyrisland" do
  version "0.7.4"
  sha256 "2285b493d14c3ec482ec5be775a891dff58e44e8bb64d124b02b84317e1524aa"

  url "https://github.com/EurFelux/Lyrisland/releases/download/v#{version}/Lyrisland-#{version}.zip"
  name "Lyrisland"
  desc "Menu bar lyrics app for Spotify"
  homepage "https://github.com/EurFelux/Lyrisland"

  depends_on macos: :sonoma

  app "Lyrisland.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Lyrisland.app"]
  end

  zap trash: [
    "~/Library/Caches/com.wangjiyuan.Lyrisland",
    "~/Library/Preferences/com.wangjiyuan.Lyrisland.plist",
  ]
end
