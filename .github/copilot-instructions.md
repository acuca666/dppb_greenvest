# Copilot / AI Agent Instructions for Adopsi Pohon

Purpose: Help an AI coding agent become productive quickly in this Flutter app by describing architecture, conventions, workflows, and concrete examples to edit safely.

- **Project root**: `lib/`, `assets/`, `pubspec.yaml`, `README.md`.
- **Language & toolchain**: Flutter + Dart (SDK >=3.0). Use `flutter` CLI for runs, builds and tests.

Architecture & big picture
- Single-app Flutter project (no platform-specific subpackages). UI split into `lib/screens/` (pages) and `lib/widgets/` (reusable components/dialogs).
- Business logic & data: `lib/services/layanan_pohon.dart` contains the main data provider (`TreeService`) which currently returns sample data and emission factors. Treat this as the canonical service layer — if you add API calls, extend or replace methods here (`getAllTrees`, `getTreeById`). Note: `baseUrl` is a placeholder (`https://api.perhutani.go.id`).
- Models: `lib/models/` contains POJOs (`model_pohon.dart`, `model_emisi.dart`) with `fromJson`/`toJson` that expect snake_case JSON keys (e.g. `scientific_name`, `co2_absorption`). When integrating APIs, ensure JSON keys match these expectations or update models accordingly.
- Navigation: `lib/main.dart` defines named routes (`'/calculator'`, `'/tree_list'`, `'/map'`, `'/profile'`) and a `MainScreen` that switches main tabs. Use existing routes when adding navigation to avoid duplicating route wiring.

Key patterns & conventions
- File naming: Indonesian names are used for screens and services (e.g. `halaman_kalkulator_emisi.dart`, `layanan_pohon.dart`). Follow the same naming style for new files.
- Services return domain objects, not raw maps. `TreeService.getAllTrees()` returns `List<TreeModel>`; UI code assumes that.
- UI uses animation mixins frequently (`TickerProviderStateMixin`) and `AnimationController` for dialogs and screen elements — preserve these patterns when changing animations.
- Dialogs are implemented as stateful widgets under `lib/widgets/` (e.g. `dialog_hasil_emisi.dart`, `dialog_detail_pohon.dart`). Show them with `showDialog(...)` and pass domain models (e.g. `TreeModel`).
- Images: network images commonly use `CachedNetworkImage`. Prefer that for remote images and include placeholders/error widgets.

External deps & integration points
- See `pubspec.yaml`. Notable packages used: `flutter_map`, `latlong2`, `http`, `shared_preferences`, `lottie`, `cached_network_image`, `url_launcher`, `google_fonts`.
- Map UI: `lib/screens/halaman_peta.dart` uses `flutter_map` + `latlong2` — when adding geolocation or markers, follow the same coordinate types (`double latitude`, `double longitude` in `TreeModel`).
- Network: `package:http` is available. If you implement real API calls, centralize them in `layanan_pohon.dart` and keep the UI calling the service methods (they may be async). Add error handling and timeouts around `http` calls.

Testing & developer workflows
- Run app locally: `flutter run` (or choose device in IDE). Hot reload/hot restart work as usual.
- Run tests: `flutter test` (there is a placeholder `test/widget_test.dart`).
- Build release APK: `flutter build apk --release`.
- Linting: `flutter_lints` present; follow recommended fixes. Use VS Code/Android Studio built-in formatting or `dart format`.

Safe edit examples (concrete snippets)
- To add a field to `TreeModel`, update `model_pohon.dart` and keep `fromJson`/`toJson` in sync. Example: add `String region;` -> ensure `fromJson` reads `json['region']` and `toJson` writes `'region': region`.
- To fetch real tree data replace `getAllTrees()` implementation in `layanan_pohon.dart`:
  - Keep return type `Future<List<TreeModel>>`.
  - Use `http.get(Uri.parse(TreeService.baseUrl + '/trees'))`, parse JSON, map to `TreeModel.fromJson`.
  - Keep a fallback to `getSampleTrees()` if API fails (the app expects non-empty lists).

Project-specific gotchas
- Strings and UI are in Indonesian; do not convert text unless you update all related UI copy.
- `TreeModel` numeric fields are `double` and many UI calculations (emission totals) assume those types — convert carefully.
- Some endpoints/URLs are placeholders. Search for `baseUrl` in `lib/services/layanan_pohon.dart` before relying on network.
- Routes like `'/tree_list'` are used by dialogs to navigate. If you rename a route, update all references (dialogs and `main.dart`).

If you need more context
- I inspected `pubspec.yaml`, `lib/main.dart`, `lib/services/layanan_pohon.dart`, `lib/models/model_pohon.dart`, `lib/screens/halaman_kalkulator_emisi.dart`, and `lib/widgets/dialog_hasil_emisi.dart` to produce these notes. Ask me to include additional files (e.g., `halaman_peta.dart`) when you want targeted guidance.

Please review and tell me which sections you'd like expanded (API integration examples, testing recipes, or migration steps). 
