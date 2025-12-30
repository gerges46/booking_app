## Booking App

Modern Flutter booking application with Clean Architecture, Cubit state management, and partial offline support for a production-ready experience.

### Project Overview

- **Domain**: Bookings, notifications, booking reminders, admin management.
- **Architecture**: Clean Architecture with strict separation of layers (presentation, domain, data, core).
- **State Management**: Cubit (`flutter_bloc`) for all feature flows.
- **Offline Mode**: Paginated bookings are cached and used as a fallback when the network is unavailable.

### Architecture (Clean Architecture + Cubit)

- **Presentation layer**
  - Flutter widgets, pages, and `Cubit` classes.
  - Cubits depend **only on Use Cases**, not directly on repositories or data sources.
  - Examples: `BookingCubit`, `NotificationCubit`, `ReminderCubit`, `ThemeCubit`, admin cubits.
- **Domain layer**
  - Entities, repositories (abstract), and use cases.
  - All use cases return `Either<Failure, Result>` where `Failure` is a core alias for a localized error message.
  - Examples:
    - Network: `ObserveNetworkStatusUseCase` (listens to connectivity changes).
    - Notifications: `GetNotificationsUseCase`, `MarkNotificationReadUseCase`, `MarkAllNotificationsReadUseCase`, `DeleteNotificationUseCase`, `DeleteAllNotificationsUseCase`.
    - Reminders: `GetUpcomingRemindersUseCase`.
- **Data layer**
  - Concrete repository implementations and remote data sources (`DioClient`-based HTTP).
  - Handles mapping between raw API responses and domain entities and converts exceptions into domain-level failures via `ApiErrorHandler`.
- **Core layer**
  - Shared utilities: `DioClient`, `NetworkInfo` (connectivity), constants, theming, routing, and `Failure` type.

### Features

- **Bookings (User)**
  - Create, update, delete bookings.
  - Paginated listing with offline cache for the most recent successful page of results.
- **Notifications**
  - List user notifications.
  - Mark a single notification as read.
  - Mark all notifications as read.
  - Delete a single notification.
  - Delete all notifications.
- **Booking Reminders**
  - Fetch upcoming booking reminders for the user.
- **Admin Panel**
  - Manage users, services, and bookings (filtering and status update flows).
- **Offline Mode**
  - `BookingRemoteDataSourceImpl.getUserBookingsPaginated` caches the last successful paginated response.
  - On network error, the data source transparently falls back to the cached result (if available).
- **Theming**
  - Light/Dark theme support via `ThemeCubit` and `SharedPreferences`.

### Testing Approach

To keep the suite **minimal but meaningful**, only core behaviors are covered:

- **Use Case Test (success + failure)**
  - `GetNotificationsUseCase` is tested with a fake `NotificationRepository`:
    - Success: returns a non-empty list of `NotificationEntity` objects.
    - Failure: returns a `Left` with a failure message, ensuring error propagation works.
- **Repository / Offline Fallback Test**
  - `BookingRemoteDataSourceImpl.getUserBookingsPaginated` is tested for offline fallback:
    - When the network layer throws, the data source returns the last cached paginated result stored in `SharedPreferences`.

The focus is on verifying **domain correctness and offline behavior** without adding heavy widget or integration tests. Additional tests can be added in the future for more exhaustive coverage if needed.

### How to Run the Project

- **Prerequisites**
  - Flutter SDK installed (version compatible with `sdk: ^3.10.4` in `pubspec.yaml`).
  - Android/iOS/Web tooling as per standard Flutter setup.

- **Install dependencies**
  ```bash
  flutter pub get
  ```

- **Run the app**
  ```bash
  flutter run
  ```

- **Run tests**
  ```bash
  flutter test
  ```

### Folder Structure Overview

- **`lib/core`**
  - `constants/` – API endpoints, strings, and shared constants.
  - `network/` – `DioClient`, `ApiErrorHandler`, `NetworkInfo`, and network-related use cases.
  - `theme/` – app theming and `ThemeCubit`.
  - `routes/` – central route definitions.
  - `widgets/` – shared UI components.
  - `error/` – `Failure` type used by use cases.
- **`lib/features`**
  - `auth/` – authentication flows, cubits, data sources, repositories, and entities.
  - `user/`
    - `booking/` – booking entities, repositories, data sources (including offline caching), cubits, and UI pages.
    - `notifications/` – notifications and reminders (entities, repositories, use cases, cubits, and widgets).
    - `home/` – user home page and summary views.
  - `admin/` – admin bookings, services, and users (with their own cubits and repositories).
  - `splash/`, `onboarding/` – initial user flows.
- **`test/`**
  - `features/user/notifications/domain/usecases/` – minimal use case tests.
  - `features/user/booking/data/datasources/` – offline fallback tests for bookings.
  - Additional widget tests can be added under `test/` as needed.

This structure keeps the project **modular, testable, and production-ready**, while enforcing that Cubits communicate only with use cases and not with repositories or data sources directly.
