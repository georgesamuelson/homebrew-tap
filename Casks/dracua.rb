cask "dracua" do
  version "0.1.3"
  sha256 "cfa0beed69d6657157449e556e0aea0bdc8f89fcce7eae75ceee6367b2f9c2ac"

  url "https://github.com/georgesamuelson/dracua/releases/download/v#{version}/Dracua-v#{version}-macos-arm64.zip"
  name "Dracua"
  desc "Background-first desktop and browser control driver for AI agents"
  homepage "https://georgesamuelson.github.io/dracua/"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "Dracua.app"
  binary "#{appdir}/Dracua.app/Contents/Helpers/dracua"

  caveats <<~EOS
    Open Dracua.app and grant Accessibility (and Screen Recording for captures)
    in System Settings -> Privacy & Security.
    Run `dracua setup` to print the MCP configuration snippet for your AI client.
  EOS
end
