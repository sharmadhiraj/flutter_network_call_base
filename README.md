# Flutter Network Call Base

One-file Flutter widget that handles loading, error and retry for any network call. Works on Android, iOS and web.

**[Live demo](https://sharmadhiraj.github.io/flutter_network_call_base/)**

## Use

1. Copy [`lib/widgets/future_screen.dart`](lib/widgets/future_screen.dart) into your project.
2. Wrap your screen:

```dart
FutureScreen<List<User>>(
  title: "Users",
  load: fetchUsers,
  builder: (context, users) => UserList(users),
)
```

It shows a spinner while loading, and a retry button if the call fails.

## Run

```sh
flutter run
```

Demo data comes from [dummyjson.com](https://dummyjson.com).
