# homebrew-tap

## Rokit

Instead of `curl ... install.sh | bash`:

```
brew install buckmad/tap/rokit
```

The first run of `rokit` sets up `~/.rokit` and your PATH; open a new terminal afterward.

After that, `~/.rokit/bin` may come first on your PATH, so update with `rokit self-update`
as well as `brew upgrade`.

## Pesde

Instead of downloading the release and running `self-install` by hand:

```
brew install buckmad/tap/pesde
```

The first run of `pesde` copies it to `~/.pesde/bin`. To use tools installed by pesde, add this
to your shell profile:

```
export PATH="$PATH:$HOME/.pesde/bin"
```

Update with `pesde self-upgrade`.

## Updating the formulas

Change `version`, the four URLs and their SHA-256 checksums in `Formula/rokit.rb` or
`Formula/pesde.rb`. Pesde's URLs also contain the release tag.
