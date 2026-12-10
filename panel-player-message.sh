#!/bin/zsh

# Mensaje personalizado para panel

# Guardar valor del commando de playerctl en una variable
track=$(playerctl -p spotify,%any metadata --format "{{ artist }} - {{ title }}" 2>&1)

if [[ "$track" == "No players found" ]]; then
  echo "Hello, World"
else
  echo "$track"
fi 
