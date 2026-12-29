#!/bin/sh
# scripts/build.sh, then every tests/*.ei with an .out next to it, its output compared with that. Exits 1 on a failure.
# scripts/compare.sh is the wide comparison with the reference, which needs Rust and a real tokenizer.json.
here=$(cd "$(dirname "$0")/.." && pwd -P)
sh "$here/scripts/build.sh" || exit $?
. "$here/scripts/env.sh"
cd "$here" || exit 1
fail=0
for f in tests/*.ei; do
  [ -f "${f%.ei}.out" ] || continue
  got=$(ei run "$f" 2>&1 < /dev/null)
  if [ "$got" = "$(cat "${f%.ei}.out")" ]; then echo "ok   $f"; else echo "FAIL $f"; echo "$got" | diff "${f%.ei}.out" - | head -20; fail=1; fi
done
[ $fail = 0 ] && echo "ALL OK"
exit $fail
