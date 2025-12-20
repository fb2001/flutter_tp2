import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/question.dart';

// Service d'initialisation des questions par défaut
// Contient 200+ questions réparties sur 5 thèmes avec 3 niveaux de difficulté
class QuizDataInitializer {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Initialiser toutes les questions (à appeler une seule fois)
  Future<void> initializeAllQuestions() async {
    print(' Initialisation de la base de questions...');

    // Vérifier si déjà initialisé
    final existing = await _firestore.collection('questions').limit(1).get();
    if (existing.docs.isNotEmpty) {
      print(' Questions déjà initialisées');
      return;
    }

    // Récupérer les IDs des thèmes
    final themesSnapshot = await _firestore
        .collection('themes')
        .orderBy('name')
        .get();

    if (themesSnapshot.docs.isEmpty) {
      print(' Aucun thème trouvé ! Créez d\'abord les thèmes.');
      return;
    }

    Map<String, String> themeIds = {};
    for (var doc in themesSnapshot.docs) {
      final name = doc.data()['name'] as String;
      themeIds[name] = doc.id;
    }

    int totalQuestions = 0;

    // Initialiser chaque thème
    if (themeIds.containsKey('Géographie')) {
      totalQuestions += await _initializeGeographyQuestions(themeIds['Géographie']!);
    }

    if (themeIds.containsKey('Sciences')) {
      totalQuestions += await _initializeScienceQuestions(themeIds['Sciences']!);
    }

    if (themeIds.containsKey('Histoire')) {
      totalQuestions += await _initializeHistoryQuestions(themeIds['Histoire']!);
    }

    if (themeIds.containsKey('Culture Générale')) {
      totalQuestions += await _initializeCultureQuestions(themeIds['Culture Générale']!);
    }

    if (themeIds.containsKey('Sport')) {
      totalQuestions += await _initializeSportQuestions(themeIds['Sport']!);
    }

    print(' Initialisation terminée : $totalQuestions questions créées');
  }

