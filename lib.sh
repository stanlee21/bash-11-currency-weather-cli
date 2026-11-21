#!/bin/bash

# Display an error message and exit
die() {
    echo "Error: $1" >&2
    exit "${2:-1}"
}

# Make an HTTP request and return the response with its HTTP status
fetch() {
    local response

    if ! response=$(curl -sS --max-time 10 -w '\n%{http_code}' "$1"); then
        die "Unable to connect to the API. Check your internet connection." 1
    fi

    printf '%s\n' "$response"
}
