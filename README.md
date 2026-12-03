<h1 align="center">DevFolio</h1>

<p align="center">
  A responsive Flutter portfolio and product catalog built for the <strong>GDG App Development Team — Weeks 1, 2, 5 and 6</strong>.
</p>

<p align="center">
  <strong>Flutter & Dart</strong> · Dynamic Product Catalog · Reusable Widgets · Light & Dark Themes
</p>

## App preview

### Light theme

<p align="center">
  <img src="report/screenshots/devfolio-week6-grid.png" width="360" alt="DevFolio Week 6 product grid in light mode">
  <img src="report/screenshots/devfolio-week6-list.png" width="360" alt="DevFolio Week 6 product list in light mode">
</p>

<p align="center">
  <img src="report/screenshots/devfolio-week6-details.png" width="360" alt="DevFolio Week 6 product details in light mode">
</p>

### Dark theme

<p align="center">
  <img src="report/screenshots/devfolio-week6-grid-dark.png" width="360" alt="DevFolio Week 6 product grid in dark mode">
  <img src="report/screenshots/devfolio-week6-list-dark.png" width="360" alt="DevFolio Week 6 product list in dark mode">
</p>

<p align="center">
  <img src="report/screenshots/devfolio-week6-details-dark.png" width="360" alt="DevFolio Week 6 product details in dark mode">
</p>

DevFolio uses beginner-friendly Flutter and Dart concepts while presenting a portfolio-quality interface.

## What the app includes

- Editorial warm-white, near-black, and orange visual system
- Locally bundled Poppins typography for consistent offline rendering
- Light/dark theme toggle in the `AppBar`
- Responsive profile hero using Rafay's supplied 3D avatar
- About, learning progress, skills, contact, and footer sections
- Animated first load and animated theme icon
- Email launch button with a clipboard fallback when no email app is available
- Unit and widget tests
- Natural examples of every required Week 1 Dart concept
- Explicit Week 2 layout practice with `Card`, `CircleAvatar`, `Flexible`, and nested responsive widgets
- Week 5 Home, Details, Profile, and Settings screens
- `Navigator.push()`, `Navigator.pushNamed()`, `Navigator.pop()`, and route data passing
- Working `BottomNavigationBar` and stateful settings switches
- Week 6 catalog with product images, names, prices and descriptions
- Responsive `GridView.builder` and switchable `ListView.builder`
- Reusable product cards, favorite controls and a dedicated `Product` model

## Run the project

### Fastest option on Windows

Double-click `RUN_WEB.bat` in the project folder. It fetches the packages and opens DevFolio in Chrome. Keep the terminal window open while using the app; press `Ctrl+C` in that window when you want to stop it.

### Terminal option

1. Install the [Flutter SDK](https://docs.flutter.dev/get-started/install) and an Android emulator, physical device, or Chrome.
2. Open a terminal in this folder.
3. Fetch packages:

   ```bash
   flutter pub get
   ```

4. Check available targets:

   ```bash
   flutter devices
   ```

5. Run the app:

   ```bash
   flutter run
   ```

Useful quality checks:

```bash
dart format .
flutter analyze
flutter test
```

## Beginner-friendly structure

```text
lib/
├── main.dart                         # main(), runApp(), app theme state
├── data/profile_data.dart            # Editable profile, skills, and contact data
├── learning/week_one_examples.dart   # Dart variables, operators, decisions, loops
├── data/project_data.dart            # Project model and sample project list
├── data/product_data.dart            # Dynamic List<Map> catalog data
├── models/product.dart               # Reusable Product model class
├── screens/main_navigation_screen.dart # App shell and bottom navigation
├── screens/catalog_screen.dart       # Grid/list catalog and favorites
├── screens/product_details_screen.dart # Selected product information
├── screens/home_screen.dart          # Project list and direct navigation example
├── screens/project_details_screen.dart # Named route and received project data
├── screens/profile_screen.dart       # Existing scrollable portfolio
├── screens/settings_screen.dart      # Working stateful preferences
├── theme/app_theme.dart              # Dark/light colors and component themes
└── widgets/                          # Small reusable page sections
```

`main.dart` starts the app and stores the theme choice. `ProfileScreen` arranges the page. Each major page section is a small widget, while `profile_data.dart` keeps editable information separate from the design.

## Personalize DevFolio

### Change personal information

Open `lib/data/profile_data.dart` and edit the values inside `rafayProfile`. This includes the name, role, bio, email, location, skills, progress values, and availability.

The current contact email is `raffayakhtar456@gmail.com`. You can replace it at any time in `rafayProfile`.

### Change the profile photo

1. Put a square JPG, PNG, or WebP file in `assets/images/`.
2. Change `imagePath` inside `rafayProfile`, for example:

   ```dart
   imagePath: 'assets/images/my_photo.jpg',
   ```

3. Add the new path under `flutter: assets:` in `pubspec.yaml` (or keep the existing folder entry if you change it to bundle the whole folder).
4. Run `flutter pub get`, then fully restart the app.

The image is cropped with `BoxFit.cover`, so a centered square portrait works best.

## Assignment notes

- [Week 1 topic mapping](docs/WEEK1_MAPPING.md)
- [Week 2 widget and layout mapping](docs/WEEK2_MAPPING.md)
- [Week 5 navigation mapping](docs/WEEK5_MAPPING.md)
- [Week 6 lists, grids and reusable widgets mapping](docs/WEEK6_MAPPING.md)
- [Short presentation and viva guide](docs/VIVA_GUIDE.md)

## Dependency choice

The app primarily uses built-in Flutter widgets. The single runtime package, `url_launcher`, is the official Flutter plugin needed to open a `mailto:` link in the user's email application.
