import 'package:flutter_test/flutter_test.dart';
import 'package:tugas_ai_simpel/utils/trash_mapper.dart';

void main() {
  group('TrashMapper', () {
    test('should classify banana as Organik', () {
      expect(TrashMapper.getCategory('banana'), 'Organik');
    });

    test('should classify bottle as Anorganik', () {
      expect(TrashMapper.getCategory('bottle'), 'Anorganik');
    });

    test('should return null for unknown class', () {
      expect(TrashMapper.getCategory('person'), isNull);
    });

    test('should be case insensitive', () {
      expect(TrashMapper.getCategory('Banana'), 'Organik');
      expect(TrashMapper.getCategory('BOTTLE'), 'Anorganik');
    });

    test('isOrganik should return true for food items', () {
      expect(TrashMapper.isOrganik('pizza'), isTrue);
      expect(TrashMapper.isOrganik('cake'), isTrue);
    });

    test('isAnorganik should return true for non-food items', () {
      expect(TrashMapper.isAnorganik('cell phone'), isTrue);
      expect(TrashMapper.isAnorganik('laptop'), isTrue);
    });
  });
}
