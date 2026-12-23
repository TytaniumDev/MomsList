import 'package:flutter_test/flutter_test.dart';
import 'package:moms_list/features/grocery/domain/list_kind.dart';

void main() {
  group(ListKind, () {
    test('puts everything but groceries on the Notes tab', () {
      expect(ListKind.values.where((kind) => kind.isNote), [
        ListKind.checklist,
        ListKind.text,
      ]);
    });

    test('has categories only for groceries', () {
      expect(ListKind.values.where((kind) => kind.hasCategories), [
        ListKind.groceries,
      ]);
    });

    test('is read back by name', () {
      for (final kind in ListKind.values) {
        expect(ListKind.fromName(kind.name), kind);
      }
    });

    test('is groceries when missing or unknown', () {
      expect(ListKind.fromName(null), ListKind.groceries);
      expect(ListKind.fromName('fromANewerVersion'), ListKind.groceries);
    });
  });
}
