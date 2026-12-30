# WeatherLog — Folder Structure & Tech Stack

## 1. Recommended Tech Stack

Aligned with the repository's **Flutter 3.50.3 / Dart 3.14.3** environment for cross-platform mobile, tablet, and web support.

| Concern | Recommended Choice | Why It Fits |
| :--- | :--- | :--- |
| **Framework** | Flutter 3.50+ (Dart 3.14+) | Single codebase for Android, iOS, and Web with built-in responsive layout widgets. |
| **State Management** | `flutter_riverpod` | Predictable, testable state for active alerts, search queries, and checklist progress. |
| **Navigation** | `go_router` | Deep-linking from push/in-app alert banners directly to Alert Details, Log Form, Guidance, or Checklists. |
| **Offline Storage** | `hive_ce` (or `drift` / SQLite) | Fast local key-value / relational persistence for logged alerts, cached safety guides, and offline checklists without requiring network access. |
| **Client-Side Search** | In-memory normalized index (`dart:core` / `fuzzywuzzy` or SQLite FTS5 via `drift`) | Sub-50ms filtering across hazard categories, plain-language guidance steps, and past alert logs—works fully offline. |
| **Responsive UI** | Material 3 + `LayoutBuilder` / `NavigationRail` / `NavigationBar` | Adapts cleanly from bottom navigation on phones to a side rail / split-pane view on tablets and desktops. |
| **Testing** | `flutter_test` + `mocktail` | Unit tests for search indexing & checklist logic, plus widget tests for responsive breakpoints. |

## 2. Proposed Folder Structure

```text
Source-Code/
├── lib/
│   ├── main.dart                     # App bootstrap, ProviderScope, local DB init
│   ├── app.dart                      # MaterialApp.router, theme, responsive shell
│   ├── core/
│   │   ├── router/
│   │   │   └── app_router.dart       # go_router routes (home, log, guidance, checklist, history)
│   │   ├── theme/
│   │   │   └── app_theme.dart        # Material 3 colors, severity tokens (info/watch/warning)
│   │   ├── storage/
│   │   │   └── local_db.dart         # Offline DB initialization & sync queue
│   │   └── widgets/
│   │       └── responsive_shell.dart # NavigationBar (mobile) vs. NavigationRail (tablet/desktop)
│   ├── features/
│   │   ├── alerts/                   # Home / Active Alerts & Alert Details
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   ├── alert_log/                # Log Alert form, location/time tag, history archive
│   │   │   ├── data/
│   │   │   ├── domain/
│   │   │   └── presentation/
│   │   ├── guidance/                 # Fast client-side search & hazard categories
│   │   │   ├── data/                 # Bundled offline JSON guides
│   │   │   ├── domain/               # Search index & fuzzy matcher
│   │   │   └── presentation/         # Search bar, filter chips, step cards
│   │   └── checklists/               # Offline-friendly hazard checklists & progress
│   │       ├── data/                 # Local checklist state & templates
│   │       ├── domain/               # Completion calculation & snapshot logic
│   │       └── presentation/         # Interactive list & ready-state badge
│   └── shared/
│       ├── models/                   # Shared Alert, HazardType, Severity enums
│       └── utils/                    # Date formatting, plain-language helpers
├── assets/
│   └── guidance/                     # Pre-bundled JSON safety guides for offline search
├── test/
│   ├── features/
│   │   ├── guidance_search_test.dart
│   │   └── checklist_storage_test.dart
│   └── widgets/
│       └── responsive_shell_test.dart
└── pubspec.yaml
```

## 3. How This Supports Core Requirements

1. **Fast Client-Side Search:** Safety guides are pre-bundled in `assets/guidance/` and loaded into an in-memory search index (or SQLite FTS5) on startup, enabling instant filtering with zero network latency.
2. **Offline-Friendly Checklists:** Checklist templates and user check-offs persist immediately to local storage (`hive_ce` / `drift`), so users can complete readiness steps and save snapshots even without connectivity.
3. **Responsive Design:** `responsive_shell.dart` switches between `NavigationBar` (< 600px), `NavigationRail` (600–1024px), and split-pane master/detail layouts (> 1024px) using Material 3 breakpoints.
