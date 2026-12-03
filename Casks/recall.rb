cask "recall" do
  version "2.1.27"
  sha256 "f333b4f1528f75171ff83d4ab5fe4ca61e19f9ab8046eaf2d1838a0e6eb09aba"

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
