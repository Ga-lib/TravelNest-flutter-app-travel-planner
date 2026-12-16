# TravelNest: Flutter travel planner

[![Flutter tests](https://github.com/Ga-lib/TravelNest-flutter-app-travel-planner/actions/workflows/flutter.yml/badge.svg)](https://github.com/Ga-lib/TravelNest-flutter-app-travel-planner/actions/workflows/flutter.yml)

TravelNest is a Flutter mobile app for people who love to travel. You can browse places, read their details, save favourites, and manage your own account, all with a clean Material Design interface.

## Features

- **Accounts:** sign up with your name, a username and a password, then log in. Wrong or empty details show a clear error.
- **Search:** find places by name or description from the home screen.
- **Place details:** address, opening hours, phone number and a description for every place.
- **Saved places:** save or remove places, and see them all in one list.
- **Profile:** shows the signed-in user's name, with Settings, FAQ and log out.
- **Settings:** change your display name, hide or show phone numbers, and clear saved places.
- **FAQ:** short answers to common questions, in expandable cards.

## Try it

A demo account is ready on first launch: username **demo**, password **travel123**.
You can also create your own account with **SIGN UP**.

Accounts, settings and saved places stay in memory while the app is open. Nothing is sent to a server.

## Run it

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install).

```bash
cd wanderlist_app
flutter pub get
flutter run          # pick an emulator, a phone or Chrome
flutter test         # run the unit and widget tests
```

## Project structure

```
wanderlist_app/
├── lib/
│   ├── main.dart                 app entry point
│   ├── models/                   Place, AppUser
│   ├── services/
│   │   ├── auth_service.dart     sign up, log in, log out, sign-up rules
│   │   ├── data_service.dart     places, search, saved places
│   │   └── settings_service.dart app settings (ValueNotifier)
│   └── screens/                  login, sign up, home, place details,
│                                 saved places, profile, settings, FAQ
└── test/                         auth unit tests and widget tests for every flow
```

## Tests

`flutter test` runs unit tests for the sign-up and login rules, plus widget tests for:
- logging in, wrong passwords and empty fields
- signing up, including mismatched passwords
- opening the FAQ and Settings from the profile, and renaming the user
- the setting that hides phone numbers

GitHub Actions runs `flutter analyze` and `flutter test` on every push.

## Screenshots

1. Login Page

<img width="496" height="912" alt="image" src="https://github.com/user-attachments/assets/f412adb4-8525-4b51-bccb-1734943705a6" />

2. Home Page

<img width="497" height="912" alt="image" src="https://github.com/user-attachments/assets/89f2f9fa-2227-4024-b3cf-85049a05d959" />
<img width="493" height="912" alt="image" src="https://github.com/user-attachments/assets/34641d6f-15b8-4387-a922-77fe286deef8" />

3. Place Details Page

<img width="494" height="905" alt="image" src="https://github.com/user-attachments/assets/c8ed60ab-cfcd-4b72-82dc-2c27c3a1e7b7" />
<img width="496" height="909" alt="image" src="https://github.com/user-attachments/assets/8a01764f-653f-404e-9cdc-c9255be31d49" />

4. Saved Places Page

<img width="495" height="914" alt="image" src="https://github.com/user-attachments/assets/5c2a7fc8-b3aa-42cc-93a9-c30fa2e8943a" />

5. Profile Page

<img width="494" height="910" alt="image" src="https://github.com/user-attachments/assets/07e447cc-017f-42d0-b3fd-234f540751a2" />
<img width="493" height="904" alt="image" src="https://github.com/user-attachments/assets/786470d1-7ab5-4204-ae6e-dcea066ada91" />
