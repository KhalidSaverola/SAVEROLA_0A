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