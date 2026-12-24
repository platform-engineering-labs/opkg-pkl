# opkg-pkl

[Pkl](https://pkl-lang.org), packaged for [Orbital](https://github.com/platform-engineering-labs/orbitalv3)
as `platform.engineering/pkl`, for Linux on x86-64 and arm64 and macOS on arm64.

```sh
ops install pkl
```

The program in the package is Apple's, as [released](https://github.com/apple/pkl/releases):
nothing is built here. It is downloaded, checked against the SHA-256 in `pkl.sha256`, packaged,
and signed by `platform.engineering`.

## Packaging a new version of Pkl

1. Set `VERSION` in the `justfile` to the new version.
2. Put the SHA-256 of each of that version's programs in `pkl.sha256`: `pkl-linux-aarch64`,
   `pkl-linux-amd64` and `pkl-macos-aarch64`.
3. Commit both to `main`.
4. Run the Release workflow with the version as a tag, such as `v0.33.2`. With "dry run" it
   packages and signs and publishes nothing.

The workflow publishes the packages to the `platform.engineering/pel` repository and attaches
them to a GitHub release.

## Building locally

With `ops` and [just](https://just.systems) on `PATH`:

```sh
just                # the packages for every platform, in out/, unsigned
SIGN=--sign just    # signed with the publisher's key, from the key store
```
