# GDG Presentation / Viva Guide

## 60-second demo flow

1. **Open with the goal:** “For Week 6, I extended DevFolio with a dynamic product catalog built from reusable widgets.”
2. **Show the catalog:** Explain that `GridView.builder` creates cards from a `List<Product>`.
3. **Switch to list view:** The same product data is rendered through `ListView.builder` and a second reusable card.
4. **Favorite a product:** Explain that a `Set<String>` stores favorite IDs and `setState()` updates the screen.
5. **Open a product:** `Navigator.pushNamed()` passes the selected Product object to Product Details.
6. **Show the model:** `Product.fromMap()` converts each item in `List<Map<String, Object>>` into a typed object.
7. **Open Profile and Settings:** Show that previous-week functionality remains integrated.
8. **Close with structure:** Data, models, screens and reusable widgets each have one clear responsibility.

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

**What is a route?**  
A route is a screen managed by Flutter's `Navigator`. Each new route is placed on top of a stack.

**What is the difference between `push` and `pushNamed`?**  
`Navigator.push()` receives a route object directly. `Navigator.pushNamed()` uses a registered route name such as `/project-details`, which keeps navigation paths centralized.

**How is project data passed to Details?**  
Home supplies the selected `DeveloperProject` through the `arguments` parameter. Details reads it from `ModalRoute.of(context)?.settings.arguments` and checks its type before using it.

**Why use an `IndexedStack` for the bottom tabs?**  
It shows only the selected page but keeps the other tab widgets alive, so their local state and scroll positions are not recreated every time.

**Where is `setState()` used in Week 5?**  
It updates the selected bottom-tab index, the global light/dark theme choice, and the local switches on the Settings screen.

**Why use `GridView.builder` instead of writing every card manually?**  
It builds only the widgets requested by the data list and avoids repeated card code. Adding a product to the list automatically adds another card.

**What is a model class?**  
`Product` groups related fields such as name, price, image and description into one clear Dart object.

**Where did you use `List<Map>` and `List.map`?**  
`productRecords` is a `List<Map<String, Object>>`. Its `.map(Product.fromMap)` call converts every Map into a Product object.

**How are the cards reusable?**  
`ProductCard` receives a Product, favorite state and callback functions through constructor parameters. The widget design stays the same while its content changes.

**How does the responsive grid work?**  
A `LayoutBuilder` checks the available width and chooses one, two or three columns before creating the `SliverGridDelegate`.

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
