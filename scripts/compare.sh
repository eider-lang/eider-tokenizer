#!/bin/sh
# Compare with the reference: every character's normal form, and the tokens of many texts and pairs. Needs Rust.
#   compare.sh TOKENIZER.json TEXTS.jsonl      each line a JSON text or [text, text]
set -e
json=$(realpath "$1"); texts=$(realpath "$2")
here=$(cd "$(dirname "$0")/.." && pwd -P)
cd "$here"
r=$(sh scripts/reference.sh)
. "$here/scripts/env.sh"
ei build tests/tools/tokens.ei -o target/tokens
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
same() { if [ "$(sha256sum < "$t/a")" = "$(sha256sum < "$t/b")" ]; then echo "ok   $1"; else echo "FAIL $1"; diff "$t/a" "$t/b" | head -6; exit 1; fi; }
"$r" normal > "$t/a"; target/tokens normal "$t/b"; same "every character"
for most in 512 128 16 9 7 3; do
  "$r" ids "$json" $most < "$texts" > "$t/a"; target/tokens ids "$json" $most "$texts" "$t/b"; same "tokens, at most $most"
done
