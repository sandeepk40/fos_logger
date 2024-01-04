#!/bin/bash

input="./coverage_ignore_list"

filterString=""
while IFS= read -r line
do
  filterString+="$line "
done < "$input"
echo $filterString
# shellcheck disable=SC2086
lcov --remove coverage/lcov.info $filterString -o coverage/new_lcov.info