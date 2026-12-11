# Disha — "Sunrise Path"

A calm, editorial Flutter career-guidance app for students in **English, हिन्दी (Hindi), and मराठी (Marathi)**.

## Included Screens
- **Home** (`lib/screens/home_screen.dart`): Scroll-reactive Deep Forest top bar, dark hero with glowing custom-painted compass and gradient headline, asymmetric bento stat cards (Total XP, Steps done, Badges, Streak), scroll-brightening inspiring statement, `"Continue your path"` card with `+10 XP` float & confetti, and a swipeable/auto-sliding student story card.
- **Quiz** (`lib/screens/quiz_screen.dart`): Top progress bar, 1 question at a time, 2x2 emoji picture cards with 3px green border & tick on selection.
- **Result** (`lib/screens/result_screen.dart`): Dark hero card with counting-up match percentage, confetti celebration, and two smaller alternative career cards below.
- **Roadmap** (`lib/screens/roadmap_screen.dart`): Zigzag 72px milestone circles (green tick, pulsing orange, grey lock) connected by a self-drawing winding path and bottom-sheet step completion.
- **Learn** (`lib/screens/learn_screen.dart`): Filterable 2-minute lesson cards with `"2 min"` and `"+10 XP"` chips, empty-state view, and bottom-sheet reader.
- **Profile** (`lib/screens/profile_screen.dart`): Avatar, level progress bar, live XP, 2x2 badge grid, and Language (`English` / `हिन्दी` / `मराठी`) + Class (`9`–`12`) selectors.

## Bundled Fonts (No Runtime Download)
All fonts are bundled locally in `assets/fonts/`:
- `Baloo2-Variable.ttf` (headings & big numbers)
- `Mukta-Regular.ttf`, `Mukta-Medium.ttf`, `Mukta-SemiBold.ttf`, `Mukta-Bold.ttf` (body, buttons & labels)

## Running the App
Once the Flutter SDK is installed on your computer, run these commands in this folder:

```powershell
flutter create .
flutter pub get
flutter test
flutter run
```
