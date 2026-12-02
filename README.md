# opengnb-tap

Homebrew Tap for [OpenGNB](https://github.com/opengnb/opengnb) (`gnb`, `gnb_ctl`, `gnb_crypto`, `gnb_es`) on macOS & Linux.

## Install

```bash
brew tap dayuer/opengnb https://github.com/dayuer/opengnb-tap.git
brew install dayuer/opengnb/opengnb
```

> **Tip**: If this repository is renamed to `homebrew-opengnb`, users can install directly in one command without passing the URL:
> ```bash
> brew install dayuer/opengnb/opengnb
> ```

## Verify

```bash
gnb --version
which gnb gnb_ctl gnb_crypto gnb_es
```

## Upgrade / Uninstall

```bash
brew upgrade dayuer/opengnb/opengnb
brew uninstall opengnb
```

## License

OpenGNB is licensed under the **GNU General Public License v3.0** (`GPL-3.0-or-later`). This tap builds directly from the official upstream source archive.
