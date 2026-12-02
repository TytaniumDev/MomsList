import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:moms_list/features/grocery/data/item_sort_storage.dart';
import 'package:moms_list/features/grocery/grocery.dart';

class _MockItemSortStorage extends Mock implements ItemSortStorage;

void main() {
  setUpAll(() => registerFallbackValue(ItemSort.initial));

  group('itemSortSettingProvider', () {
    late _MockItemSortStorage storage;

    setUp(() {
      storage = _MockItemSortStorage();
      when(() => storage.write(any())).thenAnswer((_) async {});
    });

    ProviderContainer containerWith(ItemSortStorage storage) =>
        ProviderContainer.test(
          overrides: [itemSortStorageProvider.overrideWithValue(storage)],
        );

    test('starts by category when nothing was saved', () async {
      when(storage.read).thenAnswer((_) async => null);

      final sort = await containerWith(storage)
          .read(itemSortSettingProvider.future);

      expect(sort, ItemSort.byCategory);
    });

    test('reopens with the saved sort', () async {
      when(storage.read).thenAnswer((_) async => ItemSort.zToA);

      final sort = await containerWith(storage)
          .read(itemSortSettingProvider.future);

      expect(sort, ItemSort.zToA);
    });

    test('starts by category when the saved sort cannot be read', () async {
      when(storage.read).thenThrow(Exception('no storage'));

      final sort = await containerWith(storage)
          .read(itemSortSettingProvider.future);

      expect(sort, ItemSort.byCategory);
    });

    test('select sorts and saves for next time', () async {
      when(storage.read).thenAnswer((_) async => null);
      final container = containerWith(storage);
      await container.read(itemSortSettingProvider.future);

      container.read(itemSortSettingProvider.notifier).select(ItemSort.aToZ);

      expect(container.read(itemSortSettingProvider).value, ItemSort.aToZ);
      verify(() => storage.write(ItemSort.aToZ)).called(1);
    });

    test('saves on this phone by default', () {
      expect(
        ProviderContainer.test().read(itemSortStorageProvider),
        isA<ItemSortStorage>(),
      );
    });
  });
}
