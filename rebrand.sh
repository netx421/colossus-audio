#!/usr/bin/env bash
#
# Rebrand COLOSSUS → COLOSSUS in this repo.
# Case-sensitive mapping:
#   COLOSSUS  -> COLOSSUS
#   Colossus  -> Colossus
#   colossus  -> colossus
#
# Run from the repo root: ./rebrand.sh
#

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT_DIR"

echo "Rebranding COLOSSUS → COLOSSUS in: $ROOT_DIR"
echo "Make sure your git working tree is clean before running this."
echo

########################################
# 1) Rename files and directories
########################################

echo "Step 1/2: Renaming files and directories whose names contain COLOSSUS/colossus/Colossus…"

# Walk deepest first so we rename children before parents
find . -depth -print0 | while IFS= read -r -d '' PATHNAME; do
    # Skip .git and common build dirs entirely
    case "$PATHNAME" in
        ./\.git|./\.git/*) continue ;;
        ./build|./build/*) continue ;;
        ./cmake-build-*|./cmake-build-*/*) continue ;;
        ./dist|./dist/*) continue ;;
    esac

    DIRNAME=$(dirname "$PATHNAME")
    BASENAME=$(basename "$PATHNAME")
    NEWNAME="$BASENAME"

    # Apply case-sensitive replacements to the *name*
    if [[ "$NEWNAME" == *COLOSSUS* ]]; then
        NEWNAME="${NEWNAME//COLOSSUS/COLOSSUS}"
    fi
    if [[ "$NEWNAME" == *Colossus* ]]; then
        NEWNAME="${NEWNAME//Colossus/Colossus}"
    fi
    if [[ "$NEWNAME" == *colossus* ]]; then
        NEWNAME="${NEWNAME//colossus/colossus}"
    fi

    if [[ "$NEWNAME" != "$BASENAME" ]]; then
        OLD_FULL="$PATHNAME"
        NEW_FULL="$DIRNAME/$NEWNAME"
        echo "  mv '$OLD_FULL' → '$NEW_FULL'"
        mv -- "$OLD_FULL" "$NEW_FULL"
    fi
done

echo "Path renaming complete."
echo

########################################
# 2) Replace inside files (sources, headers, configs, etc.)
########################################

echo "Step 2/2: Rewriting file contents…"

# Helper: decide if a file looks binary by extension
is_binary_ext() {
    case "$1" in
        *.png|*.jpg|*.jpeg|*.gif|*.bmp|*.ico|*.icns|*.svgz|*.tga|*.psd|*.kra|\
        *.ogg|*.wav|*.flac|*.mp3|*.m4a|*.mid|*.midi|\
        *.so|*.a|*.o|*.dll|*.exe|*.bin|*.dat|\
        *.zip|*.tar|*.gz|*.xz|*.bz2|*.7z|*.rar|\
        *.pdf|*.ttf|*.otf|*.woff|*.woff2)
            return 0 ;;
        *)
            return 1 ;;
    esac
}

# Traverse all files (post-rename) and rewrite text ones
find . -type f -print0 | while IFS= read -r -d '' FILE; do
    # Skip .git and build dirs again
    case "$FILE" in
        ./\.git|./\.git/*) continue ;;
        ./build|./build/*) continue ;;
        ./cmake-build-*|./cmake-build-*/*) continue ;;
        ./dist|./dist/*) continue ;;
    esac

    # Skip obvious binary stuff by extension
    if is_binary_ext "$FILE"; then
        continue
    fi

    # Only touch files that actually contain one of the strings
    if grep -qE 'COLOSSUS|Colossus|colossus' "$FILE"; then
        echo "  patching: $FILE"
        # Order matters: do the all-caps first so we don't mangle partials
        sed -i \
            -e 's/COLOSSUS/COLOSSUS/g' \
            -e 's/Colossus/Colossus/g' \
            -e 's/colossus/colossus/g' \
            "$FILE"
    fi
done

echo
echo "Rebrand complete."
echo "You can now run your usual build (cmake/make/ninja) as COLOSSUS."

