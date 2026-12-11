# What the Kitchen

Final project for **Mobile App Design (2026-2)**.

- **Name:** Karki Dipesh
- **Student ID:** 2024891081
- **App name:** What the Kitchen (the Recipe Explorer project)
- **Flutter version:** Flutter 3.50.3 • channel stable • https://github.com/flutter/flutter.git

What the Kitchen is a Flutter app for browsing recipes by category, searching for meals,
reading the full recipe, and saving favorites on the device. Recipe data comes from
[TheMealDB](https://www.themealdb.com).

## Features

1. **Home:** all meal categories in a grid, with image and name
2. **Meal list:** the meals in the selected category, with thumbnail and name
3. **Meal detail:** image, name, category, area, ingredients with measures, and instructions
4. **Search:** search meals by name, with a message when nothing is found
5. **Favorites:** heart button on the detail screen; favorites are saved with `shared_preferences` and stay after restarting the app
6. **Bottom navigation:** Home, Search, Favorites
7. **Loading and error states:** loading indicator, readable error message, and a Retry button
8. **About screen:** name, student ID and photo (info button on the Home screen)

## Optional extensions implemented

- None

## How to run

```
git clone https://github.com/itsmedipesh008-bot/mobile-app-final-2024891081.git
cd mobile-app-final-2024891081
flutter pub get
flutter run
```

Run it on an Android emulator or iOS simulator that has internet access.

## Project structure

```
lib/
  main.dart                  app theme + bottom navigation bar
  app_info.dart              app name, color, my name/ID/photo
  models/
    category.dart            Category model with fromJson
    meal.dart                Meal model with fromJson / toJson
  services/
    meal_api.dart            all TheMealDB API calls (http)
    favorites_storage.dart   saves favorites (shared_preferences)
  screens/
    home_screen.dart
    meal_list_screen.dart
    meal_detail_screen.dart
    search_screen.dart
    favorites_screen.dart
    about_screen.dart
  widgets/
    meal_card.dart           one meal row (thumbnail + name)
    error_view.dart          error message + Retry button
```

## Screenshots

| Home | Meal detail | Favorites | About |
|---|---|---|---|
| ![Home](screenshots/home.jpg) | ![Meal detail](screenshots/detail.jpg) | ![Favorites](screenshots/favorites.jpg) | ![About](screenshots/about.jpg) |
