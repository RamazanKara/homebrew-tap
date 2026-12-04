# homebrew-tap

Homebrew tap for RamazanKara projects.

## Nightjar (macOS)

```sh
brew tap ramazankara/tap
brew install --cask --no-quarantine ramazankara/tap/nightjar
brew upgrade --cask --no-quarantine nightjar
```

Nightjar's macOS builds are ad-hoc signed (not Apple notarized), so `--no-quarantine` avoids Gatekeeper blocking first launch.

## kube-shield

```sh
brew install --cask ramazankara/tap/kube-shield
```
