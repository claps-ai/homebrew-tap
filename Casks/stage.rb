cask "stage" do
  version "0.1.134"
  sha256 "f996b43459f53fabf48b3b7661f51417e11c42ebd5a9d1bd09599febbbd13e8b"

  url "https://downloads.stage.video/mac/STAGE-#{version}-arm64.dmg"
  name "STAGE"
  desc "AI video editor that makes the change you type"
  homepage "https://stage.video/"

  livecheck do
    url "https://downloads.stage.video/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "STAGE.app"
  binary "#{appdir}/STAGE.app/Contents/Resources/bin/stage"

  zap trash: "~/Library/Application Support/STAGE Terminal"
end
