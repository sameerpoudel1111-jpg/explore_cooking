# Explore Cooking

## Student Information

- **Name:** Poudel saugat
- **Student ID:** 2024691286

## Flutter Version

`Flutter 3.29.3 • channel [user-branch] • unknown source`

## How to Run

```bash
flutter pub get
flutter run
Uses http to fetch recipes and categories from TheMealDB API.

Uses shared_preferences to save favorite meals locally so they stay saved after restarting the app.

Android INTERNET permission is enabled in android/app/src/main/AndroidManifest.xml.

Student profile photo is stored at assets/sameer.jpeg and displayed in the app's About dialog.

Folder Structure
lib/models/ — Category and Meal data models (fromJson parsing including ingredients and measures).

lib/services/ — MealApi (TheMealDB API calls) and FavoritesStorage (shared_preferences persistence).

lib/widgets/ — Reusable MealCard widget.

lib/screens/ — HomeScreen, MealListScreen, MealDetailScreen, SearchScreen, and FavoritesScreen.

lib/main.dart — App theme, 3-tab bottom navigation (Home, Search, Favorites), and About dialog with student details.

App Screenshots
Home Screen
<img width="1080" height="2408" alt="homepage" src="https://github.com/user-attachments/assets/673d2f59-9325-4720-9b9d-776ec5ce7d0b" />


Meal List Screen
<img width="1080" height="2408" alt="meallistpage" src="https://github.com/user-attachments/assets/367e958d-73c6-452d-ae94-c8e2ca2da502" />


Meal Detail Screen
<img width="1080" height="2408" alt="recipepage" src="https://github.com/user-attachments/assets/98ff5686-2810-4a9c-86c4-0f346a67178e" />


Search Screen
<img width="1080" height="2408" alt="searchpage" src="https://github.com/user-attachments/assets/aa438b2a-daac-42f3-8deb-3217c3b6d772" />


Favorites Screen
<img width="1080" height="2408" alt="favoritespage" src="https://github.com/user-attachments/assets/01f92095-544b-4167-abf3-699e210a7444" />


About / Student Info Dialog
<img width="1080" height="2408" alt="aboutpage" src="https://github.com/user-attachments/assets/573c7f0a-29b2-4a5a-ad49-a9a7cdcc8bd2" />
