line=$(hyprctl workspaces | awk '1 == NR % 9 && $3 > 0 {print $3}')
line=$(echo "${line}" | sort -n)
echo "${line}"