  // 🌍 GÉOGRAPHIE - 50 questions
  Future<int> _initializeGeographyQuestions(String themeId) async {
    print(' Initialisation Géographie...');

    final questions = [
      // FACILE (20 questions)
      _q('La France est en Europe', true, QuestionDifficulty.easy),
      _q('Le Japon est en Amérique du Sud', false, QuestionDifficulty.easy),
      _q('Paris est la capitale de la France', true, QuestionDifficulty.easy),
      _q('L\'Australie est un continent', true, QuestionDifficulty.easy),
      _q('Le Brésil est en Afrique', false, QuestionDifficulty.easy),
      _q('Londres est la capitale du Royaume-Uni', true, QuestionDifficulty.easy),
      _q('Le Canada est plus grand que les États-Unis', true, QuestionDifficulty.easy),
      _q('L\'Égypte est en Asie', false, QuestionDifficulty.easy),
      _q('Rome est la capitale de l\'Italie', true, QuestionDifficulty.easy),
      _q('La Chine est le pays le plus peuplé du monde', true, QuestionDifficulty.easy),
      _q('Berlin est la capitale de la France', false, QuestionDifficulty.easy),
      _q('Le désert du Sahara est en Afrique', true, QuestionDifficulty.easy),
      _q('Madrid est la capitale de l\'Espagne', true, QuestionDifficulty.easy),
      _q('L\'Inde est un pays d\'Asie', true, QuestionDifficulty.easy),
      _q('New York est la capitale des États-Unis', false, QuestionDifficulty.easy),
      _q('Le Nil est un fleuve africain', true, QuestionDifficulty.easy),
      _q('Moscou est la capitale de la Russie', true, QuestionDifficulty.easy),
      _q('L\'Antarctique est habité par des populations permanentes', false, QuestionDifficulty.easy),
      _q('Tokyo est la capitale du Japon', true, QuestionDifficulty.easy),
      _q('La Turquie est située sur deux continents', true, QuestionDifficulty.easy),

      // MOYEN (20 questions)
      _q('Le Mont Everest est situé entre le Népal et le Tibet', true, QuestionDifficulty.medium),
      _q('L\'Islande est le plus grand pays d\'Europe', false, QuestionDifficulty.medium),
      _q('Le Lac Baïkal est le plus profond du monde', true, QuestionDifficulty.medium),
      _q('Le Danemark est relié à l\'Allemagne par voie terrestre', true, QuestionDifficulty.medium),
      _q('La Nouvelle-Zélande a plus de moutons que d\'habitants', true, QuestionDifficulty.medium),
      _q('Le fleuve Amazone est plus long que le Nil', false, QuestionDifficulty.medium),
      _q('Monaco est le plus petit pays du monde', false, QuestionDifficulty.medium),
      _q('La mer Morte est le point le plus bas de la Terre', true, QuestionDifficulty.medium),
      _q('Canberra est la capitale de l\'Australie', true, QuestionDifficulty.medium),
      _q('Le Groenland appartient au Danemark', true, QuestionDifficulty.medium),
      _q('La Finlande a plus de lacs que tout autre pays', false, QuestionDifficulty.medium),
      _q('Le désert d\'Atacama est le plus sec du monde', true, QuestionDifficulty.medium),
      _q('La Suisse a un accès à la mer', false, QuestionDifficulty.medium),
      _q('Istanbul était autrefois appelée Constantinople', true, QuestionDifficulty.medium),
      _q('Le Panama relie l\'Amérique du Nord et du Sud', true, QuestionDifficulty.medium),
      _q('La Norvège a des frontières avec la Finlande', true, QuestionDifficulty.medium),
      _q('Le Vatican est le plus petit État du monde', true, QuestionDifficulty.medium),
      _q('Madagascar est la plus grande île africaine', true, QuestionDifficulty.medium),
      _q('Les Philippines sont composées de plus de 7000 îles', true, QuestionDifficulty.medium),
      _q('Le Botswana est un pays côtier', false, QuestionDifficulty.medium),

      // DIFFICILE (10 questions)
      _q('La capitale de la Mongolie est Oulan-Bator', true, QuestionDifficulty.hard),
      _q('Le Lesotho est entièrement entouré par l\'Afrique du Sud', true, QuestionDifficulty.hard),
      _q('La ligne de changement de date passe par les Kiribati', true, QuestionDifficulty.hard),
      _q('Le point le plus au nord du continent africain est au Maroc', false, QuestionDifficulty.hard),
      _q('La capitale du Kazakhstan est Astana', true, QuestionDifficulty.hard),
      _q('Le Bhoutan mesure son succès avec le Bonheur National Brut', true, QuestionDifficulty.hard),
      _q('La Transnistrie est un pays reconnu internationalement', false, QuestionDifficulty.hard),
      _q('Le lac Titicaca est partagé entre le Pérou et la Bolivie', true, QuestionDifficulty.hard),
      _q('Nauru est le plus petit pays insulaire du monde', true, QuestionDifficulty.hard),
      _q('La capitale de la Birmanie est Rangoun', false, QuestionDifficulty.hard),
    ];

    await _batchCreateQuestions(themeId, questions);
    print(' Géographie: ${questions.length} questions');
    return questions.length;
  }

