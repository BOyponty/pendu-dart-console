import 'dart:io';
import 'dart:math';

import 'package:pendu/moteur_pendu.dart';

void main() {
  final random = Random();
  int victoires = 0;
  int defaites = 0;

  do {
    final resultat = jouerPartie(random);

    if (resultat == StatutPartie.gagne) {
      victoires++;
    } else if (resultat == StatutPartie.perdu) {
      defaites++;
    }

    print('\nScore actuel -> Victoires : $victoires | Défaites : $defaites');
    stdout.write('Voulez-vous rejouer ? (o/n) : ');
    final reponse = stdin.readLineSync()?.trim().toLowerCase();

    if (reponse != 'o' && reponse != 'oui') {
      effacerEcran();
      print('=== FIN DU JEU ===\n');
      print('Bilan final -> Victoires : $victoires | Défaites : $defaites');
      print('Merci d\'avoir joué. À bientôt !');
      break;
    }

    effacerEcran();
  } while (true);
}