
# Hotel Reservation App

![Flutter CI](https://github.com/TCO4/TMA3084_G02_97306_Hotel_Reservation_App/actions/workflows/ci.yml/badge.svg)

A Flutter-based Hotel Reservation App developed for TMA3084 Software Engineering Laboratory.

## Features

- Guest name and phone number validation
- Check-in date selection
- Guest quantity selection (1–6 guests)
- Room preference selection (Single, Double, Family)
- Optional breakfast selection
- Hotel policy agreement
- Expandable room list

## Technologies Used

- Flutter
- Dart
- Material Design 3
- GitHub Actions
- Flutter Test

## Project Structure

```text
lib/
├── main.dart
├── booking_form_page.dart
├── room_list_page.dart
├── room_type.dart
└── validators.dart

test/
├── validators_test.dart
├── booking_form_test.dart
└── room_list_test.dart

.github/
└── workflows/
    └── ci.yml
```

## Testing

Automated testing is implemented using Flutter's testing framework.

| Test File | Tests |
|---|---:|
| validators_test.dart | 14 |
| booking_form_test.dart | 5 |
| room_list_test.dart | 2 |
| **Total** | **21** |

### Test Coverage

- Achieved coverage: **72.79%**
- Required coverage target: 60%
- Static analysis: No issues found
- Automated tests: All passing

## Continuous Integration

GitHub Actions automatically performs:

1. Flutter environment setup
2. Dependency installation
3. Flutter static analysis
4. Automated testing with coverage
5. Coverage report artifact upload

## Getting Started

Clone the repository:

```bash
git clone https://github.com/TCO4/TMA3084_G02_97306_Hotel_Reservation_App.git
```

Navigate into the project:

```bash
cd TMA3084_G02_97306_Hotel_Reservation_App
```

Install dependencies:

```bash
flutter pub get
```

Run the application:

```bash
flutter run
```

Run automated tests:

```bash
flutter test
```

Generate coverage:

```bash
flutter test --coverage
```

---

Developed as part of TMA3084 Software Engineering Laboratory.
