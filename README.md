# ✈️ Travel Cubit App - Destination Discovery & Travel Guide

**Travel Cubit App** is a clean, responsive travel mobile application built with **Flutter**. It leverages the **Cubit** pattern alongside **Equatable** for predictable state management, fetching live destination data and travel packages via REST APIs.

---

## ✨ Key Features

- **🌍 Explore Destinations:** Browse curated travel destinations, tourist attractions, and trip details fetched dynamically via REST APIs.
- **⚡ Predictable State Management:** Built using `flutter_bloc` (**Cubit**) to cleanly separate business logic from the UI layer.
- **🔄 Value-Based State Equality:** Uses `equatable` to optimize widget rebuilds and handle loading, success, and error states efficiently.
- **🎨 Clean & Responsive UI:** Structured with custom assets and Material Design components for a smooth user experience.

---

## 🛠️ Tech Stack & Packages

- **Framework:** Flutter & Dart
- **State Management:** `flutter_bloc` (`Cubit`), `bloc`
- **State Comparison:** `equatable`
- **Networking:** `http`
- **UI & Assets:** `cupertino_icons`, Custom `assets/`

---

## 🚀 Getting Started

1. **Clone the repository:**
   ```bash
   git clone https://github.com
   ```
2. **Install dependencies:**
   ```bash
   flutter pub get
   ```
3. **Run the app:**
   ```bash
   flutter run
   ```
