import 'package:flutter_test/flutter_test.dart';
import 'package:dz_academic/core/calculation_engine.dart';

void main() {
  group('CalculationEngine', () {
    test('calculates the simple mean of entered marks', () {
      final r = CalculationEngine.calculate([const SubjectInput(name:'Math', coefficient:2, assignment:12, exam:16)]);
      expect(r.average, 14);
      expect(r.countedSubjects, 1);
      expect(r.weightedPoints, 28);
    });
    test('uses coefficients for the global weighted mean', () {
      final r = CalculationEngine.calculate([const SubjectInput(name:'A', coefficient:2, exam:10), const SubjectInput(name:'B', coefficient:1, exam:16)]);
      expect(r.average, closeTo(12, 0.00001));
    });
    test('does not treat empty marks as zero', () {
      final r = CalculationEngine.calculate([const SubjectInput(name:'Empty', coefficient:3)]);
      expect(r.average, isNull);
      expect(r.countedSubjects, 0);
      expect(r.incompleteSubjects, 1);
    });
    test('ignores invalid coefficients and out-of-range marks', () {
      final r = CalculationEngine.calculate([const SubjectInput(name:'Bad coefficient', coefficient:0, exam:12), const SubjectInput(name:'Bad mark', coefficient:1, exam:22)]);
      expect(r.average, isNull);
      expect(r.incompleteSubjects, 2);
    });
    test('rejects a subject containing any out-of-range entered mark', () {
      final r = CalculationEngine.calculate([const SubjectInput(name:'Mixed invalid', coefficient:1, assignment:18, exam:25)]);
      expect(r.average, isNull);
      expect(r.incompleteSubjects, 1);
    });
    test('requiredMark returns null for invalid remaining weight', () {
      expect(CalculationEngine.requiredMark(target:15,currentPoints:10,remainingWeight:0), isNull);
    });
  });
}
