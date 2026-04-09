#!/bin/bash
if [ $# -ne 2 ]; then
  echo "Usage: $0 <input.pgm> <output.pgm>"
  echo "Example: ./run.sh data/input.pgm data/output.pgm"
  exit 1
fi

./bin/edge_detect "$1" "$2"