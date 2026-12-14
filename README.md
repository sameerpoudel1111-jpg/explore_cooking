# Explore Cooking

<p align="center">
  <strong>A Flutter-Based Meal Discovery Application</strong>
</p>

<p align="center">
  Developed as a final project for the Mobile App Design course.
</p>

---

## 1. Student Information

| Field | Information |
|---|---|
| Student Name | Poudel saugat |
| Student ID | 2024691286 |
| Project Title | Explore Cooking |
| Repository | [https://github.com/sameerpoudel1111-jpg/explore_cooking](https://github.com/sameerpoudel1111-jpg/explore_cooking) |

---

## 2. Overview & Key Features

Explore Cooking is a Flutter mobile application for browsing meal categories and recipes from **TheMealDB REST API**.

- **Browse Categories:** The app uses the `http` package to retrieve meal categories from TheMealDB.
- **Meal List:** Selecting a category opens a list of meals in the `MealListScreen`.
- **Meal Details:** `MealDetailScreen` shows the meal image, category, cuisine area, paired ingredients and measures, and cooking instructions.
- **Search:** `SearchScreen` searches for meals by name through TheMealDB API.
- **Favorite Meals:** `FavoritesStorage` uses `shared_preferences` to save and remove favorite meal IDs locally.
- **Persistent Favorites:** Saved favorites remain available after the app is closed and restarted.
- **Bottom Navigation:** `MainShell` provides three tabs: **Home**, **Search**, and **Favorites**.
- **About Dialog:** The app bar information button opens an About dialog containing the student name, student ID, and `assets/sameer.jpeg` profile image.

---

## 3. Project Structure

```text
explore_cooking/
|
|-- android/
|   `-- app/src/main/AndroidManifest.xml
|
|-- assets/
|   `-- sameer.jpeg
|
|-- lib/
|   |-- models/
|   |   |-- category.dart
|   |   `-- meal.dart
|   |-- services/
|   |   |-- meal_api.dart
|   |   `-- favorites_storage.dart
|   |-- screens/
|   |   |-- home_screen.dart
|   |   |-- meal_list_screen.dart
|   |   |-- meal_detail_screen.dart
|   |   |-- search_screen.dart
|   |   `-- favorites_screen.dart
|   |-- widgets/
|   |   `-- meal_card.dart
|   `-- main.dart
|
|-- pubspec.yaml
`-- README.md
```

| File or Directory | Description |
|---|---|
| `lib/models/category.dart` | Defines the `Category` model and converts category JSON data. |
| `lib/models/meal.dart` | Defines the `Meal` model, including the paired ingredient and measure lists. |
| `lib/services/meal_api.dart` | Handles category, meal-list, meal-detail, and search API requests. |
| `lib/services/favorites_storage.dart` | Stores, reads, and removes favorite meal IDs with `shared_preferences`. |
| `lib/screens/` | Contains the Home, Meal List, Meal Detail, Search, and Favorites screens. |
| `lib/widgets/meal_card.dart` | Defines the reusable `MealCard` used in meal lists and search results. |
| `lib/main.dart` | Defines `MyApp`, the `MainShell` bottom navigation, and the About dialog. |
| `assets/sameer.jpeg` | Student profile image displayed in the About dialog. |
| `pubspec.yaml` | Defines Flutter dependencies and application assets. |
| `android/app/src/main/AndroidManifest.xml` | Contains the Android `INTERNET` permission required for API requests. |

---

## 4. API and Packages

The app communicates with TheMealDB using:

```text
https://www.themealdb.com/api/json/v1/1
```

| Package | Purpose |
|---|---|
| `http` | Sends REST API requests to TheMealDB. |
| `shared_preferences` | Saves favorite meal IDs on the device. |
| `flutter` | Builds the mobile user interface. |

The `MealApi` class provides methods for loading categories, filtering meals by category, retrieving meal details by ID, and searching by meal name.

---

## 5. How to Run

### Requirements

- Flutter SDK
- Dart SDK
- Android Studio or Visual Studio Code
- Android emulator or physical Android device
- Internet connection

### Installation and Setup

1. Make sure the student photo is available at:

   ```text
   assets/sameer.jpeg
   ```

2. Install the project dependencies:

   ```bash
   flutter pub get
   ```

3. Run the application:

   ```bash
   flutter run
   ```

Place or replace `sameer.jpeg` inside the project's `assets` directory before running the app if the About dialog profile photo is not already present.

---

## 6. Screenshots

The following placeholders can be replaced with screenshots of the completed application.

### 6.1 Home Screen

[<img width="500" height="1000" alt="homepage" src="https://github.com/user-attachments/assets/024010b5-6c8f-419f-b7a8-6fca073c1d85" />
]

### 6.2 Meal List Screen

[<img width="500" height="1000" alt="meallistpage" src="https://github.com/user-attachments/assets/dc240d17-40b7-41cf-9bd8-a0ffae22ccb6" />
]

### 6.3 Meal Detail Screen

[<img width="500" height="1000" alt="recipepage" src="https://github.com/user-attachments/assets/b4bb8e69-e1ee-461f-9acd-8ee0010239d2" />
]

### 6.4 Search Screen

[<img width="500" height="1000" alt="searchpage" src="https://github.com/user-attachments/assets/490c6393-0e8f-47a7-93f8-50227a1a51c2" />
]

### 6.5 Favorites Screen

[<img width="500" height="1000" alt="favoritespage" src="https://github.com/user-attachments/assets/46b7261b-8fc5-4ba8-a33e-4a8c2eb947b3" />
]

### 6.6 About Dialog

[<img width="500" height="1000" alt="aboutpage" src="https://github.com/user-attachments/assets/f50ec4a7-011e-4062-a7a4-91d279adce03" />
]

---

## 7. GitHub Repository

| Field | Details |
|---|---|
| Project Name | Explore Cooking |
| Repository | [Explore Cooking on GitHub](https://github.com/sameerpoudel1111-jpg/explore_cooking) |
| Framework | Flutter |
| Programming Language | Dart |
| Data Source | TheMealDB REST API |

---

<p align="center">
  <strong>Explore Cooking</strong>
  <br>
  Developed by Poudel saugat
  <br>
  Student ID: 2024691286
  <br>
  Mobile App Design - Final Project
</p>
