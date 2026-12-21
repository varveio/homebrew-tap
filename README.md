# varveio/tap

Homebrew formulae for Varve's open-source tools, on macOS and Linux.

| Formula | What it is |
|---|---|
| [`varve`](Formula/varve.rb) | [Varve](https://github.com/varveio/varve): storage inventory and metadata record for S3, GCS, Azure, and filesystems |
| [`swath`](Formula/swath.rb) | [Swath](https://github.com/varveio/swath): parallel listing and inventory of object stores and filesystems |
| [`pathshape`](Formula/pathshape.rb) | [pathshape](https://github.com/varveio/pathshape): summarize large path listings into a few layout patterns |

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

`varve`, `swath` and `pathshape` install the prebuilt release archives directly on macOS and Linux
(x86-64 and ARM64) with no Go toolchain required; the macOS executables are signed and notarized.

## Maintaining

- `tests.yml` runs tap syntax checks on every pull request, plus `brew install` and `brew test`
  for changed prebuilt binary formulae across Apple silicon macOS (15 and 26) and Linux (x86-64
  and ARM64). Any changed source-built formula runs `brew test-bot` and uploads bottles, which
  are published by dispatching `publish.yml` (`brew pr-pull`) manually with the pull request
  number and head SHA.
- Version bumps are manual for now: update the formula's URLs and SHA-256 digests from the release's
  `SHA256SUMS` and open a pull request. `autobump.yml`, the scaffold's daily bump, is disabled: the
  organization does not let workflows open pull requests, and a pull request opened with a
  workflow's own token would not start `tests.yml`. A GitHub App token will enable it.
