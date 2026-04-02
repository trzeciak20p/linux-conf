# tooltip
artist=$(playerctl metadata artist)
title=$(playerctl metadata title)
arttit="${artist}\r\n${title}"
tooltip=${arttit//&/'&amp;'} #curate &

# class
player_status=$(playerctl status)
class="${player_status,,}" #lowercase

# percentage
percentage=0;
if [ "$player_status" = "Playing" ]; then
	percentage=100;
elif [ "$player_status" = "Paused" ]; then
	percentage=0;
else
	class="no";
	#exit 1
fi

#echo ${player_status}
#echo ${class}
echo "{\"tooltip\": \"$tooltip\", \"class\": \"$class\", \"percentage\": $percentage}"
