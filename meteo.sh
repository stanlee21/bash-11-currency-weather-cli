#!/bin/bash

# Load shared helper functions
source "$(dirname "$0")/lib.sh"

# Get the city from the argument or use the default
city="${1:-${METEO_CITY:-Yaounde}}"

# Replace spaces in the city name with +
city_url="${city// /+}"

# Build the weather API URL
url="https://wttr.in/${city_url}?format=j1"

# Fetch weather information
response=$(fetch "$url") || exit 1

# Separate the HTTP status from the response body
http_status="${response##*$'\n'}"
response="${response%$'\n'*}"

# Check the HTTP response
if [[ ! "$http_status" =~ ^2[0-9][0-9]$ ]]; then
    die "Weather API returned HTTP $http_status for '$city'. Check the city name or try again." 2
fi

# Stop if the API request returned no data
if [ -z "$response" ]; then
    die "No weather data was received." 1
fi

# Extract current weather information
weather=$(echo "$response" | jq -r '
    .current_condition[0] |
    {
        temperature: .temp_C,
        humidity: .humidity,
        description: .weatherDesc[0].value
    }
')

# Check whether valid weather information was returned
if [ "$(echo "$weather" | jq -r '.temperature // empty')" = "" ]; then
    die "Unable to read weather information." 1
fi

# Extract weather details
temperature=$(echo "$weather" | jq -r '.temperature')
description=$(echo "$weather" | jq -r '.description')
humidity=$(echo "$weather" | jq -r '.humidity')

# Display weather information on one line
echo "$city: ${temperature}°C, $description, humidity ${humidity}%"