  // 🔬 SCIENCES - 50 questions
  Future<int> _initializeScienceQuestions(String themeId) async {
    print('🔬 Initialisation Sciences...');

    final questions = [
      // FACILE (20 questions)
      _q('L\'eau bout à 100°C au niveau de la mer', true, QuestionDifficulty.easy),
      _q('Les humains ont trois poumons', false, QuestionDifficulty.easy),
      _q('La Terre tourne autour du Soleil', true, QuestionDifficulty.easy),
      _q('Le diamant est composé de carbone', true, QuestionDifficulty.easy),
      _q('Les plantes produisent de l\'oxygène', true, QuestionDifficulty.easy),
      _q('Le Soleil est une planète', false, QuestionDifficulty.easy),
      _q('Les baleines sont des poissons', false, QuestionDifficulty.easy),
      _q('L\'ADN contient notre information génétique', true, QuestionDifficulty.easy),
      _q('La Lune produit sa propre lumière', false, QuestionDifficulty.easy),
      _q('L\'électricité se déplace à la vitesse de la lumière', true, QuestionDifficulty.easy),
      _q('Les dinosaures et les humains ont coexisté', false, QuestionDifficulty.easy),
      _q('Le cœur humain a quatre cavités', true, QuestionDifficulty.easy),
      _q('L\'or est plus lourd que le plomb', true, QuestionDifficulty.easy),
      _q('Les étoiles sont toutes de la même taille', false, QuestionDifficulty.easy),
      _q('Le fer rouille au contact de l\'oxygène et de l\'eau', true, QuestionDifficulty.easy),
      _q('La glace flotte sur l\'eau liquide', true, QuestionDifficulty.easy),
      _q('Les araignées sont des insectes', false, QuestionDifficulty.easy),
      _q('Le son se déplace plus vite dans l\'eau que dans l\'air', true, QuestionDifficulty.easy),
      _q('Jupiter est la plus grande planète du système solaire', true, QuestionDifficulty.easy),
      _q('Les humains utilisent 100% de leur cerveau', false, QuestionDifficulty.easy),

      // MOYEN (20 questions)
      _q('La vitesse de la lumière est d\'environ 300 000 km/s', true, QuestionDifficulty.medium),
      _q('L\'atome est la plus petite particule de matière', false, QuestionDifficulty.medium),
      _q('Le corps humain contient plus de cellules que de bactéries', false, QuestionDifficulty.medium),
      _q('Mars est surnommée la planète rouge', true, QuestionDifficulty.medium),
      _q('L\'ADN a été découvert au 19e siècle', true, QuestionDifficulty.medium),
      _q('Le zéro absolu est de -273,15°C', true, QuestionDifficulty.medium),
      _q('Les antibiotiques tuent les virus', false, QuestionDifficulty.medium),
      _q('La photosynthèse produit du glucose et de l\'oxygène', true, QuestionDifficulty.medium),
      _q('Vénus est la planète la plus chaude du système solaire', true, QuestionDifficulty.medium),
      _q('L\'eau est composée de deux atomes d\'hydrogène et un d\'oxygène', true, QuestionDifficulty.medium),
      _q('Les requins n\'ont pas d\'os', true, QuestionDifficulty.medium),
      _q('Le big bang s\'est produit il y a environ 13,8 milliards d\'années', true, QuestionDifficulty.medium),
      _q('Les empreintes digitales sont uniques à chaque personne', true, QuestionDifficulty.medium),
      _q('La gravité sur Mars est environ 1/3 de celle sur Terre', true, QuestionDifficulty.medium),
      _q('Le cerveau humain consomme environ 20% de l\'énergie du corps', true, QuestionDifficulty.medium),
      _q('Les neurones peuvent se régénérer facilement', false, QuestionDifficulty.medium),
      _q('L\'acide chlorhydrique est présent dans l\'estomac', true, QuestionDifficulty.medium),
      _q('Saturne est la seule planète avec des anneaux', false, QuestionDifficulty.medium),
      _q('Le graphène est plus résistant que l\'acier', true, QuestionDifficulty.medium),
      _q('Les plantes respirent uniquement la nuit', false, QuestionDifficulty.medium),

      // DIFFICILE (10 questions)
      _q('Le boson de Higgs a été découvert en 2012 au CERN', true, QuestionDifficulty.hard),
      _q('L\'effet Doppler explique le décalage vers le rouge des galaxies', true, QuestionDifficulty.hard),
      _q('Le principe d\'incertitude de Heisenberg concerne position et vitesse', true, QuestionDifficulty.hard),
      _q('Les trous noirs émettent un rayonnement de Hawking', true, QuestionDifficulty.hard),
      _q('La constante de Planck vaut environ 6,626 × 10⁻³⁴ J·s', true, QuestionDifficulty.hard),
      _q('L\'ADN polymérase lit l\'ADN dans le sens 3\' vers 5\'', true, QuestionDifficulty.hard),
      _q('Le nombre d\'Avogadro est 6,022 × 10²³', true, QuestionDifficulty.hard),
      _q('Les quarks existent en 8 types différents', false, QuestionDifficulty.hard),
      _q('La mitose produit des cellules haploïdes', false, QuestionDifficulty.hard),
      _q('Le cycle de Krebs se déroule dans les mitochondries', true, QuestionDifficulty.hard),
    ];

    await _batchCreateQuestions(themeId, questions);
    print(' Sciences: ${questions.length} questions');
    return questions.length;
  }

