#!/bin/sh
# Write bert_data.ei and the expected answers of the tests, from the reference. Needs Rust.
set -e
cd "$(dirname "$0")/.."
r=$(sh scripts/reference.sh)
mkdir -p target
"$r" tables > target/bert_data.ei && mv target/bert_data.ei bert_data.ei
for most in 512 16 9 3; do "$r" ids tests/data/tokenizer.json $most < tests/data/texts.jsonl > tests/data/ids-$most.txt; done
