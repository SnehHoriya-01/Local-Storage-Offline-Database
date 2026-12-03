# Local Storage & Offline Database

This repository contains separate Flutter application projects for every learning session in the **Local Storage & Offline Database** module. Each session directory is self-contained and ready to run or inspect individually.

---

## 📁 Repository Structure

### 1. [Session 1 - Understanding Local Storage](./Session%201%20-%20Understanding%20Local%20Storage/study_planner)
- **App**: `study_planner`
- **Features**:
  - 'Internet available' Switch and 'Fetch my tasks' button with a 2-second simulated delay (`Future.delayed`).
  - Offline task caching (`_cachedTasks`) with an orange banner: `'Offline: showing last copy'`.
  - App Settings with `ListenableBuilder` / `ChangeNotifier` (`AppSettings`) for Dark Mode toggle.
  - Login / Logout button; hides task fetch functionality when logged out.

---

### 2. [Session 2 - SharedPreferences](./Session%202%20-%20SharedPreferences/study_planner)
- **App**: `study_planner`
- **Features**:
  - Persistent Dark Mode (`dark_mode`) saved and loaded via `SharedPreferences`.
  - Persistent Login Status (`logged_in`) loaded before `runApp`.
  - Student Name field (`student_name`) displaying `'Hi, <name>'` in the AppBar.
  - 'Reset preferences' button calling `remove()` for keys (without `clear()`).

---

### 3. [Session 3 - Introduction to SQLite](./Session%203%20-%20Introduction%20to%20SQLite/expense_tracker)
- **App**: `expense_tracker`
- **Features**:
  - Initial SQLite database setup (`expense_tracker.db`) creating `expenses` and `categories` tables.
  - `SchemaScreen` querying `sqlite_master` and `PRAGMA table_info` dynamically.
  - Real-time row count using `SELECT COUNT(*)`.

---

### 4. [Session 4 - Database Initialization & Model Class Design](./Session%204%20-%20Database%20Initialization%20%26%20Model%20Class%20Design/expense_tracker)
- **App**: `expense_tracker`
- **Features**:
  - Strongly-typed `Expense` model class with `toMap()` and `fromMap()`.
  - Singleton `DatabaseHelper.instance` pattern in `lib/database/database_helper.dart`.
  - Database schema migration to version 2 using `onUpgrade` (`ALTER TABLE expenses ADD COLUMN note TEXT`).
  - 'Reset database' button in SchemaScreen AppBar closing and recreating the database cleanly.

---

### 5. [Session 5 - CRUD Operations - Insert & Read](./Session%205%20-%20CRUD%20Operations%20-%20Insert%20%26%20Read/expense_tracker)
- **App**: `expense_tracker`
- **Features**:
  - `insertExpense()` and `getExpenses()` with optional category filtering (`All`, `Food`, `Travel`, `Bills`) directly in SQL query (`whereArgs`).
  - `AddExpenseScreen` with Form validation for title, category, and strict amount checks (rejecting empty text, non-numeric values, 0, negative amounts, and > 100,000).

---

### 6. [Session 6 - CRUD Operations - Update & Delete](./Session%206%20-%20CRUD%20Operations%20-%20Update%20%26%20Delete/expense_tracker)
- **App**: `expense_tracker`
- **Features**:
  - Total Spent header (`SELECT SUM(amount) AS total FROM expenses`).
  - `updateExpense()` with pre-filled editing form.
  - `deleteExpense()` with a `SnackBar` containing an **UNDO** action that restores deleted rows with the same ID.

---

### 7. [Capstone Session 1 - Offline Favorites & Saved Data](./Capstone%20Session%201%20-%20Offline%20Favorites%20%26%20Saved%20Data/expense_tracker)
- **App**: `expense_tracker`
- **Features**:
  - Version 3 migration adding `favorites` table (`expense_id INTEGER UNIQUE`).
  - `FavoriteItem` model and helper methods (`addFavorite`, `removeFavorite`, `getFavorites`).
  - Star icon toggle on expense rows utilizing a `Set<int>` of saved expense IDs without altering `expenses` table schema.
  - `SavedExpensesScreen` with 'Add again' button inserting new expense dated today and showing a SnackBar notification.

---

### 8. [Capstone Session 2 - Offline UX & Data Sync](./Capstone%20Session%202%20-%20Offline%20UX%20%26%20Data%20Sync/expense_tracker)
- **App**: `expense_tracker`
- **Features**:
  - Reusable `EmptyState` widget (`lib/widgets/empty_state.dart`).
  - Version 4 database upgrade adding `synced` and `updated_at` columns.
  - 'Pending sync: n' header indicator with 'Simulate sync' button (`WHERE synced = 0`).
  - Single centralized `_refresh()` method handling loading, error state, retry, and UI state synchronization.
