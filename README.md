# homebrew-opengnb

Homebrew Tap & prebuilt macOS ARM64 binaries for [OpenGNB](https://github.com/opengnb/opengnb) (`gnb`, `gnb_ctl`, `gnb_crypto`, `gnb_es`).

## Install via Homebrew

On macOS Apple Silicon (`arm64`), Homebrew installs the prebuilt signed binaries directly (no Xcode/compiler required):

```bash
brew install dayuer/opengnb/opengnb
```

## Direct Download (No Homebrew / No Compiler)

Prebuilt archive is committed directly in this repository at `dist/opengnb-macos-arm64.tar.gz` and also attached to [Releases](https://github.com/dayuer/homebrew-opengnb/releases/latest):

```bash
curl -fsSLO https://raw.githubusercontent.com/dayuer/homebrew-opengnb/main/dist/opengnb-macos-arm64.tar.gz
tar -xzf opengnb-macos-arm64.tar.gz
sudo cp opengnb-1.6.9-macos-arm64/bin/* /usr/local/bin/
```

## Verify

```bash
gnb --version
which gnb gnb_ctl gnb_crypto gnb_es
```

## License & Corresponding Source

OpenGNB is licensed under **GNU General Public License v3.0** (`GPL-3.0-or-later`). The exact corresponding source archive (`opengnb-source-1.6.9-b6eaa21.tar.gz`) is provided in [Releases](https://github.com/dayuer/homebrew-opengnb/releases/tag/v1.6.9).
