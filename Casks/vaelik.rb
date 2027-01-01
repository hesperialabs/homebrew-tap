# frozen_string_literal: true

cask "vaelik" do
  version "0.5.0-beta.1"
  sha256 "fd8341931918618cd46946e493e2ac2aea57302d39ec07ebdc6528e00088b13e"

  # Each package is also a release of this tap (vaelik-v<version>), which
  # app/tool/release-tap.sh of Vaelik's repository publishes.
  url "https://github.com/hesperialabs/homebrew-tap/releases/download/vaelik-v#{version}/Vaelik-#{version}-macos.dmg"
  name "Vaelik"
  desc "SSH client with SFTP, tunnels and persistent terminals"
  homepage "https://github.com/hesperialabs/homebrew-tap#vaelik"

  # version and sha256 change here with each release.
  livecheck do
    skip "Updated with each Vaelik release"
  end

  depends_on macos: :ventura # macOS 13

  app "Vaelik.app"

  # Hosts, groups, identities, tunnels and snippets, and the settings.
  # Nothing here touches ~/.ssh, nor the data of OpenWard.
  zap trash: [
    "~/Library/Application Support/com.hesperialabs.vaelik",
    "~/Library/Caches/com.hesperialabs.vaelik",
    "~/Library/Preferences/com.hesperialabs.vaelik.plist",
    "~/Library/Saved Application State/com.hesperialabs.vaelik.savedState",
  ]

  caveats <<~EOS
    Si vienes de OpenWard, pasa tus datos antes de abrir Vaelik:
      https://github.com/hesperialabs/vaelik/blob/main/docs/notas/v0.5.md

    Vaelik va firmada ad hoc, sin Developer ID ni notarización. La primera
    vez que abres cada versión, macOS la bloquea: ábrela y luego ve a
    Ajustes del Sistema → Privacidad y seguridad → «Abrir igualmente».

    Para conectarte a equipos de tu red local, macOS pide el permiso de Red
    local. Si lo denegaste, o una versión nueva lo perdió, actívalo en
    Ajustes del Sistema → Privacidad y seguridad → Red local.

    Actualiza con `brew upgrade --cask hesperialabs/tap/vaelik`. Tus hosts y
    ajustes siguen en
      ~/Library/Application Support/com.hesperialabs.vaelik
    `brew uninstall` los conserva; `--zap` los borra. Ninguno de los dos toca
    ~/.ssh.
  EOS
end
