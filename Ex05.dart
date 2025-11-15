import 'dart:io';

class NombrenegatifException implements Exception {
  @override
  String toString() => "Erreur : Le nombre ne peut pas être négatif.";
}

void main() {
  try {
    stdout.write("Entrez un nombre positif : ");
    String? input = stdin.readLineSync();
    double nombre = double.parse(input!);

    if (nombre < 0) {
      throw NombrenegatifException();
    }

    print("le carré est : ${nombre * nombre}");
  } on FormatException catch (e) {
    print("Format invalide : ${e.message}");
  } on NombrenegatifException catch (e) {
    print(e);
  } finally {
    print("Fin du programme.");
  }
}
