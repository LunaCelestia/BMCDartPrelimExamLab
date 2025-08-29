import 'dart:io';

void main() {
print("=== Student Grade Evaluator ===");

print("Enter assignment grade (0-100): ");
double assignment = double.parse(stdin.readLineSync()!);

print("Enter midterm grade (0-100): ");
double midterm = double.parse(stdin.readLineSync()!);

print("Enter final exam grade (0-100): ");
double finalExam = double.parse(stdin.readLineSync()!);

// Calculate weighted average
double finalGrade = (assignment * 0.2) + (midterm * 0.3) + (finalExam * 0.5);

// Determine pass/fail and letter grade
String letterGrade;
String status;

if (finalGrade >= 90) {
letterGrade = "A";
status = "Passed";
} else if (finalGrade >= 80) {
letterGrade = "B";
status = "Passed";
} else if (finalGrade >= 70) {
letterGrade = "C";
status = "Passed";
} else if (finalGrade >= 60) {
letterGrade = "D";
status = "Failed";
} else {
letterGrade = "F";
status = "Failed";
}

print("\nFinal Grade: ${finalGrade.toStringAsFixed(2)}");
print("Letter Grade: $letterGrade");
print("Status: $status");

if (status == "Passed") {
print("Passed!");
} else {
print("Failed.");
}
}
