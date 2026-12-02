import 'package:moms_list/features/grocery/domain/item_sort.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Remembers on this phone how Mom last sorted her lists, so they open the
/// same way next time.
class ItemSortStorage {
  new([SharedPreferencesAsync? preferences])
    : _preferences = preferences ?? SharedPreferencesAsync();

  static const _key = 'itemSort';

  final SharedPreferencesAsync _preferences;

  /// The sort saved last, or null if none was saved or it's no longer one
  /// the app knows.
  Future<ItemSort?> read() async {
    final name = await _preferences.getString(_key);
    return ItemSort.values.asNameMap()[name];
  }

  /// Saves [sort] for next time.
  Future<void> write(ItemSort sort) => _preferences.setString(_key, sort.name);
}
