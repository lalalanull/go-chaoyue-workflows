#!/bin/sh
set -eu
cd "$(dirname "$0")/../skills"

copy() {
    if [ "${1-}" = --check ]; then
        diff -u "$2" "$3"
    else
        mkdir -p "$(dirname "$3")"
        cp "$2" "$3"
    fi
}

group=workflow
root=$group/chaoyue-run
for stage in setup clarify spec plan implement retro status resume perspectives; do
    skill=$group/chaoyue-$stage
    case $stage in
        implement) skill=$group/chaoyue-dev ;;
        perspectives) skill=review/chaoyue-views ;;
    esac
    copy "${1-}" "$root/references/record.md" "$skill/references/record.md"
    for template in workflow tasks; do
        copy "${1-}" "$root/templates/$template.md" "$skill/templates/$template.md"
    done
    case $stage in
        status|resume|perspectives) continue ;;
    esac
    for target in "$root" "$group/chaoyue-resume"; do
        out="$target/references/stages/$stage.md"
        if [ "${1-}" = --check ]; then
            sed 's|(references/record.md)|(../record.md)|g' "$skill/SKILL.md" | diff -u "$out" -
        else
            mkdir -p "$(dirname "$out")"
            sed 's|(references/record.md)|(../record.md)|g' "$skill/SKILL.md" > "$out"
        fi
    done
done
