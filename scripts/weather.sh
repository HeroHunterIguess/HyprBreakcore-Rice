#!/bin/bash

# Requires openweathermap API key.
API_KEY="<API_KEY>"
CITY="<CITY>"
UNITS="Imperial"

# Get weather information & format it
weather=$(curl -sf "https://api.openweathermap.org/data/2.5/weather?q=${CITY}&units=${UNITS}&appid=${API_KEY}")
if [ ! -z "$weather" ]; then
    temp=$(echo "$weather" | jq ".main.temp" | cut -d "." -f 1)
    echo "${temp}°F"
else
    echo "No weather data."
fi
