cask "stage" do
  version "0.1.139"
  sha256 "4d04b5e684821206c181bdf6fcf353796e8c4a0845cb6144786f2a3da70883c4"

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
