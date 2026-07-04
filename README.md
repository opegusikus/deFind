# deFind

A Flutter app for travellers. Point the camera at any product — deFind identifies it, translates the name into your language, and suggests an equivalent available back home.

Built for tourists abroad (e.g. visiting Japan) who encounter unfamiliar products and want to know what they are and whether something similar exists in their home country.

## Features

- Scan any product label or packaging with the camera or gallery
- AI-powered identification via Claude (Anthropic)
- Returns product name, translated name, description, and a local analog suggestion
- Supports English, Ukrainian, Japanese, and Portuguese UI
- 3 free scans per day per account

## Install

1. Clone the repo and install Flutter dependencies:
   ```bash
   flutter pub get
   ```
2. Create a `.env` file in the project root — see the backend repo for the required variables.

## Run

```bash
flutter run
```
