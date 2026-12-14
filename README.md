# Toku

![Home screen](docs/screenshots/home.png)

A small Japanese vocabulary app for learning words by ear. Pick a category, tap
the play button next to a word, and hear it while you read the Japanese and
English spelling side by side.

## What is in it

Four categories, each on its own screen:

- **Numbers** - 1 to 10 with the Japanese name and an image for each number.
- **Family members** - the words for father, mother, brother, sister and the
  rest of the family.
- **Colors** - color words, shown on a colored card with an image.
- **Phrases** - everyday phrases such as good morning and thank you.

The home screen is a grid of colored cards, one per category. Inside a category
each row shows the Japanese name, the English name, and a play button that plays
that word's audio clip from the app's assets.

## Running it

```bash
flutter pub get
flutter run
```

Requires Flutter 3.x (the project's SDK constraint is `>=3.0.0 <4.0.0`). The
Android build targets minSdk 23.

## Checks

The repository runs these on every push and pull request through GitHub Actions
(`.github/workflows/flutter.yml`):

- `flutter analyze` - clean, no issues.
- `flutter test` - one widget test that builds the app and checks the home
  screen comes up.
- `flutter build apk --debug` - proves the Android build still works.

Locally the same three pass, plus `flutter build web --release`, so the app also
runs in a browser.

## Screenshots

Both are real captures of the app running in a browser at 390x844, taken from
the release web build in this repository.

| Home | Numbers |
| --- | --- |
| ![Home](docs/screenshots/home.png) | ![Numbers](docs/screenshots/numbers.png) |

## Known limits

- The audio and images are the ones that came with the project; there is no
  download step, so the app is fully offline but its size grows with the assets.
- Vocabulary is fixed at the four categories above. There is no progress
  tracking, no quiz mode and no search.
- Each row owns one audio player, released when the row is disposed, so audio
  stops when you leave the screen.
