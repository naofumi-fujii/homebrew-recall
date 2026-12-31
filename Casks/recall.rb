cask "recall" do
  version "2.2.0"
  sha256 "1b036d241d9d6d5379fd45dc90caeae19625376f3f39ce40b7b492f96cedce1f"

  url "https://github.com/naofumi-fujii/recall/releases/download/v#{version}/Recall-v#{version}.zip"
  name "Recall"
  desc "Clipboard history manager"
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
