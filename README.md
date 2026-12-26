# Nutria Homebrew tap

Install the [Nutria programming language](https://nutrialang.org/) on macOS or Linux
(Apple Silicon/ARM64 or Intel/AMD64).

```sh
brew install nutria-lang/brew/nutria
nutria --help
```

Homebrew adds the tap automatically. Installing the fully qualified name limits
Homebrew's trust to the Nutria formula instead of the whole tap.

To update an existing installation:

```sh
brew update
brew upgrade nutria-lang/brew/nutria
```

The formula installs the official prebuilt archives and pins a SHA-256 for
each platform. No Go toolchain is needed. For a new Nutria release, update the
version, four URLs and hashes against the release's `SHA256SUMS`, then run
`brew test nutria-lang/brew/nutria`.

## Experimental accelerated edition

Install alongside the standard edition without replacing its executable:

```sh
brew install nutria-lang/brew/nutria-accelerated
nutria-accelerated --experimental-vm main.nutria
```

The accelerated edition includes the fused bytecode VM, typed numeric loops,
existing parallel collection operations, and experimental conditional collection
callbacks. Use `--experimental-vm` before the script path to activate the
hybrid executor; the conditional callback specialization is compiled in.
Tail-call optimization, JSONPath, LLVM, and WASI packaging are not included.
The normal `nutria` formula and its 7% release size gate are unchanged.
The accelerated native archives have a separate 9% compressed payload gate,
relative to the same frozen baseline. No additional capability grants are
implied by installing or using the accelerated executable.

Each platform's checksum is pinned from
[`SHA256SUMS-accelerated`](https://github.com/nutria-lang/nutriac/releases/download/v0.52.0/SHA256SUMS-accelerated).
To update the accelerated edition, use `brew upgrade nutria-lang/brew/nutria-accelerated`.
