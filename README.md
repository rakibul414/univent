# Univent - Event Management App

A Flutter application built with Clean Architecture principles following Uncle Bob's guidelines and SOLID principles.

## Architecture

This project follows **Clean Architecture** with three distinct layers:

### 1. Domain Layer (Core Business Logic)
- **Entities**: Pure Dart classes representing business objects
- **Repository Interfaces**: Abstract contracts for data operations
- **Use Cases**: Individual business logic operations

### 2. Data Layer
- **Models**: Data Transfer Objects extending Domain Entities with JSON serialization
- **Repository Implementations**: Concrete implementations of domain repositories
- **Data Sources**: Remote (API) and Local (Cache) data providers

### 3. Presentation Layer
- **BLoC**: State management with flutter_bloc
- **Pages**: Screen-level widgets
- **Widgets**: Reusable UI components

## Project Structure

```
lib/
├── core/
│   ├── constants/
│   ├── di/                    # Dependency Injection (GetIt)
│   ├── error/                 # Failures & Exceptions
│   ├── network/               # API Client & Network Info
│   ├── usecases/              # Base UseCase class
│   └── utils/                 # Validators & Helpers
└── features/
    └── [feature_name]/
        ├── data/
        │   ├── datasources/
        │   ├── models/
        │   └── repositories/
        ├── domain/
        │   ├── entities/
        │   ├── repositories/
        │   └── usecases/
        └── presentation/
            ├── bloc/
            ├── pages/
            └── widgets/
```

## Tech Stack

- **State Management**: flutter_bloc
- **Dependency Injection**: get_it
- **HTTP Client**: dio
- **Functional Programming**: dartz (Either, Option)
- **Code Generation**: freezed, json_serializable
- **Local Storage**: shared_preferences

## Getting Started

1. Install dependencies:
```bash
flutter pub get
```

2. Run code generation (when needed):
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

3. Run the app:
```bash
flutter run
```

## Development Guidelines

- Always follow the three-layer architecture
- Use `const` constructors where possible
- Keep widgets small and focused
- Return `Either<Failure, Success>` from repositories and use cases
- Implement proper error handling at each layer
- Use dependency injection for all dependencies
- Write unit tests for business logic (use cases)

## Adding a New Feature

1. Create folder structure under `lib/features/[feature_name]/`
2. Implement domain layer (entities, repository interface, use cases)
3. Implement data layer (models, data sources, repository implementation)
4. Implement presentation layer (bloc, pages, widgets)
5. Register dependencies in `injection_container.dart`
