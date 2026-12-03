cask "worklog" do
  version "1.1.2"
  sha256 "45dd2bf30e39abf7d5606de957b70e57f6f27af36d6fb7ea22a0d56bb570d61e"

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
