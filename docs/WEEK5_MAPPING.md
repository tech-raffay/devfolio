# Week 5 — Navigation and Multiple Screens

DevFolio extends the original portfolio into a complete multi-screen app while keeping the code beginner-friendly.

## Requirement mapping

| Week 5 topic | Where it is demonstrated |
|---|---|
| Multiple screens | `home_screen.dart`, `project_details_screen.dart`, `profile_screen.dart`, and `settings_screen.dart` |
| `Navigator.push()` | The **How navigation works** button in `home_screen.dart` opens `NavigationGuideScreen` with `MaterialPageRoute` |
| `Navigator.pushNamed()` | Tapping a project in `home_screen.dart` opens `/project-details` |
| `Navigator.pop()` | The back buttons in the Details and Navigation Guide screens |
| Routes | `MaterialApp.routes` in `main.dart` |
| Named routes | `ProjectDetailsScreen.routeName` is registered as `/project-details` |
| Passing data | A selected `DeveloperProject` is sent through the named route's `arguments` |
| Receiving data | `ModalRoute.of(context)?.settings.arguments` in `project_details_screen.dart` |
| `BottomNavigationBar` | `BottomNavigationBar` in `main_navigation_screen.dart` switches Home, Profile, and Settings |
| Stateful UI | The selected tab, theme choice, and Settings switches use `StatefulWidget` and `setState()` |
| Navigation flow | Home → Project Details → Home, plus persistent Home/Profile/Settings tabs |

## Beginner explanation

The app begins on `MainNavigationScreen`. Its integer `_currentIndex` remembers which bottom tab is selected. An `IndexedStack` displays the matching screen while keeping the other tabs alive.

When a project card is tapped, `Navigator.pushNamed()` places the Details screen on top of Home and passes the selected project as an argument. The Details screen reads that argument and displays the correct name, description, technologies, color, and progress. `Navigator.pop()` removes Details from the route stack and returns to Home.

The separate navigation guide intentionally uses `Navigator.push()` with `MaterialPageRoute`, so both direct and named navigation approaches are visible in the project.

## Navigation flow

```text
MainNavigationScreen
├── Home
│   ├── Project card → /project-details → Back
│   └── Navigation guide → Back
├── Profile
└── Settings
```
