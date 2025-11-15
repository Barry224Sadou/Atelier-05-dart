 void verifierMotdepasse(String motdepasse) {
  if (motdepasse.length < 6) {
    throw FormatException("Le mot de passe trop court");
  }

  print("Mot de passe accepté");
}

void main() {
  try {
    verifierMotdepasse("abc");
  } catch (e) {
    print("Erreur : $e");
  
  }
}