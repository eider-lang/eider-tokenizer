#!/bin/sh
# Print the path of the reference program (tools/reference), built if it has to be. Needs Rust.
set -e
cd "$(dirname "$0")/../tools/reference"
cargo build --release --locked --quiet >&2
echo "${CARGO_TARGET_DIR:-$PWD/target}/release/reference"
