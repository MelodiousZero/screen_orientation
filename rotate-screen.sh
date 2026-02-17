#Bash command for orientation of screen. 

line=$(/usr/bin/xrandr --query -display :0.0 | grep "^eDP-1" | grep -oE "normal|left|right|inverted" | head -n 1)
if [ "$line" = "normal" ]; then
    xrandr --output eDP-1 --rotate left
else
    xrandr --output eDP-1 --rotate normal
fi
