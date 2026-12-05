# homebrew-tap

## Rokit

Instead of `curl ... install.sh | bash`:

```
brew install buckmad/tap/rokit
```

The first run of `rokit` sets up `~/.rokit` and your PATH; open a new terminal afterward.

After that, `~/.rokit/bin` may come first on your PATH, so update with `rokit self-update`
as well as `brew upgrade`.

## Updating the formula

Change `version`, the four URLs and their SHA-256 checksums in `Formula/rokit.rb`.
