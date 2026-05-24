# Panini World Cup 2026 Album - Flutter App

A complete, production-ready Flutter mobile application for managing a Panini World Cup 2026 sticker album collection. Built with clean architecture, SQLite local database, and comprehensive trading system.

## Features

- **User Authentication**: Local registration and login with password hashing
- **Album Management**: Browse all 48 countries organized by group with progress tracking
- **Sticker Collection**: Add stickers to your collection with duplicate detection
- **In-Person Validation**: Quick sticker ID validation for physical trading sessions
- **Trading System**:
  - Physical trades with meeting point coordination
  - Virtual trades between registered users
  - Trade dashboard with status tracking (Pending, Accepted, Completed)
- **Statistics**: Collection progress, stickers per group, trading activity metrics
- **Offline-First**: Works completely offline with local SQLite database
- **Dark Theme**: Gold and red accents inspired by official Panini branding

## Architecture

The app follows clean architecture principles with the following layers:

```
lib/
├── core/               # Constants, theme, utils, database
│   ├── constants/      # App-wide constants
│   ├── database/       # SQLite database helper with seed data
│   ├── theme/          # Material Design theme configuration
│   └── utils/          # Utility functions (password, validation, etc.)
├── data/               # Data layer (models, datasources, repositories)
│   ├── datasources/    # Local SQLite datasources
│   ├── models/         # Data models extending domain entities
│   └── repositories/   # Repository implementations
├── domain/             # Domain layer (entities, use cases)
│   ├── entities/       # Core business entities
│   └── usecases/       # Business logic (use cases)
├── presentation/       # Presentation layer (screens, widgets, providers)
│   ├── providers/      # State management (Riverpod)
│   ├── screens/        # App screens organized by feature
│   ├── widgets/        # Reusable widgets
│   └── routes.dart     # Navigation configuration
└── main.dart           # App entry point
```

## Database Schema

### Tables

- **paises_mundial_2026**: 48 countries across 12 groups
- **laminas_panini_2026**: 960 stickers (20 per country)
  - Position 1: Shield (ESCUDO)
  - Positions 2-12: Players (11)
  - Position 13: Team photo (EQUIPO)
  - Positions 14-20: Players (7)
- **usuarios**: User accounts with hashed passwords
- **coleccion_usuario**: User's collected stickers with quantity tracking
- **intercambios**: Trade proposals/exchanges
- **intercambio_detalle**: Items included in each trade

### Sticker Numbering

- Format: `XXXNN` where XXX is country ISO3 code, NN is position (01-20)
- Example: `COL10` = Colombia position 10, `ESP01` = Spain shield

## Technology Stack

- **Framework**: Flutter 3.13+
- **State Management**: Riverpod
- **Navigation**: go_router
- **Local Database**: sqflite
- **Crypto**: Hashed password storage (SHA-256)
- **UI Components**: Material Design 3

## Setup & Installation

### Prerequisites

- Flutter SDK 3.13.0 or higher
- Dart 3.1.0 or higher
- Android SDK (for Android builds)
- Xcode (for iOS builds)

### Installation Steps

1. **Clone or navigate to project:**
   ```bash
   cd PaniniDAM
   ```

2. **Install dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run the app:**
   ```bash
   flutter run
   ```

### Build for Android

```bash
flutter build apk
# or for app bundle
flutter build appbundle
```

### Build for iOS

```bash
flutter build ios
```

## Project Structure Explanation

### Core Layer

- **Constants**: App-wide configuration and database schema definitions
- **Theme**: Dark theme with gold/red accents, colors, shadows, gradients
- **Database**: SQLite helper with complete seed data for all countries and stickers
- **Utils**: Password hashing, validation, date formatting utilities

### Data Layer

- **Datasources**: Low-level database operations using sqflite
- **Models**: Data classes extending domain entities with JSON serialization
- **Repositories**: Clean API for accessing data through repositories

