cask "recall" do
  version "2.1.26"
  sha256 "1f61ba8fa29fc8ed41ec392b3b1fafbe4471b8b3c3f38644275784f4ee3b7ae3"

  url "https://github.com/naofumi-fujii/recall/releases/download/v#{version}/Recall-v#{version}.zip"
  name "Recall"
  desc "macOS menu bar clipboard history monitor"
  homepage "https://github.com/naofumi-fujii/recall"

  app "Recall.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Recall.app"]
  end

  uninstall quit: "com.recall.clipboard"

  zap trash: [
    "~/Library/Application Support/recall",
  ]
end
