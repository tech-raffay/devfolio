# GDG Presentation / Viva Guide

## 60-second demo flow

1. **Open with the goal:** “DevFolio is my Week 1 Flutter project: a responsive personal developer profile.”
2. **Show the hero:** Point out the asset image, GDG badge, role, and responsive card.
3. **Toggle the theme:** Explain that a `bool` in the root `StatefulWidget` chooses `ThemeMode.dark` or `ThemeMode.light`.
4. **Scroll through sections:** Mention that `SingleChildScrollView` prevents vertical overflow and `Wrap` lets skills move onto new lines.
5. **Show the learning panel:** Explain that visible progress is calculated with functions, operators, an `if / else if / else`, and a `while` loop.
6. **Press Get in Touch:** It creates a `mailto:` URI. If an email app cannot open it, the address is copied and a `SnackBar` explains what happened.
7. **Close with structure:** Profile content, theme, page, and widgets are separated so each file has one clear job.

## Likely viva questions

**Why is `DevFolioApp` stateful?**  
The selected theme can change while the app is running. Calling `setState` rebuilds `MaterialApp` with the new `ThemeMode`.

**Why are most section widgets stateless?**  
They only receive data and display it. They do not own changing values, which keeps them simple and reusable.

**Where did you use a List and a Map?**  
The skills and milestones are Lists because order matters. Contact details are a Map because each label, such as Email, maps to a value.

**How do you prevent overflow?**  
The entire page scrolls vertically. `Wrap` moves skill cards to the next line, `Expanded` shares row space, text can wrap or use ellipsis, and the main content has a maximum width on large screens.

**What does null safety mean here?**  
Required constructor parameters must be supplied, fields have non-nullable types, and nullable theme text styles are safely accessed with `?.`.

**How does the email fallback work?**  
The app awaits `launchUrl`. If it returns false or throws an error, `Clipboard.setData` copies the email and a `SnackBar` informs the user.

**Why use `const`?**  
`const` objects are created once when their values cannot change. This communicates intent and can reduce rebuild work.

**How would you replace the profile content?**  
Edit the single `rafayProfile` object in `lib/data/profile_data.dart` and replace the configured image asset.

## Code concepts to be ready to explain

- Entry point: `main()` → `runApp()` → `MaterialApp`
- Widget tree: `Scaffold` → `AppBar` + scrollable body → section widgets
- State change: button callback → `setState` → rebuild
- Responsive decisions: available width from `LayoutBuilder`
- Data-to-UI flow: `rafayProfile` → constructor parameters → `Text`, `Image`, and skill/contact cards

## Week 2 questions to prepare

**What is the difference between `Expanded` and `Flexible`?**  
`Expanded` forces a child to fill its available flex space. `Flexible` allows a child to use less space and shrink when necessary. DevFolio uses `Flexible` for skill text and `Expanded` where content should occupy the remaining row width.

**Why use `Card`?**  
The reusable `SectionCard` wraps Flutter's Material `Card`, giving every major section consistent shape, border, elevation, and padding.

**Why use `CircleAvatar`?**  
It is a purpose-built profile-image widget. The supplied image is nested inside it with `ClipOval` and `Image.asset`.

**What do main-axis and cross-axis alignment mean?**  
For a `Row`, the main axis is horizontal and the cross axis is vertical. For a `Column`, the main axis is vertical and the cross axis is horizontal.
