# Currency and Weather CLI

## Problem Statement

Freelancers and other individuals in Cameroon who receive payments in foreign currencies such as US Dollars (USD) and Euros (EUR) often need a quick way to convert their earnings into Central African CFA francs (XAF).

Additionally, planning daily activities can be challenging without access to current weather information, especially during rainy seasons.

Checking exchange rates and weather conditions manually can be inconvenient and time-consuming.

## Project Goals

The goal of this project is to develop two Bash command-line tools that retrieve real-time information from external APIs.

- **Currency Converter (`fx.sh`):** Converts between different currencies using live exchange rates.
- **Weather Tool (`meteo.sh`):** Retrieves current weather conditions, including temperature, description, and humidity, for a specified city.

The project also demonstrates how Bash scripts communicate with external APIs, process JSON responses, validate user input, and handle network and API errors.

## Tech Stack

- **Bash:** Scripting language.
- **cURL:** Makes HTTP requests to external APIs.
- **jq:** Extracts and processes JSON data.
- **awk:** Performs currency calculations.
- **ExchangeRate API:** Provides live currency exchange rates.
- **wttr.in:** Provides current weather information.
- **Git and GitHub:** Version control and project hosting.

## Project Structure

```text
bash-11-currency-weather-cli/
├── fx.sh
├── meteo.sh
├── lib.sh
├── README.md
└── screenshots/
```

### Shared Library (`lib.sh`)

The project uses a shared library to avoid repeating common functionality.

- `die()`: Displays error messages and exits with the appropriate status code.
- `fetch()`: Makes HTTP requests using cURL and returns the response body alongside its HTTP status code.

## Features

### Currency Converter (`fx.sh`)

- Converts currencies using live exchange rates.
- Accepts uppercase and lowercase currency codes.
- Validates amounts and currency codes.
- Displays converted amounts to two decimal places.
- Handles unsupported currencies and API errors.
- Uses appropriate exit codes for invalid input and request failures.

### Weather Tool (`meteo.sh`)

- Retrieves current weather information for a specified city.
- Uses Yaounde as the default city.
- Supports city names containing spaces.
- Displays temperature, weather description, and humidity.
- Handles network and HTTP errors.

## Installation and Setup

1. Clone the repository:

   ```bash
   git clone YOUR_REPOSITORY_URL
   ```

2. Navigate into the project directory:

   ```bash
   cd bash-11-currency-weather-cli
   ```

3. Install the required dependencies:

   ```bash
   sudo apt install curl jq gawk
   ```

4. Make the scripts executable:

   ```bash
   chmod +x fx.sh meteo.sh
   ```

## Usage

### Currency Conversion

Convert 100 US Dollars to Central African CFA francs:

```bash
./fx.sh 100 USD XAF
```

General format:

```bash
./fx.sh AMOUNT FROM TO
```

### Weather Information

Get the weather for the default city (Yaounde):

```bash
./meteo.sh
```

Specify a city:

```bash
./meteo.sh Bamenda
```

Specify a city with spaces:

```bash
./meteo.sh "Douala Bonaberi"
```

### Currency Converter

![Currency Converter](screenshots/Screenshot%20From%202026-11-03%2001-21-28.png)

### Weather Tool

![Weather Tool](screenshots/Screenshot%20From%202026-11-03%2001-20-14.png)

## What I Learned

- Writing reusable Bash functions.
- Validating command-line arguments.
- Making API requests using cURL.
- Processing JSON responses with jq.
- Performing calculations using awk.
- Handling API and network errors.
- Managing project versions with Git and GitHub.

## Author

**Tata Stanley Mbajing*

Frontend Developer

Email: <stanleymbajingtata@gmail.com>