### Domain Layer

- **Entities**: Pure Dart objects representing business domain (Usuario, Pais, Lamina, etc.)
- Independent of framework and UI concerns

### Presentation Layer

- **Providers**: Riverpod state management for authentication, collection, trades
- **Screens**: Full-featured screens for each feature
- **Widgets**: Reusable UI components
- **Routes**: GoRouter configuration for navigation

## Key Features Implementation

### 1. User Authentication
- Registration with email validation
- Login with password verification
- Session state persistence in memory
- Password hashing using SHA-256

### 2. Album Visualization
- 48 countries organized in 12 groups (A-L)
- Individual country cards with progress bars
- Team albums showing 5x4 sticker grid
- Collected stickers in color, missing in grayscale
- Special stickers (shield, team photo) with gold shimmer

### 3. Sticker Registration
- Dropdown-based sticker selection
- Automatic duplicate detection
- Quantity tracking for duplicates
- Quick addition interface

### 4. In-Person Validation
- Fast ID lookup (format: XXXNN)
- Instant collection status check
- Perfect for physical trading sessions

### 5. Trading System
- **Physical Trades**: Meeting point coordination, free text location
- **Virtual Trades**: Between registered users with duplicate verification
- **Status Tracking**: Pending → Accepted → Completed workflow
- **Dashboard**: Tabbed view of all trade states

### 6. Statistics
- Total stickers collected (X/960)
- Completion percentage with visual progress bar
- Per-group sticker counts
- Duplicates available for trading
- Completed trades count

## Database Seeding

The database is automatically seeded on first launch with:
- All 48 countries (groups A-L)
- All 960 stickers with realistic attributes
- Proper relationships between countries and stickers

No external files needed - seed data is embedded as Dart constants.

## Error Handling

- All async operations include try-catch blocks
- User-friendly error messages
- Loading states on all async operations
- Network-resilient due to offline-first design

## State Management

Riverpod providers for:
- **Authentication**: Login, registration, logout, session management
- **Collection**: Add stickers, track collection progress, duplicates
- **Trading**: Create trades, manage trade lifecycle, view status
- **UI State**: Loading states, error messages, data caching

## Design System

### Colors
- **Background**: Deep blue (#0A0E27)
- **Accent Gold**: #D4AF37 (Panini brand color)
- **Accent Red**: #DC143C (Crimson)
- **Text Primary**: White
- **Borders**: Dark gray (#3A3F54)

### Components
- Card shadows for depth
- Rounded corners (8-16px radius)
- Smooth transitions and animations
- Responsive grid layouts

## Performance Optimizations

- Lazy loading of collections
- Efficient database queries with indexing
- Riverpod caching for frequently accessed data
- Minimal widget rebuilds with proper provider setup
- Lightweight image placeholders (no image loading)

## Testing

To run tests:
```bash
flutter test
```

## Building for Production

### Pre-release Checklist

1. Update version in pubspec.yaml
2. Update app icon (place in android/ and ios/ directories)
3. Build and test on real devices
4. Check for console errors and warnings
5. Test all features offline

### Android Release

```bash
flutter build apk --release
# or
flutter build appbundle --release
```

### iOS Release

```bash
flutter build ios --release
```

## Troubleshooting

### Database Issues
- Delete app data and reinstall if database corruption occurs
- Database is located in app's documents directory

### Missing Stickers
- Verify seed data loaded correctly by checking database
- Restart app if collection doesn't show immediately

### Build Issues
- Run `flutter clean` and `flutter pub get`
- Update Flutter: `flutter upgrade`

## Future Enhancements

- Image loading from URLs for stickers
- Cloud sync with backend server
- Multi-user trading marketplace
- Push notifications for trade activity
- Sticker scanning via camera
- Social features and collections sharing

## License

This project is provided as-is for demonstration purposes.

## Support

For issues and questions, refer to Flutter documentation at flutter.dev
