# deFind

A Flutter app that uses AI to identify products from photos and translate their names into Ukrainian, along with local Ukrainian market alternatives.

Point the camera at any product — deFind sends the image to Claude (Anthropic) and returns the product name, a Ukrainian translation, a short description, and a suggested local analog.

## Install

1. Clone the repo and install Flutter dependencies:
   ```bash
   flutter pub get
   ```
2. Create a `.env` file in the project root:
   ```
   ANTHROPIC_API_KEY=your_key_here
   ```

## Run

```bash
flutter run
```

Toggle **Mock mode** on the home screen to skip API calls and use a fake result during development.
