# Service Tracker App

A Flutter mobile application for tracking service records with CRUD operations using BLoC pattern and SQLite database.

## Features

- **Create** new service records with client information
- **Read/View** all service records in a list
- **Update** existing service records
- **Delete** service records with confirmation
- **Search** functionality to find specific records
- **Status tracking** with four options:
  - Partial
  - Awaiting Parts
  - Access Required
  - Completed

## Architecture

- **State Management**: Flutter BLoC (Business Logic Component)
- **Local Database**: SQLite with sqflite package
- **Pattern**: Clean architecture with separation of concerns

## Project Structure

```
service_tracker_app/
├── lib/
│   ├── bloc/
│   │   ├── service_bloc.dart
│   │   ├── service_event.dart
│   │   └── service_state.dart
│   ├── database/
│   │   └── database_helper.dart
│   ├── models/
│   │   └── service_record.dart
│   ├── screens/
│   │   ├── home_screen.dart
│   │   └── service_form_screen.dart
│   └── main.dart
├── pubspec.yaml
└── README.md
```

## Dependencies

- `flutter_bloc: ^8.1.3` - State management
- `equatable: ^2.0.5` - Value equality
- `sqflite: ^2.3.0` - SQLite database
- `path: ^1.8.3` - Path manipulation
- `intl: ^0.18.1` - Date formatting

## Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK (3.0.0 or higher)
- Android Studio / Xcode (for running on emulators)
- A physical device or emulator

### Installation

1. **Navigate to the project directory:**
   ```bash
   cd service_tracker_app
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

   Or for a specific platform:
   ```bash
   flutter run -d android
   flutter run -d ios
   flutter run -d windows
   ```

### Building the App

**For Android:**
```bash
flutter build apk
# or for app bundle
flutter build appbundle
```

**For iOS:**
```bash
flutter build ios
```

**For Windows:**
```bash
flutter build windows
```

## Usage

### Adding a Service Record

1. Tap the green "Create" button on the home screen
2. Fill in all required fields:
   - Client Name
   - Location
   - Fault Description
   - Resolution
3. Select a status from the dropdown menu
4. Tap "Save" to store the record

### Viewing Records

- All service records are displayed on the home screen
- Each card shows:
  - Client name
  - Location
  - Fault description (truncated)
  - Resolution (truncated)
  - Status badge with color coding
  - Creation date and time

### Editing a Record

1. Tap the blue edit icon on any service record card
2. Modify the fields as needed
3. Tap "Update" to save changes

### Deleting a Record

1. Tap the red delete icon on any service record card
2. Confirm deletion in the dialog
3. The record will be removed from the database

### Searching Records

1. Use the search bar at the top of the home screen
2. Type any keyword (searches across all fields)
3. Results are filtered in real-time
4. Clear the search to view all records again

## Status Color Coding

- 🟢 **Green**: Completed
- 🟠 **Orange**: Partial
- 🔵 **Blue**: Awaiting Parts
- 🔴 **Red**: Access Required

## Database Schema

The SQLite database stores records with the following structure:

| Column | Type | Description |
|--------|------|-------------|
| id | INTEGER | Primary key (auto-increment) |
| clientName | TEXT | Client's name |
| location | TEXT | Service location |
| faultDescription | TEXT | Description of the fault |
| resolution | TEXT | How the issue was resolved |
| status | TEXT | Current status of service |
| createdAt | TEXT | Timestamp (ISO 8601 format) |

## BLoC Pattern Implementation

The app uses the BLoC pattern for state management:

- **Events**: Actions triggered by user interactions
  - LoadServices
  - AddService
  - UpdateService
  - DeleteService
  - SearchServices

- **States**: Different states of the application
  - ServiceInitial
  - ServiceLoading
  - ServiceLoaded
  - ServiceError
  - ServiceOperationSuccess

## Troubleshooting

### Common Issues

**Issue**: Dependencies not found
```bash
flutter pub get
flutter clean
flutter pub get
```

**Issue**: Database errors
- Delete the app from your device/emulator
- Reinstall to create a fresh database

**Issue**: Build errors
```bash
flutter clean
flutter pub get
flutter run
```

## Future Enhancements

- Export records to PDF/CSV
- Cloud backup and sync
- Image attachments for service records
- Service history timeline
- Push notifications for pending services
- Analytics and reporting

## License

This project is created for educational and personal use.

## Support

For issues or questions, please create an issue in the project repository.
