const List<String> motsPossibles = [
  'ORDINATEUR',
  'TERMINAL',
  'FLUTTER',
  'CLAVIER',
  'LOGICIEL',
  'RESEAU',
];

const List<String> etapesPendu = [
  // 0 vie restante
  '''
  +---+
  |   |
  O   |
 /|\\  |
 / \\  |
      |
=========''',
  // 1 vie restante
  '''
  +---+
  |   |
  O   |
 /|\\  |
 /    |
      |
=========''',
  // 2 vies restantes
  '''
  +---+
  |   |
  O   |
 /|\\  |
      |
      |
=========''',
  // 3 vies restantes
  '''
  +---+
  |   |
  O   |
 /|   |
      |
      |
=========''',
  // 4 vies restantes
  '''
  +---+
  |   |
  O   |
  |   |
      |
      |
=========''',
  // 5 vies restantes
  '''
  +---+
  |   |
  O   |
      |
      |
      |
=========''',
  // 6 vies restantes
  '''
  +---+
  |   |
      |
      |
      |
      |
=========''',
];