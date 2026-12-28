# TAU-CSC 307 Holiday Practical Assignment

Four Flutter apps for *Mobile App Development with Flutter*.

- **Full name:** Gblolahan Bode Daniel
- **Matric number:** 24/10MSC047
- **Department:** Computer Science, 300 Level
- **GitHub:** [Bola7542](https://github.com/Bola7542)
- **Flutter version:** 3.50.4 (stable), Dart 3.14.4

1. [Student Digital ID & Profile Card](#1-student-digital-id--profile-card)
2. [Smart Unit & CGPA Calculator](#2-smart-unit--cgpa-calculator)
3. [Personal Expense & Budget Tracker](#3-personal-expense--budget-tracker)
4. [Offline Notes & Task Manager](#4-offline-notes--task-manager)

## Running an app

Install Flutter 3.50.4 or newer, then open the folder of the app you want:

```bash
cd app1_profile_card
flutter pub get
flutter run
```

`flutter test` runs that app's tests.

## 1. Student Digital ID & Profile Card

Folder: [`app1_profile_card`](app1_profile_card)

A profile page with an avatar, name, matric number, department, level, bio and contact details. The switch in the top bar changes between light and dark mode, and each contact has a copy button. The details sit in one file, [`lib/data/profile.dart`](app1_profile_card/lib/data/profile.dart).

<p>
  <img src="app1_profile_card/screenshots/light.png" width="260" alt="Profile page in light mode">
  <img src="app1_profile_card/screenshots/dark.png" width="260" alt="Profile page in dark mode">
</p>

## 2. Smart Unit & CGPA Calculator

Folder: [`app2_unit_converter`](app2_unit_converter)

- **Converter tab:** type one amount and see it in every other unit of length, temperature, weight or data size.
- **CGPA tab:** add courses with their units and grade, remove them, and watch the CGPA and class of degree update. It uses the 5-point scale, where A is 5 and F is 0.
- Empty, non-numeric and impossible values show a message instead of a wrong answer.
- The app has unit and widget tests.

<p>
  <img src="app2_unit_converter/screenshots/converter.png" width="260" alt="Converter tab showing 37 degrees Celsius in other units">
  <img src="app2_unit_converter/screenshots/cgpa.png" width="260" alt="CGPA tab with three courses">
</p>

## 3. Personal Expense & Budget Tracker

Folder: [`app3_expense_tracker`](app3_expense_tracker)

- The home screen shows income, expenses, remaining balance and the list of transactions.
- A second screen adds a transaction with a title, amount, category and date.
- The list can be filtered by type and by category.
- Swiping a transaction to the left deletes it, and **Undo** brings it back.
- Transactions are kept in memory, so the list starts empty each time the app opens.

<p>
  <img src="app3_expense_tracker/screenshots/home.png" width="260" alt="Home screen with totals and transactions">
  <img src="app3_expense_tracker/screenshots/add_transaction.png" width="260" alt="Add transaction screen">
</p>

## 4. Offline Notes & Task Manager

Folder: [`app4_notes_app`](app4_notes_app)

- Create, read, edit and delete notes, each with a title, details and a timestamp.
- Tick a note as done, or pin it to the top.
- Search titles and details as you type.
- Notes are saved on the device as JSON with `shared_preferences`, so they are still there after a restart.

<p>
  <img src="app4_notes_app/screenshots/notes.png" width="260" alt="List of notes with one pinned and one done">
  <img src="app4_notes_app/screenshots/search.png" width="260" alt="Notes filtered by a search">
</p>
