# homebrew-tap

Prebuilt macOS ARM64 package, one-line installer, and Homebrew Tap for [OpenGNB](https://github.com/opengnb/opengnb) (`gnb`, `gnb_ctl`, `gnb_crypto`, `gnb_es`).

## Option 1: Without Homebrew (One-Line Install, No Compiler Required)

Installs the Developer-ID signed prebuilt binaries directly from `dist/opengnb-macos-arm64.tar.gz` in this repository to `/usr/local/bin/`:

```bash
curl -fsSL https://raw.githubusercontent.com/dayuer/homebrew-tap/main/install.sh | sudo sh
```

Or download the archive directly from this repo:
- File in git: [`dist/opengnb-macos-arm64.tar.gz`](dist/opengnb-macos-arm64.tar.gz)
- Direct URL: `https://raw.githubusercontent.com/dayuer/homebrew-tap/main/dist/opengnb-macos-arm64.tar.gz`

## Option 2: With Homebrew

On macOS Apple Silicon (`arm64`), Homebrew also installs the prebuilt signed binaries directly (no Xcode/compiler required):

```bash
brew install dayuer/tap/opengnb
```

## Verify

```bash
gnb --version
which gnb gnb_ctl gnb_crypto gnb_es
```

## License & Corresponding Source

OpenGNB is licensed under **GNU General Public License v3.0** (`GPL-3.0-or-later`). The exact corresponding source archive (`opengnb-source-1.6.9-b6eaa21.tar.gz`) is provided in [Releases](https://github.com/dayuer/homebrew-tap/releases/tag/v1.6.9).
