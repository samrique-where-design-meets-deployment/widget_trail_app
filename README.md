# Widget Trail

Widget Trail is a Flutter learning app built around the example projects in
this repository. Browse all 80 example folders, read each example's code,
or try two guided lessons for a total of 82 sections. Search by
section, topic, or class name; filter by category; bookmark lessons; and track
completed sections.

Each lesson includes the original Dart files from its example, with expandable,
selectable code panels and a copy action. Example sources are bundled in
`assets/lesson_sources/`, including generated Dart files where present.

App-wide search, filters, bookmarks, and progress use a `ChangeNotifier`
`TrailStore`, exposed to the widget tree through `TrailStoreScope`. State is
kept in memory for the current app session and resets when the app restarts.

## Run locally

From this directory:

```sh
flutter pub get
flutter run
```

Run the app tests with:

```sh
flutter test
```

The app has no third-party package dependencies.

## Brand

- **Name:** Widget Trail
- **Logo:** A simple route mark on a single forest-green background
- **Primary color:** `#2F6B57`
