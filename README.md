# Cafe App (Flutter)

A small cafe app demonstrating a menu, product details, cart, and BLoC state management. Built with Flutter and a clean layered architecture.

---

## 🚀 Getting Started

1. **Install Flutter SDK** and ensure it is in your PATH.
2. **Get dependencies**:
   ```bash
   flutter pub get

Run the app:
    flutter run

Run tests (optional):
    flutter test

Architecture

This project uses Clean Architecture / Layered Architecture:

lib/
├─ features/
│  ├─ products/
│  │  ├─ domain/       # Entities & repository interface
│  │  ├─ data/         # Repository implementation & data sources
│  │  └─ presentation/ # Screens & BLoC
│  ├─ carts/
│  │  ├─ domain/       # CartItem entity
│  │  ├─ data/         # CartRepository & LocalDataSource
│  │  └─ presentation/ # Screens & Cart BLoC
├─ main.dart           # App entry point



Layer Details

Data Layer: Handles data access and persistence.
Example: ProductRepository, CartLocalDataSource

Domain Layer: Defines entities and contracts (interfaces).
Example: Product, CartItem, ProductRepository interface

Presentation Layer: UI screens and BLoC for state management.
Example: MenuPage, CartPage, ProductDetailPage, ProductBloc, CartBloc

🧩 State Management

Uses BLoC (Business Logic Component) for predictable state management.

Benefits:

Decouples UI from business logic

Fully unit-testable

Supports multiple concurrent data sources (Products + Cart)

Pages use BlocBuilder to reactively render state changes.

Events and States are defined per BLoC for clear and predictable behavior.

📝 Features

Display product menu with image, name, and price

Filter and search by category

View product details

Add/remove/change quantity in the cart

Persist cart locally (Hive / SharedPreferences)

Unit tests for cart logic

Clean architecture with clear separation of layers

📦 Dependencies

flutter_bloc

equatable

cached_network_image

shared_preferences
