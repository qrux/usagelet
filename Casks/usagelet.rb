cask "usagelet" do
  version "0.1.0"
  sha256 "bd094f81ebe56999326b931399a0203aff37c0c98a39028a61fd13bf9dc6dec5"

  url "https://github.com/qrux/usagelet/releases/download/v#{version}/Usagelet-#{version}.zip"
  name "Usagelet"
  desc "Menu bar pill showing weekly Claude subscription usage"
  homepage "https://github.com/qrux/usagelet"

  depends_on macos: ">= :ventura"

  app "Usagelet.app"

  zap trash: [
    "~/Library/Application Support/Usagelet",
    "~/Library/Preferences/ai.treeflow.usagelet.plist",
  ]

  caveats <<~EOS
    Usagelet is not made or endorsed by Anthropic.

    Live updates, off until you turn them on, run Claude Code in the
    background and use a little of your Claude subscription each time.
    The usage figure comes from an undocumented Claude Code event that
    can change or stop working at any time.

    Usagelet needs Claude Code installed and signed in.
  EOS
end
