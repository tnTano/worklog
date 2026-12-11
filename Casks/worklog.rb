cask "worklog" do
  version "1.1.5"
  sha256 "09e782933e71f87994e855f8e9f765c27c9c2c015df8ce30d96976a7afbd7108"

  url "https://d3vgf09cpna3fr.cloudfront.net/worklog/Worklog-#{version}.zip"
  name "Worklog"
  desc "Promemoria ogni 15 minuti per registrare il lavoro su Jira/Tempo"
  homepage "https://github.com/tnTano/worklog"

  auto_updates true
  depends_on macos: :sonoma

  app "Worklog/Worklog.app"

  # App senza firma Apple: tolgo la quarantena cosi' si apre senza "tasto destro -> Apri".
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Worklog.app"], must_succeed: false
  end

  uninstall quit: "app.worklog.menubar"

  zap trash: "~/Library/Application Support/Worklog"
end
