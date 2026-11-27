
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
- Responsive booking form layout
- Animated room preference selection
- Animated breakfast selection card

## UI Enhancements

The booking form interface was customised with:

- Navy and teal colour theme
- Centred booking card with rounded corners
- Improved spacing and form organisation
- Icons for input fields and booking controls
- Organised Guest Information and Reservation Details sections
- Animated room selection label using `AnimatedSwitcher`
- Animated breakfast card using `AnimatedContainer`

## Technology Stack

- **Framework:** Flutter
- **Programming Language:** Dart
- **Testing:** Flutter Test (`flutter_test`)
- **Code Analysis:** Flutter Analyze
- **CI/CD:** GitHub Actions
- **Version Control:** Git and GitHub

## Project Structure

```text
lib/
├── main.dart
├── booking_form_page.dart
├── room_list_page.dart
├── room_type.dart
└── validators.dart

test/
├── booking_form_test.dart
├── room_list_test.dart
└── validators_test.dart

.github/
└── workflows/
    └── ci.yml
```

## Requirements and Validation

The application implements REQ-12: Reserve a room only after the guest enters valid details.

The five acceptance criteria cover:

- **AC1:** Empty form validation
- **AC2:** Invalid phone number validation
- **AC3:** Name length validation
- **AC4:** Successful booking and navigation to the room list
- **AC5:** Clearing the name validation error after correcting the input

## Testing and Quality Assurance

Automated tests are implemented using Flutter's `flutter_test` package.

| Quality Metric | Result |
|---|---:|
| Total automated tests | 23 |
| Tests passed | 23 |
| Tests failed | 0 |
| Code coverage | 92.35% |
| Flutter analysis | No issues found |

### Run Tests Locally

Install project dependencies:

```bash
flutter pub get
```

Run static analysis:

```bash
flutter analyze
```

Run automated tests:

```bash
flutter test
```

Generate code coverage:

```bash
flutter test --coverage
```

The coverage report is generated at:

```text
coverage/lcov.info
```

## Continuous Integration (CI/CD)

GitHub Actions is configured to automatically perform quality checks whenever changes are pushed to the `main` branch or a pull request is created.

The workflow performs the following steps:

1. Check out the repository.
2. Set up the specified Flutter version.
3. Install project dependencies.
4. Run Flutter static analysis.
5. Execute automated tests with coverage.
6. Upload the LCOV coverage report as a workflow artifact.

Workflow configuration:

```text
.github/workflows/ci.yml
```

## GitHub Repository

[Hotel Reservation App — Source Code](https://github.com/TCO4/TMA3084_G02_97306_Hotel_Reservation_App)

## GitHub Releases

[View Project Releases](https://github.com/TCO4/TMA3084_G02_97306_Hotel_Reservation_App/releases)

## Known Limitations

- Booking information is not permanently stored in a database.
- The application currently demonstrates the booking flow and room selection interface.
- No external payment gateway or hotel management backend is integrated.

## Author

**Bruce anak Ini**

Matrix Number: 97306

Group: G02

TMA3084 Software Engineering Laboratory
