#!/bin/bash

set -e

_main(){
    local screen_out="alsa_output.pci-0000_2d_00.1.hdmi-stereo"
    local anal_out="alsa_output.pci-0000_2f_00.4.analog-stereo"
    
    actual_out="$(pactl get-default-sink)" || exit 1
    
    if [ "$actual_out" = "$anal_out" ]; then 
        # ninilameilleure
        pactl set-default-sink "$screen_out"
        exit 0 
    fi
    pactl set-default-sink "$anal_out"
}


_main