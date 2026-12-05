# Lab Activity 0A: Flutter Installation and Project Setup

**Name:** Saverola, Humphrey Khalid Abbang  
**Project:** `saverola_mobprog`

## Laboratory Discussion

### 1. Challenges Encountered During Setup
During the Flutter installation and project setup process, I encountered several environment and build issues:
* Running `flutter` in PowerShell initially threw a command-not-recognized error because the SDK path was not yet registered.
* Creating the empty project initially failed when passing `--template=empty` instead of `--empty`.
* While launching the application, Flutter ran into file-locking and low-disk-space exceptions when downloading and extracting SDK artifacts (`flutter-web-sdk.zip` and `windows-x64-flutter.zip`), and the Windows desktop target later failed due to a missing `Microsoft.Build.Framework` assembly in MSBuild.

### 2. `flutter doctor` Diagnostics
Running `flutter doctor` was essential in verifying each component of the development environment. After configuring the paths and tools, `flutter doctor` confirmed that the Flutter SDK (3.50.0), Windows OS, Android toolchain (Android SDK 36.0.0), Chrome, Visual Studio Community 2022, connected devices, and network resources were properly detected with no issues found.

### 3. Troubleshooting and Resolution
* **Path & Android Toolchain:** Added the Flutter `bin` directory (`C:\Users\lenovo\Downloads\flutter\bin`) to Windows Environment Variables (`Path`) and restarted the terminal so CLI commands worked globally. Installed the required Android SDK Command-line Tools via Android Studio.
* **Project Creation:** Used `flutter create saverola_mobprog --empty` to generate a clean starter project structure.
* **Cache, Disk Space & Target Platform:** Freed up storage space on the `C:` drive, cleared locked/incomplete zip files from `flutter\bin\cache`, and switched the target device in VS Code to **Chrome (`web-javascript`)** to bypass the MSBuild assembly issue and successfully run the application on `localhost`.

### 4. Key Learnings
* Properly configuring system environment variables and restarting terminal sessions is critical for CLI tools like `flutter` and `dart` to work reliably.
* `flutter doctor` provides clear, actionable diagnostics that isolate missing dependencies before writing application code.
* Flutter's multi-platform architecture makes it possible to test and verify UI code on web targets like Chrome even when native desktop or mobile toolchains hit local configuration snags.

### 5. Best Practices for Future Development
* Install SDKs in short, clean paths without spaces and ensure sufficient free disk space before downloading build artifacts.
* Run `flutter doctor` whenever setting up a new workstation or after updating SDKs.
* Initialize Git early and commit clean milestones so project progress is safely backed up on GitHub.


## Lab Activity 0B: Discussion

### Experience Creating and Running the First Flutter Application
Creating the `saverola_mobprog` project using the Empty Application template inside `saverola_mobprogAY2627` was straightforward once the Flutter SDK and target device were ready. Opening `lib/main.dart` in VS Code and executing `flutter run` compiled the project and launched the app on the target device, allowing me to see how Flutter builds and renders the UI from Dart code.

### Challenges with Dependencies, SDK Configuration, or Device Selection
- **Environment & SDK Readiness:** Running `flutter doctor` first helps confirm that the Flutter SDK, Dart SDK, VS Code extensions, and Android SDK/emulator are properly recognized without missing licenses or broken paths.
- **Device Selection:** Ensuring an emulator is booted or a physical device has USB debugging enabled before running `flutter run` avoids device-not-found or connection timeouts.

### Errors Encountered and Troubleshooting Steps Performed
- **If an error occurred:** Documented the exact terminal/console message, checked `flutter doctor -v` and `flutter pub get`, verified emulator/device status via `flutter devices`, and re-ran `flutter run`.
- **Verification when running cleanly:** Confirmed that `flutter doctor` reported no blocking issues on the target platform, `flutter run` completed without build or runtime exceptions, the initial app screen rendered properly on the device/emulator, and hot reload/hot restart responded to changes in `lib/main.dart`.

### Key Takeaways on Executing Flutter Applications
Executing a Flutter app involves tooling checks (`flutter doctor`), dependency resolution, compilation for the chosen target device, and fast iteration via hot reload/hot restart while editing `lib/main.dart`.

