class Jori < Formula
  desc "Always-on assistant that runs on your Claude subscription"
  homepage "https://getjori.ai"
  url "https://github.com/jori-ai/jori/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "5da84d1b730f9f763d495e525f3aa0b6b0887ca7d9499b77ee814d2e5a8c7895"
  license "Apache-2.0"

  # Jori itself lives in a git checkout (default ~/Dev/jori) that it updates
  # and improves in place, so this formula installs only the `jori` command:
  # the first run installs Jori there and opens setup; every later run is the
  # checkout's own CLI. `jori update` updates Jori; `brew upgrade jori` only
  # updates this command.
  depends_on "git"
  depends_on "node"
  depends_on "ollama" => :recommended
  depends_on :macos

  def install
    libexec.install "site/install.sh"
    (bin/"jori").write <<~SH
      #!/bin/bash
      # jori — Homebrew's launcher for the Jori checkout.
      JORI_HOME="${JORI_HOME:-$HOME/Dev/jori}"
      if [[ ! -x "$JORI_HOME/bin/jori" ]]; then
        echo "Jori isn't installed in $JORI_HOME yet. Installing it now…"
        JORI_HOME="$JORI_HOME" JORI_NO_LINK=1 JORI_NO_SETUP=1 /bin/bash "#{libexec}/install.sh" || exit $?
        [[ $# -eq 0 ]] && set -- setup
      fi
      export JORI_HOME
      exec "$JORI_HOME/bin/jori" "$@"
    SH
  end

  def caveats
    <<~EOS
      Finish with:
        jori setup
      It installs Jori in ~/Dev/jori (set JORI_HOME for another folder) and
      opens the setup page in your browser.

      Update Jori itself with `jori update`; `brew upgrade jori` updates only
      this launcher.
    EOS
  end

  test do
    assert_predicate libexec/"install.sh", :exist?
    assert_match "JORI_HOME", (bin/"jori").read
  end
end
