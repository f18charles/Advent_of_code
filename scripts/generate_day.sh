#!/bin/bash
set -e

if [ -z "$1" ]; then
  echo "Usage: $0 <day_number>"
  exit 1
fi

DAY_NUM=$1
if ! [[ "$DAY_NUM" =~ ^[0-9]+$ ]]; then
  echo "Error: day_number must be a positive integer"
  exit 1
fi

# Pad day number to 2 digits
DAY=$(printf "%02d" "$DAY_NUM")
DIR="Day${DAY}"

# Create directory structure
mkdir -p "$DIR"/{go,python,java,typescript,javascript}

# Go
cat > "$DIR/go/go.mod" <<EOF
module adventofcode/$DIR

go 1.22
EOF

cat > "$DIR/go/main.go" <<EOF
package main

import "fmt"

func main() {
}
EOF

# Python
cat > "$DIR/python/day_${DAY}.py" <<EOF
#!/usr/bin/env python3
"""Day ${DAY_NUM} solutions."""

def main():
    pass

if __name__ == "__main__":
    main()
EOF

# Java
cat > "$DIR/java/main.java" <<EOF
public class main {
    public static void main(String[] args) {
    }
}
EOF

# TypeScript
cat > "$DIR/typescript/index.ts" <<EOF
// Day ${DAY_NUM} solution

export function main(): void {
}

main();
EOF

# JavaScript
cat > "$DIR/javascript/index.js" <<EOF
// Day ${DAY_NUM} solution

function main() {
}

main();
EOF

# README
cat > "$DIR/README.md" <<EOF
# Day ${DAY_NUM}

## Context
[Describe the problem context here]

## Approach
[Describe your approach here]
EOF

echo "Created $DIR with boilerplate for all languages"