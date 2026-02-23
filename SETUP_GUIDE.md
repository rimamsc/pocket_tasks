# Pocket Tasks - Flutter Clean Architecture Task Management App

A clean, simple task management application built with Flutter using clean architecture principles, BLoC for state management, and Hive for local storage.

## ✅ Project Setup Complete

All errors have been fixed and the project is ready for development!

### 📦 Key Dependencies Installed

- **flutter_bloc**: State management with Cubit
- **hive** & **hive_flutter**: Local storage solution
- **firebase_core** & **firebase_messaging**: Push notifications (ready to integrate)
- **toastification**: Toast notifications
- **go_router**: Navigation (ready to use)
- **uuid**: Unique ID generation
- **dio**: HTTP client for API calls
- **freezed_annotation**: Immutable data classes (optional)
- **get_it**: Dependency injection container

### 🏗️ Project Structure

```
lib/
├── main.dart                          # App entry point
├── models/                            # Data models
│   └── user.dart                      # User model with Hive adapter
├── cubits/                            # BLoC Cubits
│   └── user_cubit.dart                # User state management
├── features/                          # Feature modules
│   └── tasks/                         # Tasks feature (new)
│       ├── domain/
│       │   └── entities/
│       │       └── task.dart          # Task entity
│       └── presentation/
│           └── cubits/
│               └── tasks_cubit.dart   # Tasks state management
└── core/                              # Core functionality
    ├── config/                        # Configuration
    │   └── env.dart                   # Environment variables
    ├── di/                            # Dependency injection
    │   └── app_injection.dart         # DI setup
    ├── theme/                         # Theme
    ├── errors/                        # Error handling
    ├── enums/                         # Enumerations
    ├── services/                      # Services (notifications, permissions, etc.)
    └── common/                        # Shared widgets & utilities
```

### 🚀 Quick Start

#### 1. Initialize Hive Storage

```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final appDocumentDir = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(appDocumentDir.path);
  
  // Register adapters for models
  Hive.registerAdapter(UserAdapter());
  
  // Open boxes
  await Hive.openBox<User>('users');
  await Hive.openBox('tasks');
  
  runApp(const MyApp());
}
```

#### 2. Create a Cubit for State Management

```dart
class TasksCubit extends Cubit<TasksState> {
  TasksCubit() : super(TasksState(tasks: []));
  
  Future<void> addTask(String title, String description) async {
    // Add task logic
  }
}
```

#### 3. Use BlocProvider in UI

```dart
BlocProvider(
  create: (context) => TasksCubit(),
  child: MaterialApp(
    home: const TasksScreen(),
  ),
)
```

#### 4. Build UI with BlocBuilder

```dart
BlocBuilder<TasksCubit, TasksState>(
  builder: (context, state) {
    return ListView(
      children: state.tasks.map((task) => TaskListTile(task: task)).toList(),
    );
  },
)
```

### 📝 Creating a New Feature

1. Create folders under `lib/features/{feature_name}/`:
   - `domain/` - Business logic and entities
   - `data/` - Data sources and repositories
   - `presentation/` - UI and Cubits

2. Create entity:
```dart
class Feature {
  final String id;
  final String name;
  
  Feature({required this.id, required this.name});
}
```

3. Create Cubit:
```dart
class FeatureCubit extends Cubit<FeatureState> {
  FeatureCubit() : super(FeatureState(items: []));
}
```

4. Build UI screens and widgets

### 💾 Local Storage with Hive

Hive is already configured for local storage:

```dart
// Save data
final box = Hive.box('tasks');
await box.put('task_1', taskData);

// Read data
final task = box.get('task_1');

// Delete data
await box.delete('task_1');
```

### 🔐 Secure Storage

Use `flutter_secure_storage` for sensitive data:

```dart
const secureStorage = FlutterSecureStorage();
await secureStorage.write(key: 'token', value: tokenValue);
String? token = await secureStorage.read(key: 'token');
```

### 📞 Environment Configuration

Edit `lib/core/config/env.dart` to add your configuration:

```dart
abstract class Env {
  static const String apiBaseUrl = 'https://your-api.com';
  static const String appName = 'Pocket Tasks';
  // Add more as needed
}
```

### 🧪 Testing

Create test files in `test/` directory:

```dart
void main() {
  group('TasksCubit', () {
    late TasksCubit tasksCubit;
    
    setUp(() {
      tasksCubit = TasksCubit();
    });
    
    test('adds task successfully', () async {
      // Test implementation
    });
  });
}
```

### 📱 Run the App

```bash
flutter pub get
flutter run
```

### 🔄 Hot Reload

With Flutter, you can use hot reload during development:
- Save changes in your editor
- Press 'R' in the terminal to hot reload
- Changes appear instantly in the app!

### 📚 Next Steps

1. **Implement Task UI**: Create screens for viewing and managing tasks
2. **Add Validation**: Add form validation for user inputs
3. **Implement API Integration**: Connect to backend using Dio
4. **Add Navigation**: Set up go_router for navigation between screens
5. **Implement Firebase**: Add push notifications and analytics
6. **Add Tests**: Write unit and widget tests
7. **Implement User Authentication**: Add login/signup screens

### ✨ Best Practices

- Keep Cubits focused (single responsibility)
- Use immutable states and events
- Separate business logic from UI
- Use dependency injection for testability
- Handle errors gracefully with try-catch
- Use AppToast for user feedback
- Comment code for clarity

### 📖 Resources

- [Flutter Documentation](https://flutter.dev)
- [BLoC Library](https://bloclibrary.dev)
- [Hive Database](https://docs.hivedb.dev)
- [Go Router](https://pub.dev/packages/go_router)

### 🐛 Troubleshooting

**Error: "Target of URI doesn't exist"**
- Run `flutter pub get`
- Check file paths are correct
- Ensure all imports are valid

**Hive Errors**
- Clear app data: `flutter clean`
- Delete `.dart_tool` folder: `rm -rf .dart_tool`
- Run `flutter pub get` again

**BLoC not updating UI**
- Ensure Cubit is provided with `BlocProvider`
- Use `BlocBuilder` for UI updates
- Check that `emit()` is called after state changes

---

**Happy coding! 🎉**
