# homebrew-opengnb

Homebrew Tap & prebuilt macOS ARM64 releases for [OpenGNB](https://github.com/opengnb/opengnb) (`gnb`, `gnb_ctl`, `gnb_crypto`, `gnb_es`).

## Install via Homebrew

On macOS Apple Silicon (`arm64`), Homebrew installs the prebuilt signed binaries directly (no Xcode/compiler required):

```bash
brew install dayuer/opengnb/opengnb
```

## Direct Download (No Homebrew / No Compiler)

Download `opengnb-macos-arm64.tar.gz` from [Releases](https://github.com/dayuer/homebrew-opengnb/releases/latest):

```bash
curl -fsSLO https://github.com/dayuer/homebrew-opengnb/releases/download/v1.6.9/opengnb-macos-arm64.tar.gz
tar -xzf opengnb-macos-arm64.tar.gz
sudo cp opengnb-1.6.9-macos-arm64/bin/* /usr/local/bin/
```

## Verify

```bash
gnb --version
which gnb gnb_ctl gnb_crypto gnb_es
```

## License & Corresponding Source

OpenGNB is licensed under **GNU General Public License v3.0** (`GPL-3.0-or-later`). Every release includes the exact corresponding source archive (`opengnb-source-<version>-<commit>.tar.gz`).
