#!/usr/bin/env bash
#
# Create a standard ESP-IDF root CMakeLists.txt in each immediate
# subdirectory that contains a "main" directory.
#
# Usage:
#   ./create_idf_cmake_files.sh /path/to/ESP32/projects
#
# Existing CMakeLists.txt files are never overwritten.

set -euo pipefail

PARENT_DIR="${1:-.}"

if [[ ! -d "$PARENT_DIR" ]]; then
    echo "Error: directory does not exist: $PARENT_DIR" >&2
    exit 1
fi

PARENT_DIR="$(realpath "$PARENT_DIR")"
created=0
skipped=0

while IFS= read -r -d '' project_dir; do
    project_name="$(basename "$project_dir")"

    # Convert the directory name into a safe CMake project identifier.
    cmake_name="$(printf '%s' "$project_name" | sed 's/[^A-Za-z0-9_]/_/g')"

    root_cmake="$project_dir/CMakeLists.txt"

    if [[ -e "$root_cmake" ]]; then
        echo "SKIP: $root_cmake already exists"
        ((skipped+=1))
        continue
    fi

    cat > "$root_cmake" <<EOF
cmake_minimum_required(VERSION 3.16)

include(\$ENV{IDF_PATH}/tools/cmake/project.cmake)

project(${cmake_name})
EOF

    echo "CREATED: $root_cmake"
    ((created+=1))
done < <(find "$PARENT_DIR" -mindepth 2 -maxdepth 2 -type d -name main -printf '%h\0' | sort -zu)

echo
echo "Finished. Created: $created | Skipped: $skipped"
echo "Only project directories containing a main/ folder were considered."
