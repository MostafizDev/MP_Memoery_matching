# Memory Match – Flutter Game

## Project Structure

```
memory_match/
├── lib/
│   ├── main.dart                    # App entry point
│   ├── models/
│   │   └── memory_card.dart         # Card data model
│   ├── controllers/
│   │   └── game_controller.dart     # Game logic & state (ChangeNotifier)
│   ├── screens/
│   │   └── game_screen.dart         # Main game UI screen
│   └── widgets/
│       └── card_widget.dart         # Flip animation card widget
└── pubspec.yaml                     # Dependencies (provider ^6.1.2)
```

## How to Configure & Run

### Prerequisites
- Flutter SDK ≥ 3.0.0 installed
- Android Studio or VS Code with Flutter plugin
- A connected Android/iOS device or emulator

### Steps

1. **Clone / unzip** the project folder.

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run on emulator or device:**
   ```bash
   flutter run
   ```

4. **Build APK:**
   ```bash
   flutter build apk --release
   ```

## Gameplay

- The board has **20 cards** (10 emoji pairs) arranged in a 4×5 grid.
- Tap any card to flip it and reveal the emoji.
- Tap a second card — if they match, they stay face-up (green border).
- If they don't match, both flip back after 0.8 seconds.
- The game tracks **moves**, **elapsed time**, and **pairs found**.
- When all 10 pairs are found a **"You Win!"** overlay appears.
- Tap **Restart** at any time to shuffle and start a new game.

## Dependencies

| Package    | Version | Purpose                   |
|------------|---------|---------------------------|
| provider   | ^6.1.2  | State management (ChangeNotifier) |
| flutter    | SDK     | UI framework              |
