#!/usr/bin/env sh
set -eu

SRC=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)

if [ "$#" -gt 0 ]; then
    TARGETS="$*"
else
    TARGETS="$HOME/.agents/skills/fivem-dev $HOME/.claude/skills/fivem-dev $HOME/.codex/skills/fivem-dev"
fi

for TARGET in $TARGETS; do
    if [ "$TARGET" = "$SRC" ]; then
        echo "skip (this is the source): $TARGET"
        continue
    fi
    mkdir -p "$(dirname "$TARGET")"
    rm -rf "$TARGET"
    mkdir -p "$TARGET"
    ( cd "$SRC" && tar --exclude=.git --exclude=.github --exclude=install.ps1 --exclude=install.sh -cf - . ) | ( cd "$TARGET" && tar -xf - )
    echo "installed: $TARGET"
done

echo
echo "Codex has no skill loader. If ~/.codex/AGENTS.md does not already reference the skill, add:"
echo "  When a task involves FiveM resources or Lua files under a FiveM resource folder, read ~/.codex/skills/fivem-dev/SKILL.md before writing code."
