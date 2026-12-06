# varveio/tap

Homebrew formulae for Varve's open-source tools, on macOS and Linux.

| Formula | What it is |
|---|---|
| [`varve`](Formula/varve.rb) | [Varve](https://github.com/varveio/varve): storage inventory and metadata record for S3, GCS, Azure, and filesystems |
| [`swath`](Formula/swath.rb) | [Swath](https://github.com/varveio/swath): parallel listing and inventory of object stores and filesystems |

## Install

```sh
brew install varveio/tap/<formula>
```

Installing by the full name trusts only that formula; see Homebrew's
[tap trust](https://docs.brew.sh/Tap-Trust). In a `Brewfile`:

```ruby
tap "varveio/tap"
brew "varveio/tap/<formula>", trusted: true
```

Both `varve` and `swath` install the signed and notarized release archives directly for macOS
and Linux (x86-64 and ARM64), with no build toolchain required.

## Maintaining

- `tests.yml` runs tap syntax checks plus `brew install` and `brew test` across macOS (15 and 26)
  and Linux (x86-64 and ARM64) on every pull request. Any source-built formula added later is
  handled automatically by `brew test-bot` and `publish.yml`.
- Version bumps are manual for now: update the formula's URLs and SHA-256 digests from the release's
  `SHA256SUMS` and open a pull request. `autobump.yml`, the scaffold's daily bump, is disabled: the
  organization does not let workflows open pull requests, and a pull request opened with a
  workflow's own token would not start `tests.yml`. A GitHub App token will enable it.
