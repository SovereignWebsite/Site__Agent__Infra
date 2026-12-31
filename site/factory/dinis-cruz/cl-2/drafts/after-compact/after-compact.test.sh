#!/usr/bin/env bash
# Tests tools/after-compact.sh: which area it loads for a session. Usage: bash after-compact.test.sh <path to after-compact.sh>
set -u; H=$(realpath "$1"); T=$(mktemp -d); trap 'rm -rf "$T"' EXIT; fail=0
ME=session_01TESTme0000000000000000; OTHER=session_01TESTother000000000000; U=https://claude.ai/code
repo() { rm -rf "$T/r"; mkdir -p "$T/r"; cd "$T/r" && git init -q .; }
area() { mkdir -p "site/factory/$1"; printf '%s\n' "$2" > "site/factory/$1/setup.json"; }   # <folder> <json>
run() { CLAUDE_CODE_REMOTE_SESSION_ID="${SID-cse_${ME#session_}}" bash "$H"; }
t() { local name="$1" want="$2" not="$3" out rc; out=$(run); rc=$?
  if [ $rc = 0 ] && grep -qF -- "$want" <<<"$out" && { [ -z "$not" ] || ! grep -qF -- "$not" <<<"$out"; }; then echo "ok    $name"; else echo "FAIL  $name (exit $rc)"; grep -E "area|STOP" <<<"$out" | sed 's/^/        /'; fail=1; fi; }
own='{"agent":"a","session":"'$U/$ME'","parent":{"session":"'$U/$OTHER'"}}'; child='{"agent":"b","session":"'$U/$OTHER'","parent":{"agent":"a","session":"'$U/$ME'"}}'
repo; area o/acc/a "$own";                                   t "own session" "Your area: site/factory/o/acc/a." "STOP"
repo; area o/acc/a-child "$child"; area o/acc/z "$own";      t "a child that names it as parent comes first" "Your area: site/factory/o/acc/z." "a-child"
repo; area o/acc/a "$child";                                 t "only as parent" "STOP: no setup.json" "Your area:"
repo;                                                        t "no setup.json at all" "STOP: no setup.json" "Your area:"
repo; area o/acc/a "$own"; area o/acc/b "$own";              t "two of its own" "STOP: more than one" "Your area:"
repo; area o/acc "$own";                                     t "area one level up" "Your area: site/factory/o/acc." "STOP"
repo; area o/acc/a '{"session":"'$ME'"}';                    t "the bare id" "Your area: site/factory/o/acc/a." "STOP"
repo; area o/acc/a '{"session":"'$U/${ME}9'"}';              t "a longer id that begins the same" "STOP: no setup.json" "Your area:"
repo; area o/acc/a 'not json '$ME; area o/acc/b "$own";      t "a broken file beside it" "Your area: site/factory/o/acc/b." "STOP"
repo; area o/acc/a '{"session":"session_"}'; SID= t "no session id in the environment" "STOP: no setup.json" "Your area:"
exit $fail
