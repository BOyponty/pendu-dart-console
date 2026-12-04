import 'dart:io';
import 'dart:math';

import 'donnees_pendu.dart';

enum StatutPartie { gagne, perdu, quitte }

void effacerEcran() {
  // Repositionne en (0,0), efface l'écran et le scrollback si supporté
  stdout.write('\x1B[H\x1B[2J\x1B[3J');
}

StatutPartie jouerPartie(Random random) {
  final motSecret = motsPossibles[random.nextInt(motsPossibles.length)];
  final lettresTrouvees = <String>{};
  final lettresRatees = <String>{};
  int vies = etapesPendu.length - 1;
  String dernierMessage = 'Bonne chance !';

  while (vies > 0) {
    final affichageMot = motSecret
        .split('')
        .map((lettre) => lettresTrouvees.contains(lettre) ? lettre : '_')
        .join(' ');

    effacerEcran();
    print('=== JEU DU PENDU ===\n');
    print(etapesPendu[vies]);
    print('\nMot : $affichageMot');
    print('Vies restantes : $vies');
    if (lettresRatees.isNotEmpty) {
      print('Lettres ratées : ${lettresRatees.join(', ')}');
    }
    print('\nMessage : $dernierMessage');

    if (!affichageMot.contains('_')) {
      print('\nBravo ! Tu as deviné le mot : $motSecret');
      return StatutPartie.gagne;
    }

    stdout.write('\nPropose une lettre (ou "quit" pour quitter) : ');
    final saisieBrute = stdin.readLineSync();

    if (saisieBrute == null) {
      return StatutPartie.quitte;
    }

    final saisie = saisieBrute.trim().toUpperCase();

    if (saisie == 'QUIT') {
      return StatutPartie.quitte;
    }

    if (saisie.length != 1 || !RegExp(r'^[A-Z]$').hasMatch(saisie)) {
      dernierMessage = 'Entre uniquement une seule lettre (de A à Z), ou "quit".';
      continue;
    }

    if (lettresTrouvees.contains(saisie) || lettresRatees.contains(saisie)) {
      dernierMessage = 'Tu as déjà proposé la lettre "$saisie".';
      continue;
    }

    if (motSecret.contains(saisie)) {
      lettresTrouvees.add(saisie);
      dernierMessage = 'Bien joué ! La lettre "$saisie" est dans le mot.';
    } else {
      lettresRatees.add(saisie);
      vies--;
      dernierMessage = 'Raté ! La lettre "$saisie" n\'est pas dans le mot.';
    }
  }

  effacerEcran();
  print('=== JEU DU PENDU ===\n');
  print(etapesPendu[0]);
  print('\nPerdu ! Tu n\'as plus de vies. Le mot était : $motSecret');
  return StatutPartie.perdu;
}