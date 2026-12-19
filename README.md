# Homebrew tap for suraes

[suraes](https://ilhamelmujib.github.io/suraes/) is a compiled programming language for
AI and systems work.

```sh
brew install ilhamelmujib/tap/suraes
suraes version
```

The formula installs the release archive for your machine (macOS or Linux, Apple silicon
/ AArch64 or x86-64) from the
[suraes releases](https://github.com/ilhamelmujib/suraes/releases), checked against the
release's SHA-256 sums. After the first install the short name works: `brew upgrade suraes`
moves to a new release once the formula here is updated.

The full name is needed the first time: Homebrew loads formulae from other taps only
once you trust them, and naming the formula does that.

suraes links programs with the system C toolchain: on macOS the Xcode Command Line Tools
(`xcode-select --install`). On Linux it needs glibc 2.38 or newer (Ubuntu 24.04,
Debian 13) and gcc.

The formula is written from each release's `SHA256SUMS`; report problems in the
[suraes repository](https://github.com/ilhamelmujib/suraes/issues).
