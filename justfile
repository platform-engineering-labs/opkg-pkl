# The version of Pkl that is packaged. pkl.sha256 has the SHA-256 of each of
# its programs: change both together.
export VERSION := "0.33.2"
URL := f"https://github.com/apple/pkl/releases/download/{{VERSION}}/"
# Set SIGN=--sign to sign the packages with the publisher's key, which the
# key store has: see `ops keypair import`.
SIGN := env("SIGN", "")

# Build the package for every platform, into out/.
default: clean darwin-arm64 linux-arm64 linux-x8664

darwin-arm64: (pkg "pkl-macos-aarch64" "darwin" "arm64")

linux-arm64: (pkg "pkl-linux-aarch64" "linux" "arm64")

linux-x8664: (pkg "pkl-linux-amd64" "linux" "x8664")

# Download one of Pkl's programs, check it against pkl.sha256, and package it.
pkg file os arch:
    mkdir -p "dist/{{os}}-{{arch}}/bin" out
    curl -fsSL -o "dist/{{os}}-{{arch}}/bin/pkl" "{{URL}}{{file}}"
    echo "$(awk -v file="{{file}}" '$2 == file { print $1 }' pkl.sha256)  dist/{{os}}-{{arch}}/bin/pkl" | shasum -a 256 -c -
    chmod 755 "dist/{{os}}-{{arch}}/bin/pkl"
    ops opkg build Opkgfile --os {{os}} --arch {{arch}} --target-path "dist/{{os}}-{{arch}}" --output-path out {{SIGN}}

# Publish what was built to the tree's repository.
publish channel="stable":
    ops publish out/*.opkg --channel {{channel}}

clean:
    rm -rf dist out
