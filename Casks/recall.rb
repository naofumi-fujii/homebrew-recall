cask "recall" do
  version "2.1.29"
  sha256 "8ccd0de939a7ed7aeae0c06e16acb90d0ae3f8177714d1c4491622b7e527a192"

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
