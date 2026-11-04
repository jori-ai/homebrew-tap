# Jori for Homebrew

```bash
brew trust jori-ai/tap          # Homebrew asks you to trust a tap before it installs from it
brew install jori-ai/tap/jori
jori setup
```

`jori setup` installs [Jori](https://getjori.ai) in `~/Dev/jori` and opens the setup page in your browser: sign in with Claude, confirm a few details, press **Start Jori**.

The formula installs only the `jori` command. Jori itself is a git checkout that updates and improves itself in place, so:

- `jori update` updates Jori;
- `brew upgrade jori` updates the launcher.

Other ways to install: `curl -fsSL https://getjori.ai/install.sh | bash`, `npm create jori`, or the Mac app from [releases](https://github.com/jori-ai/jori/releases).
