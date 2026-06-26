#!/bin/bash

batt=$(pmset -g batt | grep -oE '[0-9]+%' | tr -d '%')
charging=$(pmset -g batt | grep -q 'AC Power' && echo 1 || echo 0)

if [ "$charging" -eq 1 ]; then
  if [ "$batt" -eq 100 ]; then
    icon='󰁹󱐋'
  elif [ "$batt" -gt 90 ]; then
    icon='󰂂󱐋'
  elif [ "$batt" -gt 80 ]; then
    icon='󰂁󱐋'
  elif [ "$batt" -gt 70 ]; then
    icon='󰂀󱐋'
  elif [ "$batt" -gt 60 ]; then
    icon='󰁿󱐋'
  elif [ "$batt" -gt 50 ]; then
    icon='󰁾󱐋'
  elif [ "$batt" -gt 40 ]; then
    icon='󰁽󱐋'
  elif [ "$batt" -gt 30 ]; then
    icon='󰁼󱐋'
  elif [ "$batt" -gt 20 ]; then
    icon='󰁻󱐋'
  else
    icon='󰂃󱐋'
  fi
else
  if [ "$batt" -gt 95 ]; then
    icon='󰁹'
  elif [ "$batt" -gt 85 ]; then
    icon='󰂂'
  elif [ "$batt" -gt 75 ]; then
    icon='󰂁'
  elif [ "$batt" -gt 65 ]; then
    icon='󰂀'
  elif [ "$batt" -gt 55 ]; then
    icon='󰁿'
  elif [ "$batt" -gt 45 ]; then
    icon='󰁾'
  elif [ "$batt" -gt 35 ]; then
    icon='󰁽'
  elif [ "$batt" -gt 20 ]; then
    icon='󰁼'
  else
    icon='󰂃'
  fi
fi

echo "${batt}% ${icon}"
