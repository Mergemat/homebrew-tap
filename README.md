# Mergemat Homebrew tap

## Celare

Install [Celare](https://github.com/Mergemat/celare), a menu bar VPN client and CLI for macOS 14 or later.

```sh
brew install --cask mergemat/tap/celare
```

If you already have Celare, use `brew upgrade --cask mergemat/tap/celare` when a brief VPN interruption is safe.

## Continuity

In Celare 0.4.0 or later, open **+ → Set up Continuity**. Enter your Linux VPS IP or SSH alias and use **Pair VPS**. Celare can install the helper with Homebrew. Your routing rules apply by default. Allow TCP and UDP on the gateway port, which defaults to 8443.

To pair from Terminal instead, replace `YOUR_VPS` with your SSH host. This example allows all public destination ports except DNS on port 53.

```sh
brew install mergemat/tap/continuity
continuity setup root@YOUR_VPS --all-ports
```

Setup installs the gateway and tests **My VPS** without switching your active VPN.
See the [setup guide](https://github.com/Mergemat/continuity/blob/main/INSTALL.md) for requirements, web-only access and rollback.
