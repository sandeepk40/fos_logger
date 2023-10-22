input="./coverage_ignore_list"

filterString=""
while IFS= read -r line
do
  filterString+="$line "
done < "$input"
lcov --remove coverage/lcov.info $filterString -o coverage/new_lcov.info