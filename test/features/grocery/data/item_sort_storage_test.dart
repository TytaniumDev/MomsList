import 'package:flutter_test/flutter_test.dart';
import 'package:moms_list/features/grocery/data/item_sort_storage.dart';
import 'package:moms_list/features/grocery/domain/item_sort.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group(ItemSortStorage, () {
    test('is empty until a sort is saved', () async {
      expect(await ItemSortStorage().read(), isNull);
    });

    test('reads back the saved sort', () async {
      await ItemSortStorage().write(ItemSort.zToA);

      expect(await ItemSortStorage().read(), ItemSort.zToA);
    });

    test('ignores a sort the app no longer knows', () async {
      await SharedPreferencesAsync().setString('itemSort', 'byColor');

      expect(await ItemSortStorage().read(), isNull);
    });
  });
}
