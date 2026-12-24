# Mom's List

Bespoke Flutter grocery list app for one user (Tyler's mom) on an iPhone Pro
with very large system text. Accessibility at large text sizes is a
requirement, not a nice-to-have.

The codebase follows Very Good Ventures conventions (Very Good Core template,
`very_good_analysis`, `very_good_workflows`). When in doubt, do what a
`very_good create` project would do.

## Commands

- `flutter pub get`
- `dart format .`
- `flutter analyze`
- `dart run build_runner build` after changing a `@riverpod` provider
  (generated `*.g.dart` files are committed)
- `very_good test --coverage --exclude-coverage "**/*.g.dart"
  --test-randomize-ordering-seed random` (CI requires 100% coverage)
- Run: `flutter run` (single production build, no flavors)

## Conventions

- Architecture mirrors Sousvite (TytaniumDev/Sousvite, docs/ENGINEERING.md
  §4 to §6), scaled down to one app with no packages:
  - Features are folders: `lib/features/<name>/` with `presentation/`,
    `application/` (providers and notifiers), and `domain/` (entities,
    repository interfaces, pure logic) and `data/` (implementations) when
    needed.
  - A feature's public surface is one file, `lib/features/<name>/<name>.dart`.
    Other features import only that file.
  - External services sit behind interfaces in `lib/app/services/`, with a
    stub implementation for builds without config (`SignedOutAuthService`).
  - Tests mirror `lib/`.
- Import `package:material_ui/material_ui.dart` rather than
  `package:flutter/material.dart`, like the template.
- All user-facing strings go in `lib/l10n/arb/app_en.arb` and are read with
  `context.l10n`.
- Keep modules small and single-purpose; prefer extracting a reusable widget
  over growing a file.
- Styling follows the Mom's List design system, the modern look of
  2026-12-23 (https://claude.ai/artifact/LAZBw61TibWwNXD6CKWv1G). Change it
  there first, then in `lib/design_system/`, which holds its tokens
  (`AppColors`, `AppSpacing`, `AppRadii`, `AppStrokes`, `AppMotion`, the
  Lato text theme), themes (`AppTheme.light()` and `AppTheme.dark()`,
  following the phone, plus `AppPalette` for colors Material has no slot
  for) and one widget per component (`PageScaffold`, `BottomTabs`,
  `AddButton`, `EntryRow`, `SectionHeading`, `ItemRow`, `StoreRow`,
  `NoteRow`, `SuggestionRow`, `SettingRow`, `NoteEditor`, `NameField`,
  `SwipeToDelete`,
  `ConfirmDialog`, `MenuDialog` (with `MenuOption`), `FormDialog` (with
  `FormSection`, `ChoiceGrid`, `QuantityStepper` and `NotesField`),
  `EmptyState`, `FadeSwitcher`, `GlidingColumn`, `AppPageRoute`, with
  `ListRow`, `IconTile`, `CheckCircle`, `MarkerStripe` and `LabeledField`
  underneath).
  Category stripes are `MarkerColor`s, read with `AppPalette.marker`.
  Import only `package:moms_list/design_system/design_system.dart`.
  - Features build screens from these widgets and read colors through the
    theme, never raw colors or numbers. `ColorScheme.primary` is the
    accent blue for marks on the page; filled buttons, the header and the
    bottom bar use the navy `AppPalette.brand`.
  - Text boxes never have a hint: it looks like text that's already typed.
    Each takes a `label` and shows it above the box through `LabeledField`.
  - Design system widgets take plain values and labels (never entities,
    providers or `context.l10n`), and are tested in both themes with
    `brightnessesUnderTest`.
  - Text sizes are normal at the iPhone's default text size (scale 1.0),
    where they match Mom's old app, Out of Milk: list text 16, category
    headings 14. Mom's phone was measured at 402pt wide and about 1.35x.
    Check layouts there too, but never shrink sizes to offset it.
- Every big UI change (a page's state, a dropdown, one list replacing
  another, rows moving) gets a brief, smooth transition instead of a jump:
  `FadeSwitcher` between keyed states, `GlidingColumn` for keyed rows that
  move, `AppMotion` durations and curves for anything else.
  Animate only opacity, transforms and clips, never layout on each frame.
  Read durations through `AppMotion.durationOf`, and only slide when
  `AppMotion.allowsMovementOf` (Reduce Motion means fades only).
- Any tap outside a text box closes the keyboard: `KeyboardDismisser` wraps
  the whole app, so don't set `onTapOutside` on a field or refocus one after
  a tap.
- Never clamp or override `TextScaler`. Layouts must reflow (wrap, scroll,
  stack vertically) instead of truncating at large text sizes.
- Every page gets a widget test that loops over `textScalesUnderTest`, pumps
  with `pumpApp(..., textScale: scale)` and calls
  `expectAccessibilityGuidelines()` (all from `test/helpers/helpers.dart`).
- Every page is a `PageScaffold` whose `actions` include
  `FeedbackButton()` (from `lib/features/feedback/`), so Mom can always
  send feedback. It opens
  Sentry's feedback form with a screenshot of the page attached.
- The app opens on `HomePage`, with a Groceries tab and a Notes tab. Its
  `BottomTabs` and the `AddButton` in their middle, which adds to the open
  tab, show only there: lists and notes open on top and cover them.
  `HomePage`'s header holds only `SettingsButton()` and `FeedbackButton()`;
  everything else, such as Sign out, goes on the Settings page
  (`lib/features/settings/`). A list's page (`StorePage`) has only
  `FeedbackButton()` and the ⋮ `SortButton()`, last; a text note's
  (`TextNotePage`) has only `FeedbackButton()`. Open pages on top with
  `AppPageRoute`.
- Lists and notes are deleted by swiping their row on `HomePage`
  (`SwipeToDelete`, always confirmed) and renamed by tapping the title on
  their page (`PageScaffold.onTitleTap`).
- Every list is a `Store` with a `ListKind`: `groceries` (the default, and
  what lists saved without a kind are), `checklist` or `text`. Checklists
  reuse the grocery items and `StorePage`, without categories. The Notes
  tab and the text note page are in `lib/features/notes/`.
- No IDE folders (`.idea/`, `.vscode/`) and no build flavors: there is one
  production build from `lib/main.dart`.
- State management is Riverpod 3 with code generation only (`@riverpod`,
  `@Riverpod(keepAlive: true)` for app-wide state such as auth). `ref.watch`
  in `build`, `ref.read` in callbacks. Riverpod is the only DI. Tests
  override providers through `pumpApp(..., overrides: [...])`.
- Sign-in is Google only, through Firebase Auth (project `moms-list-app`).
  Stores and items sync through Firestore (`lib/features/grocery/`), with
  the offline cache on. Without Firebase or while signed out, the app uses
  `InMemoryGroceryRepository`. `firestore.rules` is owner-only; change it
  together with `test/firestore_rules_test.dart`.
- CI always uses the latest stable Flutter, so don't pin a version in the
  workflows. Dependabot's minor and patch package updates merge themselves
  (`dependabot_auto_merge.yaml`).
- PR titles follow Conventional Commits (`feat:`, `fix:`, `chore:` ...);
  CI checks this.
