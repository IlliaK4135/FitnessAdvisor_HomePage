CS 1200.501
For: Prof. Smith
By: Illia Krachun
Project 1 - Team 1

Title: Home Page and Home Page Interactions With Other Pages

-------------------------------------------------------------------------------------------------------------------------------------------------------------------------
DESCRIPTION OF APPLICATION:
This Flutter project implements the full Home Page of a fitness app along with functional navigation to the Profile page, Exercises page, and AI Chat placeholder page.
The project includes UI design, gradient backgrounds, a weekly activity chart, exercise previews, and a working profile editor with image selection.
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------

FEATURES IMPLEMENTED:


Home Page with:
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Greeting header
List of today's exercises
Button to view all exercises
Weekly activity bar chart (using fl_chart)
Persistent gradient background
Bottom navigation bar (Chat, Home, Profile)

Exercises Page:
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Displays full list of exercises with reps
Gradient background
Accessed from Home Page

Profile Page:
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Shows user information (name, username, weight, height, etc.)
Edit Profile modal for updating username, weight, height
Ability to change profile photo using image picker
Data updates correctly return to the Home Page

Navigation & Logic:
-------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Fully working navigation between all pages
Bottom navigation preserves selected state correctly
Fixed bugs related to returning from pages and button highlighting

HOW TO LAUNCH THE APP:


Verify that all dependencies are installed:
flutter pub get

Ensure your target device is detected:
flutter devices
(For emulators: flutter emulators)

Note: Some features may not work on iOS devices (e.g., image picker, UI differences).

Run the application:
flutter run

Select the device when prompted.
Wait for the app to finish building and appear on the selected device/emulator.


FILES INCLUDED:


main.dart
home_page.dart
exercises_page.dart
profile_edit_page.dart
assets/ (default avatar image)
pubspec.yaml


NOTES / LIMITATIONS:


The AI Chat page is a placeholder.
No backend is connected; all user data is local to the session.
Profile images are stored using local file paths, which may behave differently on iOS.