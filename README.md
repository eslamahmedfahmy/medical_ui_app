# Medical Appointment App (UI)

[![Flutter CI](https://github.com/eslamahmedfahmy/medical_ui_app/actions/workflows/flutter.yml/badge.svg)](https://github.com/eslamahmedfahmy/medical_ui_app/actions/workflows/flutter.yml)

A Flutter UI for booking doctor appointments: find a doctor, pick a time, and pay.

## Screens

- Home and feed
- Doctor information with ratings
- Schedule selection (weekly date picker, time range)
- Map with nearby doctors (Google Maps)
- Booking overview and payment processing
- Chat and profile
- Bottom sheets, floating actions and staggered animations

Screenshots from the release web build in headless Chrome at phone size (390 x 844), taken after the final font changes. The screens show the app's built-in demo data.

| Home | Community | Consultation | Profile |
| --- | --- | --- | --- |
| <img src="docs/screenshots/home.png" width="200"> | <img src="docs/screenshots/community.png" width="200"> | <img src="docs/screenshots/chat.png" width="200"> | <img src="docs/screenshots/profile.png" width="200"> |

The map, doctor details, schedule and payment screens are not in the screenshots.

## Tech stack

Flutter, Dart, flutter_screenutil, google_maps_flutter, flutter_rating_bar, flutter_staggered_animations, weekly_date_picker.

Note: front-end UI only, no backend.

## Getting started

```bash
git clone https://github.com/eslamahmedfahmy/medical_ui_app.git
cd medical_ui_app
flutter pub get
flutter run
```

Google Maps needs your own API key. On Android, put `MAPS_API_KEY=your-key` in `~/.gradle/gradle.properties` (or pass `-PMAPS_API_KEY=...` to Gradle). Without a key the map screen shows no tiles. The iOS project has no Maps key set up yet.

## Tests and CI

`flutter test` runs 3 widget tests: the home tab renders, the schedule dialog does not continue until a time range is picked, and the booking overview shows the chosen day and time. GitHub Actions runs analyze, test, a web build and a debug APK build on every push and pull request.

## Known limits

- Not run on a phone or emulator. Only the analyzer, the widget tests and CI builds (web and debug APK) were run.
- The home screen holds its content back for 4 seconds on purpose (staggered animation delay).
- In a widget-test render (which lacks the bold font) the "Next Appointment" card overflowed by 2.6 px. It did not show up in the web build above, but other screen sizes and fonts were not checked.
- Dependencies that still build on `package:flutter/material.dart` (time_range, favorite_button) are why the app has not moved to `material_ui`. `deprecated_member_use` is ignored in `analysis_options.yaml` for that reason.

## License

MIT, see [LICENSE](LICENSE).

Fonts: Montserrat and Mulish are bundled under the SIL Open Font License 1.1. The Mulish license is in [fonts/Mulish/OFL.txt](fonts/Mulish/OFL.txt). Mulish source: https://github.com/googlefonts/mulish

## Author

**Eslam Fahmy** · [LinkedIn](https://www.linkedin.com/in/eslam-ahmed-fahmy-340220202)
