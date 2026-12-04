# Study Planner

A small Flutter app we made to keep track of study tasks. You type in what you need to do, how many minutes it will take, how important it is, and what kind of task it is. The app adds up the time you still have left so you can see how much work is waiting.

Made by Amjad Rihawi and Hawraa Mzannar.

## What it does

- Add a task with a name and the number of minutes it needs
- Pick a priority (High, Medium or Low) from a dropdown
- Pick a type with radio buttons: Study, Homework or Exam
- See the total pending time and how many tasks you added, updated live on the first screen
- Open the task list to tick tasks off when they're done (the name gets crossed out) or delete them
- Priority is color coded: red for High, orange for Medium, green for Low

If you leave the name empty or put 0 minutes (or something that isn't a number), a message pops up and the task isn't added.

## How to run it

You need the Flutter SDK installed and either an emulator or a phone connected.

```
git clone https://github.com/ElRihawi/flutterproject.git
cd flutterproject
flutter pub get
flutter run
```

## Files

All the code is inside `lib/`:

- `main.dart` starts the app and sets the teal theme
- `add_task_page.dart` is the first screen, where you enter tasks
- `task_list_page.dart` is the second screen, with the list of tasks
- `task.dart` has the `Task` class and the function that picks the priority color

## Things to know

Tasks are only kept in memory, so they disappear when you close the app. We didn't add any storage (like shared_preferences or a database)

## Repositories

- Amjad: https://github.com/ElRihawi/flutterproject
- Hawraa: https://github.com/hawraamzannar-art/flutter_application_4