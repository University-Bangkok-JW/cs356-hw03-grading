/*
AUTHOR    : Jetsada Wijit
ID        : 1640705339
TASK      : Homework 3
*/

class Student {
  String id;
  String name;
  double score;

  Student({
    required this.id,
    required this.name,
    required this.score,
  });

  // Calculate Grade Logic
  String getGrade() {
    if (score >= 80) return "A";
    if (score >= 75) return "B+";
    if (score >= 70) return "B";
    if (score >= 65) return "C+";
    if (score >= 60) return "C";
    if (score >= 55) return "D+";
    if (score >= 50) return "D";
    return "F";
  }

  // Display Format: ID - Name : Score (Grade)
  void printLabel() {
    print("$id - $name : ${score.toStringAsFixed(1)} (${getGrade()})");
  }
}

void main() {
  // 1. Initialize List
  List<Student> myStudents = [];

  // 2. Add Data (DO NOT MODIFY THE DATASET)
  myStudents.add(Student(id: '1660700001', name: 'Brian', score: 81));
  myStudents.add(Student(id: '1660700002', name: 'Anna', score: 75));
  myStudents.add(Student(id: '1660700003', name: 'Cat', score: 63));
  myStudents.add(Student(id: '1660700004', name: 'Dog', score: 30));
  myStudents.add(Student(id: '1660700005', name: 'Fruity', score: 84));
  myStudents.add(Student(id: '1660700006', name: 'Elephant', score: 46));
  myStudents.add(Student(id: '1660700007', name: 'Giant', score: 69));

  // -------------------------------------------

  print("--- Sort by name (A-Z) ---");
  // TODO: Sort by name (A-Z)
  // CODE HERE
  myStudents.sort((a, b) => a.name.compareTo(b.name));

  // DISPLAY
  for (Student std in myStudents) {
    std.printLabel();
  }

  // -------------------------------------------

  print("\n--- Sort by name (Z-A) ---");
  // TODO: Sort by name (Z-A) and display the results
  //  Hint: Utilize the .reversed method or adjust the comparison logic.
  // CODE HERE
  myStudents.sort((a, b) => b.name.compareTo(a.name));

  for (Student std in myStudents) {
    std.printLabel();
  }

  // -------------------------------------------

  print("\n--- Sort by Score (High to Low) ---");
  // TODO: Sort by score (High to Low) and display the results
  // CODE HERE
  myStudents.sort((a, b) => b.score.compareTo(a.score));

  for (Student std in myStudents) {
    std.printLabel();
  }

  // -------------------------------------------

  print("\n--- Students with Grade A ---");
  // TODO: Use .where() to filter students with A and display the results.
  myStudents
      .where((s) => s.getGrade() == "A")
      .forEach((s) => s.printLabel());

  // -------------------------------------------

  print("\n--- Students with Grade F ---");
  // TODO: Use .where() to filter students with F and display the results.
  myStudents
      .where((s) => s.getGrade() == "F")
      .forEach((s) => s.printLabel());
}
