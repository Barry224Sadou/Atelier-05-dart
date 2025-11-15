class MotdepassecourtException implements Exception {
  @override
  String toString() => "Erreur : Le mot de passe doit contenir au moins 6 caractères.";
}

void verifierMotdepasse(String motdepasse) {
  if (motdepasse.length < 6) {
    throw MotdepassecourtException();
  }
  print("Mot de passe accepté");
}

void main() {
  try {
    verifierMotdepasse("test");
  } catch (e) {
    print(e);
  }
}