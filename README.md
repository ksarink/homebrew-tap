# homebrew-tap

Homebrew tap for [Parley](https://github.com/ksarink/parley), a small, native macOS client
for [Mumble](https://www.mumble.info) voice chat servers.

## Install

```sh
brew install ksarink/tap/parley
```

Requires a Mac with Apple Silicon and macOS 15 (Sequoia) or later.

## First launch

Parley is signed but not yet notarized by Apple, so macOS blocks the first launch:

1. Open Parley once (it will be refused).
2. Go to **System Settings › Privacy & Security**, scroll down and click **Open Anyway**.

You only need to do this once. Later updates keep that approval, because Homebrew checks
that each new version is signed with the same certificate.

Parley then asks for:

- **Microphone**: needed to talk.
- **Accessibility** (called **Device Control and Data Access** on macOS 27): only needed
  for push to talk while another app is in front. Parley uses it for nothing but the
  Right Option key. Without it, push to talk works while Parley is in front.

## Update

```sh
brew update && brew upgrade parley
```

## Uninstall

```sh
brew uninstall parley
```

To also remove settings, identities (client certificates) and avatars:

```sh
brew uninstall --zap parley
```

Export your identities first (Parley › Settings › Identities) if you want to keep them:
servers recognise you by your certificate.

## Checking the signature

Every release is signed with the same self-signed certificate, "Parley Release Signing".
To check an installed copy:

```sh
codesign -d -r- /Applications/Parley.app
```

The output should end in:

```
designated => identifier "de.flyingcodes.parley" and certificate root = H"0218bc3a550504cd178dd85606106c9dfebfc01c"
```

## Maintenance

`Casks/parley.rb` is written by Parley's release workflow whenever a version is tagged
(template: `Tools/homebrew/render-cask.sh` in the Parley repo). Change the template there,
not the cask here: the next release overwrites it.