  // 📜 HISTOIRE - 50 questions
  Future<int> _initializeHistoryQuestions(String themeId) async {
    print('📜 Initialisation Histoire...');

    final questions = [
      // FACILE (20 questions)
      _q('Napoléon était empereur de France', true, QuestionDifficulty.easy),
      _q('La Seconde Guerre mondiale a commencé en 1914', false, QuestionDifficulty.easy),
      _q('Les pyramides ont été construites en Égypte', true, QuestionDifficulty.easy),
      _q('Christophe Colomb a découvert l\'Amérique en 1492', true, QuestionDifficulty.easy),
      _q('Jules César était empereur romain', true, QuestionDifficulty.easy),
      _q('La Révolution française a eu lieu au 19e siècle', false, QuestionDifficulty.easy),
      _q('La muraille de Chine est visible de l\'espace', false, QuestionDifficulty.easy),
      _q('Neil Armstrong a marché sur la Lune en 1969', true, QuestionDifficulty.easy),
      _q('Hitler était le dirigeant de l\'Allemagne nazie', true, QuestionDifficulty.easy),
      _q('La chute du mur de Berlin a eu lieu en 1989', true, QuestionDifficulty.easy),
      _q('Louis XIV était surnommé le Roi-Soleil', true, QuestionDifficulty.easy),
      _q('Les Vikings venaient d\'Amérique du Sud', false, QuestionDifficulty.easy),
      _q('Jeanne d\'Arc était française', true, QuestionDifficulty.easy),
      _q('La guerre de Cent Ans a duré exactement 100 ans', false, QuestionDifficulty.easy),
      _q('Le Titanic a coulé en 1912', true, QuestionDifficulty.easy),
      _q('Charlemagne a été couronné empereur en l\'an 800', true, QuestionDifficulty.easy),
      _q('La Renaissance a commencé en Italie', true, QuestionDifficulty.easy),
      _q('Gandhi était le leader de l\'indépendance indienne', true, QuestionDifficulty.easy),
      _q('La guerre froide était une guerre militaire directe', false, QuestionDifficulty.easy),
      _q('Martin Luther King était un défenseur des droits civiques', true, QuestionDifficulty.easy),

      // MOYEN (20 questions)
      _q('Le traité de Versailles a été signé en 1919', true, QuestionDifficulty.medium),
      _q('La bataille de Waterloo a eu lieu en 1815', true, QuestionDifficulty.medium),
      _q('L\'Empire romain d\'Occident est tombé en 476', true, QuestionDifficulty.medium),
      _q('La guerre de Sécession américaine a duré de 1861 à 1865', true, QuestionDifficulty.medium),
      _q('La prise de la Bastille a eu lieu le 14 juillet 1789', true, QuestionDifficulty.medium),
      _q('Cléopâtre était grecque d\'origine', true, QuestionDifficulty.medium),
      _q('L\'URSS a été créée en 1922', true, QuestionDifficulty.medium),
      _q('La guerre de Troie a réellement eu lieu', true, QuestionDifficulty.medium),
      _q('Marco Polo a voyagé jusqu\'en Chine', true, QuestionDifficulty.medium),
      _q('La bataille de Stalingrad a été un tournant de la 2GM', true, QuestionDifficulty.medium),
      _q('L\'imprimerie a été inventée par Gutenberg au 15e siècle', true, QuestionDifficulty.medium),
      _q('Alexandre le Grand est mort à 33 ans', true, QuestionDifficulty.medium),
      _q('La peste noire a tué environ 1/3 de la population européenne', true, QuestionDifficulty.medium),
      _q('Léonard de Vinci a vécu au 16e siècle', true, QuestionDifficulty.medium),
      _q('L\'attentat de Sarajevo a déclenché la Première Guerre mondiale', true, QuestionDifficulty.medium),
      _q('Le Concile de Nicée a eu lieu au 4e siècle', true, QuestionDifficulty.medium),
      _q('La guerre d\'indépendance américaine s\'est terminée en 1783', true, QuestionDifficulty.medium),
      _q('Spartacus a mené une révolte d\'esclaves contre Rome', true, QuestionDifficulty.medium),
      _q('Le Schisme d\'Occident a divisé l\'Église catholique', true, QuestionDifficulty.medium),
      _q('Hannibal a traversé les Alpes avec des éléphants', true, QuestionDifficulty.medium),

      // DIFFICILE (10 questions)
      _q('Le traité de Westphalie a été signé en 1648', true, QuestionDifficulty.hard),
      _q('La bataille de Salamine a opposé Grecs et Perses en 480 av. J.-C.', true, QuestionDifficulty.hard),
      _q('L\'édit de Nantes a été révoqué en 1685', true, QuestionDifficulty.hard),
      _q('La dynastie Ming a régné en Chine de 1368 à 1644', true, QuestionDifficulty.hard),
      _q('Le congrès de Vienne a eu lieu en 1814-1815', true, QuestionDifficulty.hard),
      _q('La bataille d\'Hastings a eu lieu en 1066', true, QuestionDifficulty.hard),
      _q('L\'Empire byzantin est tombé en 1453', true, QuestionDifficulty.hard),
      _q('Le code d\'Hammurabi date d\'environ 1750 av. J.-C.', true, QuestionDifficulty.hard),
      _q('La guerre des Roses anglaise a duré de 1455 à 1485', true, QuestionDifficulty.hard),
      _q('Le traité de Tordesillas partageait le Nouveau Monde en 1494', true, QuestionDifficulty.hard),
    ];

    await _batchCreateQuestions(themeId, questions);
    print(' Histoire: ${questions.length} questions');
    return questions.length;
  }

