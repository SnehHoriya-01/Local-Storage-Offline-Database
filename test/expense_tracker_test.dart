import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:module_5/db/database_helper.dart';
import 'package:module_5/models/expense.dart';
import 'package:module_5/models/favorite_item.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  setUp(() async {
    final db = await DatabaseHelper.instance.database;
    await db.delete('expenses');
    await db.delete('favorites');
    await db.delete('categories');
  });

  group('Task 1: Database & FavoriteItem Tests', () {
    test('Database version is 3 and schema has 3 tables', () async {
      final db = await DatabaseHelper.instance.database;
      final version = await db.getVersion();
      expect(version, equals(3));

      final tables = await DatabaseHelper.instance.getTables();
      expect(tables, containsAll(['expenses', 'categories', 'favorites']));
      expect(tables.length, equals(3));
    });

    test('FavoriteItem model toMap and fromMap serialization', () {
      final fav = FavoriteItem(
        id: 1,
        expenseId: 10,
        title: 'Tiffin',
        amount: 120.0,
        category: 'Food',
        savedOn: '2026-04-15',
      );

      final map = fav.toMap();
      expect(map['id'], equals(1));
      expect(map['expense_id'], equals(10));
      expect(map['title'], equals('Tiffin'));
      expect(map['amount'], equals(120.0));
      expect(map['category'], equals('Food'));
      expect(map['saved_on'], equals('2026-04-15'));

      final fromMapObj = FavoriteItem.fromMap(map);
      expect(fromMapObj.id, equals(1));
      expect(fromMapObj.expenseId, equals(10));
      expect(fromMapObj.title, equals('Tiffin'));
      expect(fromMapObj.amount, equals(120.0));
      expect(fromMapObj.category, equals('Food'));
      expect(fromMapObj.savedOn, equals('2026-04-15'));
    });

    test('addFavorite, getFavorites, and removeFavorite methods', () async {
      final fav = FavoriteItem(
        expenseId: 101,
        title: 'Lunch',
        amount: 150.0,
        category: 'Food',
        savedOn: '2026-04-15',
      );

      await DatabaseHelper.instance.addFavorite(fav);
      final favorites = await DatabaseHelper.instance.getFavorites();
      expect(favorites.length, equals(1));
      expect(favorites.first.expenseId, equals(101));
      expect(favorites.first.title, equals('Lunch'));

      await DatabaseHelper.instance.removeFavorite(101);
      final remainingFavorites = await DatabaseHelper.instance.getFavorites();
      expect(remainingFavorites.isEmpty, isTrue);
    });
  });

  group('Task 3 & 4: Saved Expenses & Add Again Database Logic', () {
    test('Add again inserts expense and updates total', () async {
      final fav = FavoriteItem(
        expenseId: 1,
        title: 'Tiffin',
        amount: 120.0,
        category: 'Food',
        savedOn: '2026-04-15',
      );
      await DatabaseHelper.instance.addFavorite(fav);

      final favorites = await DatabaseHelper.instance.getFavorites();
      expect(favorites.length, 1);

      // Add again twice
      final savedItem = favorites.first;
      final today = DateTime.now().toIso8601String().split('T')[0];

      await DatabaseHelper.instance.insertExpense(Expense(
        title: savedItem.title,
        amount: savedItem.amount,
        category: savedItem.category,
        date: today,
      ));

      await DatabaseHelper.instance.insertExpense(Expense(
        title: savedItem.title,
        amount: savedItem.amount,
        category: savedItem.category,
        date: today,
      ));

      final expenses = await DatabaseHelper.instance.getExpenses();
      expect(expenses.length, 2);
      expect(expenses[0].title, 'Tiffin');
      expect(expenses[1].title, 'Tiffin');

      double total = expenses.fold(0, (sum, item) => sum + item.amount);
      expect(total, 240.0);
    });
  });
}
