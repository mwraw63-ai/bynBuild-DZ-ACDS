class SubjectInput {
  const SubjectInput({required this.name, required this.coefficient, this.assignment, this.exam, this.continuous});
  final String name;
  final double coefficient;
  final double? assignment, exam, continuous;
  List<double> get enteredMarks => [assignment, exam, continuous].whereType<double>().toList();
  double? get average { final marks = enteredMarks; if (marks.isEmpty || marks.any((m)=>!m.isFinite || m<0 || m>20)) return null; return marks.reduce((a,b)=>a+b)/marks.length; }
}
class CalculationResult {
  const CalculationResult({required this.average, required this.totalCoefficients, required this.countedSubjects, required this.incompleteSubjects, required this.weightedPoints});
  final double? average; final double totalCoefficients; final int countedSubjects, incompleteSubjects; final double weightedPoints;
}
class CalculationEngine {
  static CalculationResult calculate(List<SubjectInput> subjects) {
    double points=0, coefficients=0; int counted=0, incomplete=0;
    for(final s in subjects){ if(s.coefficient<=0 || !s.coefficient.isFinite){incomplete++;continue;} final avg=s.average; if(avg==null || avg<0 || avg>20 || !avg.isFinite){incomplete++;continue;} points+=avg*s.coefficient; coefficients+=s.coefficient; counted++; }
    return CalculationResult(average:coefficients==0?null:points/coefficients,totalCoefficients:coefficients,countedSubjects:counted,incompleteSubjects:incomplete,weightedPoints:points);
  }
  static double? requiredMark({required double target,required double currentPoints,required double remainingWeight}) { if(target<0||target>20||remainingWeight<=0)return null; return ((target*remainingWeight-currentPoints)/remainingWeight).clamp(0,20).toDouble(); }
}
