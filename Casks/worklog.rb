cask "worklog" do
  version "1.1.6"
  sha256 "bb4a2ec34e0dbf44c48652dc445faf61ba3bee51d59f50c811e079cf3f389124"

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
