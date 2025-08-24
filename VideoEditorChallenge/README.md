
# iOS Video Editor Core: Coding Challenge

## 📝 Introduction

Welcome! This coding challenge is designed to assess your skills in building the core components of a video editor on iOS using Swift and AVFoundation. It simulates a common architectural task: taking a user's video and applying a simple, time-based text overlay based on a well-defined configuration object.

The goal is to complete the core logic within **one hour**. We value clean, well-structured, and performant code over a feature-complete UI.

## 🚀 Getting Started

1.  **Open the Project:** Open the `VideoEditorChallenge.xcodeproj` file.
2.  **Included Assets:** The `Assets` folder in the Xcode project contains a sample video file (`sample.mp4`) that you should use for testing.
3.  **Dependencies:** There are no external dependencies. You only need Xcode and the iOS SDK.

## 🎯 The Challenge: Video Overlay Export

Your task is to implement the video export functionality. The user interface is minimal by design. The main goal is to process a video based on a predefined configuration and save the result to the user's photo library.

### Core Requirements:

1.  **Data Structure:**
    * In a new Swift file, define a `struct` named `ExportConfiguration`.
    * This struct needs to model the data required for the export:
        * The source video asset.
        * An array of `TextOverlay` objects.
    * Each `TextOverlay` struct should contain:
        * `text`: The string to display.
        * `fontSize`: The font size.
        * `color`: The text color.
        * `startTime`: The time in seconds when the text should appear.
        * `duration`: The duration in seconds for which the text should be visible.
        * `position`: A `CGPoint` representing the normalized position of the text (e.g., (0.5, 0.5) is the center).

2.  **Video Compositing Logic:**
    * Create a class or struct (e.g., `VideoExporter`) that contains the main compositing logic.
    * This class should have a method like `export(with configuration: ExportConfiguration, completion: @escaping (Result<URL, Error>) -> Void)`.
    * Inside this method, use `AVFoundation` (`AVMutableComposition`, `AVMutableVideoComposition`, etc.) to:
        * Load the source video.
        * Create a video composition that adds the text overlays at the correct times and positions as defined in the configuration.
        * Use `CATextLayer` or similar to render the text overlays.
        * **Crucially**, animate the appearance and disappearance of the text based on the `startTime` and `duration` of each overlay.

3.  **Export and Progress:**
    * Use `AVAssetExportSession` to export the final composite video.
    * The exported video should be saved to a temporary directory.
    * The `completion` handler should be called with the URL of the output file on success, or an appropriate error on failure.

4.  **ViewController Integration:**
    * In `ViewController.swift`, create an instance of your `VideoExporter`.
    * Create a sample `ExportConfiguration` object using the included `sample.mp4` video. Add at least two `TextOverlay` objects with different timings and text.
    * The provided `UIButton` in the view should trigger the `export` method when tapped.
    * Upon successful export, save the video to the user's photo library and present a simple `UIAlertController` to the user confirming success.
    * If an error occurs, log it to the console and show an alert with an error message.

### What We're Looking For:

* **Correct `AVFoundation` Usage:** Proper use of composition, video composition, layer instructions, and export sessions.
* **Data Modeling:** A clean and logical structure for the configuration object.
* **Asynchronous Code:** Correct use of completion handlers and understanding of which queues to use for UI updates vs. background processing.
* **Error Handling:** Graceful handling of potential errors during the export process.
* **Code Clarity:** Well-named variables, clear methods, and comments where necessary.

## Submission

1.  Commit your changes to the repository (if applicable) or zip the project folder.
2.  Share the final project with us.

Good luck!
