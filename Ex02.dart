import 'dart:io';

void main() {
  try {
    stdout.write("entrez votre age");
    String? input = stdin.readLineSync();
    int age = int.parse(input!);
    print("Votre age est $age");
  } on FormatException catch (e) {
    print("Format incorrect : ${e.message}");
  } finally {
    print("Fin d'opération");
  }
}