  // 🎭 CULTURE GÉNÉRALE - 40 questions
  Future<int> _initializeCultureQuestions(String themeId) async {
    print('🎭 Initialisation Culture Générale...');

    final questions = [
      // FACILE (15 questions)
      _q('Shakespeare était un écrivain anglais', true, QuestionDifficulty.easy),
      _q('Le piano a 88 touches', true, QuestionDifficulty.easy),
      _q('La Joconde est au Louvre à Paris', true, QuestionDifficulty.easy),
      _q('Picasso était un peintre français', false, QuestionDifficulty.easy),
      _q('Mozart était un compositeur autrichien', true, QuestionDifficulty.easy),
      _q('La tour Eiffel mesure environ 330 mètres', true, QuestionDifficulty.easy),
      _q('Van Gogh s\'est coupé une oreille', true, QuestionDifficulty.easy),
      _q('Le cinéma est né au 19e siècle', true, QuestionDifficulty.easy),
      _q('Beethoven était sourd à la fin de sa vie', true, QuestionDifficulty.easy),
      _q('La photographie a été inventée au 20e siècle', false, QuestionDifficulty.easy),
      _q('Le jazz est né aux États-Unis', true, QuestionDifficulty.easy),
      _q('Michel-Ange a peint la chapelle Sixtine', true, QuestionDifficulty.easy),
      _q('L\'Odyssée a été écrite par Homère', true, QuestionDifficulty.easy),
      _q('Le tango est originaire d\'Argentine', true, QuestionDifficulty.easy),
      _q('Les Oscars récompensent le cinéma', true, QuestionDifficulty.easy),

      // MOYEN (15 questions)
      _q('Guernica de Picasso représente la guerre civile espagnole', true, QuestionDifficulty.medium),
      _q('Le nombre d\'or est environ égal à 1,618', true, QuestionDifficulty.medium),
      _q('Molière est mort sur scène', true, QuestionDifficulty.medium),
      _q('Le roman "1984" a été écrit par George Orwell', true, QuestionDifficulty.medium),
      _q('Frida Kahlo était mexicaine', true, QuestionDifficulty.medium),
      _q('Les frères Lumière ont inventé le cinématographe', true, QuestionDifficulty.medium),
      _q('Vivaldi a composé "Les Quatre Saisons"', true, QuestionDifficulty.medium),
      _q('Le Penseur est une sculpture de Rodin', true, QuestionDifficulty.medium),
      _q('James Joyce a écrit "Ulysse"', true, QuestionDifficulty.medium),
      _q('Le mouvement impressionniste est né en France', true, QuestionDifficulty.medium),
      _q('Tchaikovsky a composé Casse-Noisette', true, QuestionDifficulty.medium),
      _q('Le Bauhaus était une école d\'art allemande', true, QuestionDifficulty.medium),
      _q('Charlie Chaplin n\'a jamais parlé dans ses films', false, QuestionDifficulty.medium),
      _q('La Divine Comédie a été écrite par Dante', true, QuestionDifficulty.medium),
      _q('Andy Warhol faisait partie du Pop Art', true, QuestionDifficulty.medium),

      // DIFFICILE (10 questions)
      _q('Le dodécaphonisme a été développé par Schoenberg', true, QuestionDifficulty.hard),
      _q('Finnegans Wake est écrit dans une langue inventée', true, QuestionDifficulty.hard),
      _q('Le Sacre du Printemps de Stravinsky a provoqué une émeute', true, QuestionDifficulty.hard),
      _q('Caravage a tué un homme lors d\'une bagarre', true, QuestionDifficulty.hard),
      _q('Proust a écrit "À la recherche du temps perdu"', true, QuestionDifficulty.hard),
      _q('Kandinsky est considéré comme le père de l\'art abstrait', true, QuestionDifficulty.hard),
      _q('Le mouvement Dada est né pendant la Première Guerre mondiale', true, QuestionDifficulty.hard),
      _q('Wagner a composé "L\'Anneau du Nibelung" en 4 opéras', true, QuestionDifficulty.hard),
      _q('Eisenstein a réalisé "Le Cuirassé Potemkine"', true, QuestionDifficulty.hard),
      _q('Le pointillisme a été inventé par Seurat', true, QuestionDifficulty.hard),
    ];

    await _batchCreateQuestions(themeId, questions);
    print(' Culture: ${questions.length} questions');
    return questions.length;
  }

