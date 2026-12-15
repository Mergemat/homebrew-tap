# Mergemat Homebrew tap

## Celare

Install [Celare](https://github.com/Mergemat/celare), a menu bar VPN client and CLI for macOS 14 or later.

```sh
brew install --cask mergemat/tap/celare
```

If you already have Celare, use `brew upgrade --cask mergemat/tap/celare` when a brief VPN interruption is safe.

## Continuity

Pair Celare 0.3.0 or later with your own Linux VPS. Replace `YOUR_VPS` with your SSH host and allow TCP and UDP on port 8443.

```sh
brew install mergemat/tap/continuity
continuity setup root@YOUR_VPS --all-ports
```

Setup installs the gateway and tests **My VPS** without switching your active VPN.
See the [setup guide](https://github.com/Mergemat/continuity/blob/main/INSTALL.md) for requirements, web-only access and rollback.
