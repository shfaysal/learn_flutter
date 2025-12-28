# e_shop Project Context

## Project Overview
This is a Flutter application designed as an e-shop. It utilizes `go_router` for navigation and features a standard bottom navigation bar layout for the main application interface.

## Architecture & Technologies
- **Framework:** Flutter
- **Language:** Dart
- **Navigation:** `go_router` (v14.0.0)
- **Linting:** `flutter_lints`
- **State Management:** Currently relies on simple static services (e.g., `AuthService`).

## Directory Structure
- `lib/app/`: Contains main application screens accessible via the bottom navigation (Home, Profile, Settings).
- `lib/auth/`: Contains authentication-related screens (Login, Register).
- `lib/routes/`: configuring application routing.
    - `app_routes.dart`: Exports the main `GoRouter` instance.
    - `app_routes_config.dart`: Defines the main app routes and shell route (BottomNavBar).
    - `auth_routes.dart`: Defines authentication routes.
    - `routes_name.dart`: Constants for route paths.
- `lib/services/`: Business logic and services (currently contains `AuthService`).

## Key Files
- `lib/main.dart`: Application entry point. Configures `MaterialApp.router`.
- `lib/routes/app_routes.dart`: Aggregates all route configurations.
- `lib/services/auth_service.dart`: A simple static service managing login state.

## Development Commands

### Run the App
```bash
flutter run
```

### Run Tests
```bash
flutter test
```

### Install Dependencies
```bash
flutter pub get
```

### Linting
The project uses `flutter_lints`. Analysis options are configured in `analysis_options.yaml`.

### github
https://github.com/shfaysal/learn_flutter.git
