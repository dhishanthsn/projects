#!/usr/bin/env bash

# Transcribed from the project report appendix:
# "f_artifacts program" (printed pages 24–27).

if [ -d "f_dump" ] || [ -f "f_dump" ]; then
    echo "[found prior dump]"
    echo -en "rm f_dump? (y/n) "

    read -rn1 choice

    if [ "$choice" = y ]; then
        rm -r f_dump
        echo -e "\nremoved f_dump.\n"
    else
        echo "abort."
        exit
    fi
fi

commands=(
    "termux-audio-info" "termux-battery-status" "termux-camera-info"
    "termux-notification-list" "termux-sensor -l"
    "termux-sensor -an 1" "termux-sms-list"
    "termux-wifi-connectioninfo" "termux-info"
    "termux-telephony-deviceinfo"
)

menu=(
    "audio_info" "battery_status" "camera_info"
    "notification" "sensor_list"
    "sensor_data" "sms"
    "wifi_con_info" "termux-info"
    "tel_dev_info"
)

stat=(1 1 1 1 1 1 1 1 1 1)

length=10
blankLine=9
cursor=0

function menu() {
    :'
    #fg
    red: 31
    green: 32

    #bg
    grey: 47
    '

    echo -en "\e[0m\e[32m"
    for ((i=0; i<length; i++)); do
        echo -e " ${menu[i]}"
    done
    echo -e "\e[0m"
}

menu

echo -e " start"
echo -en "\e[$(( length + 2 ))A\e[47m"
echo -en "\e[s"

while true; do
    read -r -s -n 1 input

    if [ "$input" = k ] && [ "$cursor" != 0 ]; then
        cursor=$(( cursor - 1 ))

        if [ "$cursor" = "$blankLine" ]; then
            echo -en "\e[2K\r start\r"
            echo -en "\e[1A"
        fi

        echo -en "\e[1A\e[47m"

    elif [ "$input" = j ] && [ "$cursor" != "${length}" ]; then
        cursor=$(( cursor + 1 ))

        if [ "$cursor" = "$length" ]; then
            echo -en "\e[0m\e[2B\e[2K\r"
            echo -en " \e[47;30mstart\e[0m "
            continue
        fi

        echo -en "\e[0m\e[0B\e[47m"

    elif [[ "$input" = 'm' ]]; then
        if [[ ${stat[cursor]} == 1 ]]; then
            echo -en "\e[0m\e[31m ${menu[cursor]}\r"
            stat[cursor]=0
        else
            echo -en "\e[0m\e[32m ${menu[cursor]}\r"
            stat[cursor]=1
        fi

    elif [[ "$input" = r ]]; then
        if [[ "$cursor" != 0 ]]; then
            echo -en "\e[u"
            cursor=0
        fi

        menu
        echo -en "\e[u"

    elif [[ "$input" = s ]]; then
        echo -en "\e[u\e[$((length + 1))B\e[0m"
        echo -en "\e[2K"
        break

    elif [[ "$input" = q ]]; then
        echo -en "\e[u\e[$((length + 1))B\e[0m abort.\e[2B\r"
        exit
    fi
done

mkdir f_dump
cd f_dump || exit

termux-api-start > /dev/null

for ((i=0; i<length; i++)); do
    if [[ ${stat[i]} = 1 ]]; then
        eval ${commands[i]} > $"${menu[i]}.json"
        echo -en "\e[2K\r \e[0m${menu[i]}"
    fi
done

echo -en "\e[2K\r \e[0mdone.\n\n"
