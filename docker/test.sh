#!/bin/sh
set -eu

bin_dir=$1
exit_code=1 # fail if we dont run any tests

for file in $bin_dir/*; do
  name=$(basename $file)
  case $name in test:*)
    echo "Running $name"
    $file
    exit_code=0
    ;;
  esac
done

exit $exit_code