  // ⚽ SPORT - 40 questions
  Future<int> _initializeSportQuestions(String themeId) async {
    print('⚽ Initialisation Sport...');

    final questions = [
      // FACILE (15 questions)
      _q('Le football se joue avec 11 joueurs par équipe', true, QuestionDifficulty.easy),
      _q('Les Jeux Olympiques ont lieu tous les 4 ans', true, QuestionDifficulty.easy),
      _q('Un marathon fait 42,195 kilomètres', true, QuestionDifficulty.easy),
      _q('Le tennis se joue avec une balle orange', false, QuestionDifficulty.easy),
      _q('Michael Jordan jouait au basketball', true, QuestionDifficulty.easy),
      _q('La Coupe du Monde de football a lieu tous les 2 ans', false, QuestionDifficulty.easy),
      _q('Roger Federer est un joueur de tennis suisse', true, QuestionDifficulty.easy),
      _q('Le rugby se joue avec un ballon rond', false, QuestionDifficulty.easy),
      _q('Usain Bolt est jamaïcain', true, QuestionDifficulty.easy),
      _q('Un match de football dure 90 minutes', true, QuestionDifficulty.easy),
      _q('Le Tour de France est une course cycliste', true, QuestionDifficulty.easy),
      _q('Muhammad Ali était un boxeur', true, QuestionDifficulty.easy),
      _q('Le golf se joue avec une crosse', false, QuestionDifficulty.easy),
      _q('Rafael Nadal est espagnol', true, QuestionDifficulty.easy),
      _q('Les anneaux olympiques sont au nombre de 5', true, QuestionDifficulty.easy),

      // MOYEN (15 questions)
      _q('Le Brésil a remporté 5 Coupes du Monde de football', true, QuestionDifficulty.medium),
      _q('Le record du 100m est détenu par Usain Bolt à 9,58s', true, QuestionDifficulty.medium),
      _q('Wimbledon se joue sur gazon', true, QuestionDifficulty.medium),
      _q('Le marathon des JO de 1904 a été marqué par des tricheries', true, QuestionDifficulty.medium),
      _q('Michael Phelps a remporté 28 médailles olympiques', true, QuestionDifficulty.medium),
      _q('La Formule 1 utilise des moteurs V12', false, QuestionDifficulty.medium),
      _q('Le maillot jaune est porté par le leader du Tour de France', true, QuestionDifficulty.medium),
      _q('Les All Blacks sont l\'équipe de rugby de Nouvelle-Zélande', true, QuestionDifficulty.medium),
      _q('Le Super Bowl est la finale du championnat de football américain', true, QuestionDifficulty.medium),
      _q('Pelé a marqué plus de 1000 buts en carrière', true, QuestionDifficulty.medium),
      _q('Les premiers JO modernes ont eu lieu à Athènes en 1896', true, QuestionDifficulty.medium),
      _q('Un set de tennis se gagne à 6 jeux minimum', true, QuestionDifficulty.medium),
      _q('Diego Maradona a remporté la Coupe du Monde 1986', true, QuestionDifficulty.medium),
      _q('Le hockey sur glace compte 6 joueurs par équipe', true, QuestionDifficulty.medium),
      _q('Le Real Madrid a remporté le plus de Ligues des Champions', true, QuestionDifficulty.medium),

      // DIFFICILE (10 questions)
      _q('Jesse Owens a gagné 4 médailles d\'or aux JO de Berlin 1936', true, QuestionDifficulty.hard),
      _q('Le record du monde du 100m féminin est de 10,49s', true, QuestionDifficulty.hard),
      _q('Bjorn Borg a remporté 11 tournois du Grand Chelem', true, QuestionDifficulty.hard),
      _q('Le pentathlon moderne comprend 5 épreuves différentes', true, QuestionDifficulty.hard),
      _q('Ayrton Senna a remporté 3 championnats du monde de F1', true, QuestionDifficulty.hard),
      _q('Le décathlon comprend 10 épreuves d\'athlétisme', true, QuestionDifficulty.hard),
      _q('Le premier match de football professionnel a eu lieu en 1863', false, QuestionDifficulty.hard),
      _q('Nadia Comăneci a obtenu le premier 10/10 en gymnastique olympique', true, QuestionDifficulty.hard),
      _q('Le record du monde de saut à la perche dépasse 6 mètres', true, QuestionDifficulty.hard),
      _q('La MLB comprend 30 équipes de baseball', true, QuestionDifficulty.hard),
    ];

    await _batchCreateQuestions(themeId, questions);
    print(' Sport: ${questions.length} questions');
    return questions.length;
  }

  // Helper pour créer une question
  Map<String, dynamic> _q(String text, bool answer, QuestionDifficulty difficulty) {
    return {
      'text': text,
      'answer': answer,
      'difficulty': difficulty.name,
    };
  }

  // Créer les questions par batch pour optimiser
  Future<void> _batchCreateQuestions(String themeId, List<Map<String, dynamic>> questions) async {
    const batchSize = 500; // Firestore limite à 500 opérations par batch
    
    for (int i = 0; i < questions.length; i += batchSize) {
      final batch = _firestore.batch();
      final end = (i + batchSize < questions.length) ? i + batchSize : questions.length;
      
      for (int j = i; j < end; j++) {
        final ref = _firestore.collection('questions').doc();
        batch.set(ref, {
          ...questions[j],
          'themeId': themeId,
          'order': j + 1,
          'createdAt': FieldValue.serverTimestamp(),
        });
      }
      
      await batch.commit();
    }
  }
}