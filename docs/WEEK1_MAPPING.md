# Week 1 Topic Mapping

This document points to the code that demonstrates each assignment requirement.

## Dart concepts

| Topic | Where to find it | How it is used |
|---|---|---|
| `String` | `ProfileData.name`, `role`, `bio`, `email`; `WeekOneExamples.skillSummary` | Stores and formats profile text. |
| `int` | `completedTopics`; counters in `countCompletedMilestones` | Stores whole-number progress and loop positions. |
| `double` | `weeklyGoalHours`; `completionRatio` | Stores hours and calculates progress from 0.0 to 1.0. |
| `bool` | `isAvailable`, `_isDarkMode`, `_isOpeningEmail` | Represents two-state choices and UI state. |
| Operators | `main.dart` and `week_one_examples.dart` | `!` toggles the theme; `+`, `++`, `/`, `<`, `>=`, `==`, and `&&` perform calculations and checks. |
| `if / else if / else` | `WeekOneExamples.learningLevel`; `_iconFor` | Selects a learning label and contact icon. |
| `for` loop | `WeekOneExamples.skillSummary`; `SkillsSection` | Builds a readable summary and one visual card per skill. |
| `while` loop | `WeekOneExamples.countCompletedMilestones` | Walks through the milestone list and counts completed items. |
| Functions | `_toggleTheme`, `_openEmail`, and all `WeekOneExamples` methods | Separates work into named, reusable actions. |
| `List` | `ProfileData.skills` and `milestones` | Holds ordered collections of skills and progress flags. |
| `Map` | `ProfileData.contactDetails`; mail query parameters | Stores label/value pairs for contact details and email fields. |

The progress panel uses the learning helpers, so these examples contribute to the visible app rather than existing only as unused classroom snippets. Unit tests for them are in `test/week_one_examples_test.dart`.

## Required Flutter concepts

| Flutter item | Where it appears |
|---|---|
| `main()` and `runApp()` | `lib/main.dart` |
| `MaterialApp` | `DevFolioApp.build` in `lib/main.dart` |
| `Scaffold` and `AppBar` | `ProfileScreen` |
| `Text` and `Icon` | Used throughout every section |
| `Image` | `Image.asset` in `ProfileHeader` |
| `ElevatedButton` | `ElevatedButton.icon` in `ContactSection` |
| `Column`, `Row`, `Container`, `Padding`, `SizedBox` | Used throughout the screen and reusable widgets |
| `SingleChildScrollView` | `ProfileScreen`, preventing vertical overflow on small devices |
| `StatelessWidget` | Most display sections, such as `ProfileHeader` and `SkillsSection` |
| `StatefulWidget` | `DevFolioApp` for theme state and `ContactSection` for email launch state |

## Extra UI concepts

- `LayoutBuilder`, `Wrap`, `Expanded`, and `ConstrainedBox` make the design responsive.
- `TweenAnimationBuilder` animates the page entrance.
- `AnimatedSwitcher` animates theme and email button icons.
- `ThemeData` and `ColorScheme` provide consistent styling.
- `Semantics` through `Image.asset.semanticLabel` improves accessibility.
