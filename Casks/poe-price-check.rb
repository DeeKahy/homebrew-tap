# Built from source on the installing Mac rather than from a release zip: the
# upstream release is ad-hoc signed, and macOS ties the Screen Recording and
# Input Monitoring grants of an ad-hoc app to its exact hash, so every update
# would lose them. Signing with a local Apple Development certificate keeps the
# grants. Needs Xcode (Swift 5.10+). To ship a new commit, push it to the fork
# and bump `version` (from `git describe --tags`) and `revision`.
cask "poe-price-check" do
  version "0.2.1-3-g9c1dec3"
  sha256 :no_check # pinned by the git revision below

  url "https://github.com/DeeKahy/PoEPriceCheck.git",
      branch:   "main",
      revision: "9c1dec320ae92713fea27170152c4c58f9813b62"
  name "PoE Price Check"
  desc "Path of Exile price checker that reads tooltips off the screen"
  homepage "https://github.com/DeeKahy/PoEPriceCheck"

  depends_on macos: :sonoma

  app "PoEPriceCheck.app"

  # Deprecated in favour of `preflight_steps`, but those run sandboxed with a
  # throwaway HOME and cannot reach the login keychain to sign.
  preflight do
    # scripts/build_app.sh sources this file. It redirects the build into the
    # staging directory, leaves a running copy alone, and turns off the script's
    # signing, which fails when two certificates share a name.
    (staged_path/"scripts/local.env").write <<~SH
      APP="#{staged_path}/PoEPriceCheck.app"
      SCRATCH="#{staged_path}/.build"
      pkill() { :; }
      security() { :; }
    SH
    system_command "/bin/zsh", args: ["-f", staged_path/"scripts/build_app.sh"], print_stderr: true

    # Sign by hash, not by name, so duplicate names are not ambiguous.
    identities = system_command("/usr/bin/security", args: ["find-identity", "-v", "-p", "codesigning"]).stdout
    identity = identities[/([0-9A-F]{40}) "Apple Development/, 1]
    if identity
      system_command "/usr/bin/codesign",
                     args: ["--force", "--sign", identity, "--identifier", "io.github.poepricecheck",
                            "--timestamp=none", staged_path/"PoEPriceCheck.app"]
    else
      opoo "No Apple Development certificate: ad-hoc signed, so permissions reset on every update."
    end

    FileUtils.rm_r(staged_path/".build")
  end

  uninstall quit: "io.github.poepricecheck"

  zap trash: [
    "~/Library/Application Support/PoEPriceCheck",
    "~/Library/Caches/PoEPriceCheck",
    "~/Library/Preferences/io.github.poepricecheck.plist",
  ]

  caveats <<~EOS
    Allow PoE Price Check under Screen & System Audio Recording and Input
    Monitoring in System Settings > Privacy & Security, then quit and reopen it.
  EOS
end
