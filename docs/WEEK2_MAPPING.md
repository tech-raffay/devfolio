# Week 2 — Flutter Widgets & UI Layout

DevFolio satisfies the Week 2 profile/portfolio task through the actual application UI. The concepts are integrated into the design rather than placed in an unrelated demo screen.

| Week 2 topic | DevFolio usage |
|---|---|
| `StatelessWidget` | `ProfileScreen`, `ProfileHeader`, `AboutSection`, `SkillsSection`, and the small display widgets |
| `StatefulWidget` | `DevFolioApp` manages the theme; `ContactSection` manages the email launch state |
| `Container` | Hero decorations, skill tiles, statistics, contact details, and the footer |
| `Row` | Branding, hero facts, progress, skill rows, and contact information |
| `Column` | Main page, hero text, section content, cards, and footer content |
| `Center` | Centers the responsive page inside the screen in `ProfileScreen` |
| `Padding` | Used directly throughout the UI and inside the reusable `SectionCard` |
| `SizedBox` | Provides predictable spacing and fixed icon/avatar dimensions |
| `Expanded` | Shares available width in section headings, progress rows, and contact content |
| `Flexible` | Allows skill content to shrink safely without overflowing narrow phones |
| `Card` | `SectionCard` uses Flutter's Material `Card` for every major portfolio section |
| `CircleAvatar` | Displays the supplied profile avatar in `ProfileHeader` |
| Colors and text styling | `AppTheme` defines the Poppins typography and paper/ink/orange color system |
| Alignment | `Alignment.center`, `TextAlign`, `WrapAlignment`, and widget alignment properties are used throughout |
| `MainAxisAlignment` | Aligns avatar captions, icons, and row content |
| `CrossAxisAlignment` | Aligns text and nested section content along the cross axis |
| Widget nesting | The page nests cards, padding, rows, columns, avatars, text, icons, and responsive builders |

## Task requirements

- **Proper profile/portfolio UI:** the app uses a cohesive responsive visual system rather than a tutorial-style screen.
- **Profile image, name, profession, About, Skills, and Contact:** all are visible sections in the home screen.
- **Row, Column, Container, Card, and Padding:** each is used meaningfully in production UI code.
- **Responsive layout:** `LayoutBuilder`, `Wrap`, `Expanded`, `Flexible`, and scrolling prevent overflow on smaller screens.

The widget test in `test/widget_test.dart` verifies that `CircleAvatar`, `Card`, and `Flexible` are present and also renders the page at a narrow 320 × 700 size.
