**Daleelak** is a modern, high-performance mobile application designed to be the ultimate digital gateway for tourism in Syria. It provides tourists and locals with a comprehensive guide to historical landmarks, natural sites, restaurants, and essential services.

---

## ✨ Features
- **Explore Syria:** Browse landmarks categorized by governorate (Aleppo, Damascus, Latakia, etc.).
- **Rich Details:** View high-quality images, historical background, and operating hours for each location.
- **Interactive Maps:** Integrated Google Maps to find the exact location and get directions.
- **Smart Filtering:** Filter destinations by category (Historical, Nature, Entertainment, Hospitality).
- **Real-time Data:** Powered by a cloud backend for instant updates.

---

## 🛠 Tech Stack
- **Framework:** [Flutter](https://flutter.dev/) (Cross-platform Android & iOS).
- **State Management:** [BLoC/Cubit](https://pub.dev/packages/flutter_bloc) for clean and predictable state transitions.
- **Backend-as-a-Service:** [Supabase](https://supabase.com/) (Database, Authentication, and Storage).
- **Architecture:** **Clean Architecture** (Data, Domain, and Presentation layers) to ensure scalability and testability.
- **Mapping:** [Google Maps Flutter](https://pub.dev/packages/google_maps_flutter).

---

## 🏗 Project Structure
The project follows a modular structure to maintain a clean codebase:
```text
lib/
├── core/            # Common utilities, themes, and error handling.
├── features/        # Each feature (home, search, details) has its own:
│   ├── data/        # Repositories & Data sources.
│   ├── domain/      # Entities & Use cases.
│   └── presentation/ # BLoCs, Pages, and Widgets.
└── main.dart        # Entry point of the app.
