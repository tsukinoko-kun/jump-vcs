# Jump VCS builds

Prebuilt binaries and the server image for [Jump](https://jump.frankmayer.dev/r/jump_vcs), a centralized version control system. See the [Jump documentation](https://jump.frankmayer.dev/docs) for usage.

Builds follow Jump's latest frozen version bookmark. Each [release](https://github.com/tsukinoko-kun/jump-vcs/releases) uses the same tag as the Jump version it was built from.

## Server

### Docker (Linux amd64, arm64)

```sh
docker run -d -p 5867:5867 -v jump-data:/data ghcr.io/tsukinoko-kun/jump-vcs:latest
```

Besides `latest`, every image is tagged with its major, minor and patch version, for example `v0`, `v0.1` and `v0.1.2`.

| Env | Default | Description |
| --- | --- | --- |
| `JUMP_LISTEN` | `0.0.0.0:5867` | Host and port to listen on |
| `JUMP_STORAGE_ROOT` | `/data` | Directory storing repositories |

### CLI (all platforms)

[Install the CLI](#client) and run:

```sh
jp serve [--listen <HOST:PORT>] [--storage-root <DIR>]
```

It listens on `localhost:5867` by default and stores repositories in your local app data directory.

Open the server by a domain name (`http://localhost:5867` or an https domain behind a reverse proxy). Browsers refuse passkeys on IP addresses.

## Client

The CLI is `jp`, and it includes the server. The desktop app is `Jump`.

### macOS (arm64)

```sh
brew tap tsukinoko-kun/jump-vcs https://github.com/tsukinoko-kun/jump-vcs
brew install jump-vcs              # CLI
brew install --cask jump-vcs-gui   # desktop app
```

Or download [`jp-macos-arm64.tar.gz`](https://github.com/tsukinoko-kun/jump-vcs/releases/latest/download/jp-macos-arm64.tar.gz) and [`Jump-macos-arm64.dmg`](https://github.com/tsukinoko-kun/jump-vcs/releases/latest/download/Jump-macos-arm64.dmg). The app is not notarized. After installing it from the `.dmg`, run:

```sh
xattr -dr com.apple.quarantine /Applications/Jump.app
```

### Windows (amd64)

- Desktop app: run [`Jump-windows-amd64-setup.exe`](https://github.com/tsukinoko-kun/jump-vcs/releases/latest/download/Jump-windows-amd64-setup.exe).
- CLI: download [`jp-windows-amd64.exe`](https://github.com/tsukinoko-kun/jump-vcs/releases/latest/download/jp-windows-amd64.exe), rename it to `jp.exe` and put it in a directory on your `PATH`.

### Linux (amd64, arm64)

CLI only. Use Homebrew:

```sh
brew tap tsukinoko-kun/jump-vcs https://github.com/tsukinoko-kun/jump-vcs
brew install jump-vcs
```

Or download the static binary into a directory on your `PATH`:

```sh
curl -L https://github.com/tsukinoko-kun/jump-vcs/releases/latest/download/jp-linux-amd64.tar.gz | tar -xz -C ~/.local/bin
```

Replace `amd64` with `arm64` on ARM.

The desktop app is not distributed for Linux. Build it on the system that will run it, following [Jump's packaging instructions](https://jump.frankmayer.dev/docs/desktop#packaging-installers).