### Best Practices for Future Mobile Development
- Run `flutter doctor` and check connected devices (`flutter devices`) before starting a coding session.
- Keep folder and project naming consistent across activities and repositories.
- Test builds early and often on a real emulator or physical device rather than relying only on code inspection.
- Commit clean, descriptive updates to GitHub after completing each lab milestone.

---

## Lab Activity 1A: File Structuring | Design Pattern

### Project File Structure & Design Pattern Applied
For this activity, I refactored `saverola_mobprog` from a single-file entry point into a layered, separation-of-concerns structure inside `lib/`:
- **`lib/models/lab_task.dart` (Model Layer):** Defines the `LabTask` data class (`id`, `title`, `patternLayer`, `isCompleted`) and immutable `copyWith` updates.
- **`lib/services/lab_task_service.dart` (Service Layer):** Encapsulates initial task data and state-toggling logic outside the UI widgets.
- **`lib/widgets/lab_task_tile.dart` (Widget Layer):** Provides a reusable `CheckboxListTile` card component for rendering individual tasks.
- **`lib/screens/home_screen.dart` (Screen/View Layer):** Manages screen state and connects `LabTaskService` with `LabTaskTile` widgets.
- **`lib/main.dart` (Entry Point):** Initializes `MaterialApp` cleanly and sets `HomeScreen` as the root screen.

### Challenges, Errors Encountered, and Troubleshooting
- **Duplicate Class Declaration:** When setting up `lib/models/lab_task.dart`, an accidental duplicate `LabTask` class definition caused a compilation error (`'LabTask' is already declared in this scope`) and a type mismatch in `lab_task_service.dart`. Removing the duplicate class resolved the scope conflict.
- **Unmatched Curly Brace:** During cleanup of `lab_task.dart`, a missing closing brace (`Can't find '}' to match '{'`) prevented compilation. Reviewing and restoring the closing class brace fixed the syntax error, and `flutter run -d chrome` compiled and launched cleanly on `localhost`.

### Key Learnings
- Separating models, services, reusable widgets, and screens keeps `main.dart` lightweight and makes each file easier to read, test, and debug.
- Fixing model-layer syntax or type errors first automatically resolves cascading type errors in dependent service and screen files.

### Best Practices for Future Mobile Development
- Organize features into clear folders (`models/`, `services/`, `widgets/`, `screens/`) before scaling up UI complexity.
- Keep business and data-manipulation logic inside service classes rather than embedding it directly inside widget `build()` methods.
- Verify changes with `flutter run` and commit each completed lab milestone with descriptive messages on GitHub.

## Lab Activity 2: List Widgets Discussion

### Managing Posts and Notifications Efficiently
Instead of hardcoding each post and notification widget one by one, I organized the data into lists and rendered them dynamically using `ListView.builder` (for the 10 posts in `newsfeed_screen.dart`) and `ListView.separated` (for the 20 notifications in `notification_screen.dart`). Using list builders keeps the code clean, makes it easy to scale or update items, and ensures smooth scrolling without performance issues.

### Accomplishing the Enhancements
- **10 Posts and 20 Notifications:** Generated structured data lists for both screens so users can scroll through multiple entries cleanly.
- **Dynamic Posts:** Built a `PostItem` model containing a date, numeric engagement values (likes and comments), and a `hasPlaceholder` boolean to conditionally display or hide an image placeholder per post.
- **Dynamic AppBar Title & Extra Navigation Items:** Linked the `AppBar` title to the active tab index in `home_screen.dart` and expanded the `BottomNavigationBar` to 4 items (`Feed`, `Alerts`, `Tasks`, `Profile`) using `BottomNavigationBarType.fixed`.
- **Custom Branding & Color Palette:** Updated `constants.dart` with a custom app name (`PulseNet`) and a custom color palette applied across the app bar and navigation bar.

### Challenges and Solutions
- **Naming Conflicts & Generic Syntax:** Avoided a naming conflict with Flutter's built-in `Notification` class by naming the custom widget `NotificationItem`, and fixed a generic type syntax error (`List>`) in `notification_screen.dart`.
- **Testing Environment:** Encountered a Visual Studio MSBuild error when trying to run on Windows desktop, so I tested and verified the application smoothly using Chrome (`flutter run -d chrome`).