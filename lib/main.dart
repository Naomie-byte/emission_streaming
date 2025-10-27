import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

void main() {
  runApp(const MonAppli());
}

class MonAppli extends StatelessWidget {
  const MonAppli({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Application d'émissions de streaming",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.amber,
        scaffoldBackgroundColor: Colors.black,
      ),
      home: const MaPremierePage(),
    );
  }
}

// ------------------------------------------------------
// Page principale avec barre de navigation
// ------------------------------------------------------
class MaPremierePage extends StatefulWidget {
  const MaPremierePage({super.key});

  @override
  State<MaPremierePage> createState() => _MaPremierePageState();
}

class _MaPremierePageState extends State<MaPremierePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    PartieGrilleImages(),
    PageRecherche(),
    PageProfil(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: const Text(
          'Vos émissions en streaming',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.search, color: Colors.grey),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.list, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Recherche'),
          BottomNavigationBarItem(
              icon: Icon(Icons.account_circle), label: 'Profil'),
        ],
      ),
    );
  }
}

// ------------------------------------------------------
// GRILLE D’ÉMISSIONS
// ------------------------------------------------------
class PartieGrilleImages extends StatelessWidget {
  const PartieGrilleImages({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ResponsiveGridList(
        desiredItemWidth: 150,
        minSpacing: 10,
        children: const [
          IdentificationStreaming(
            tagStream: 'doc1',
            imageStream: 'assets/images/couleurs.jpg',
            nomStream: 'Documentaires',
            chaineRadio: 'Radio 4',
          ),
          IdentificationStreaming(
            tagStream: 'doc2',
            imageStream: 'assets/images/mode.jpg',
            nomStream: 'Tendances Mode',
            chaineRadio: 'Radio 3',
          ),
          IdentificationStreaming(
            tagStream: 'doc3',
            imageStream: 'assets/images/enquetes.jpg',
            nomStream: 'Enquêtes Criminelles',
            chaineRadio: 'Radio 2',
          ),
          IdentificationStreaming(
            tagStream: 'doc4',
            imageStream: 'assets/images/match.jpg',
            nomStream: 'Match de Foot',
            chaineRadio: 'Radio 1',
          ),
          IdentificationStreaming(
            tagStream: 'doc5',
            imageStream: 'assets/images/meteo.jpg',
            nomStream: 'Stream Météo',
            chaineRadio: 'Radio 5',
          ),
          IdentificationStreaming(
            tagStream: 'doc6',
            imageStream: 'assets/images/news.jpg',
            nomStream: 'Que des news',
            chaineRadio: 'Radio 6',
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------
// WIDGET : CARTE D’UNE ÉMISSION
// ------------------------------------------------------
class IdentificationStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  final String nomStream;
  final String chaineRadio;

  const IdentificationStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.nomStream,
    required this.chaineRadio,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => AlbumStreaming(
              tagStream: tagStream,
              imageStream: imageStream,
              nomStream: nomStream,
              chaineRadio: chaineRadio,
            ),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 4,
              offset: Offset(2, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: tagStream,
                child: Image.asset(
                  imageStream,
                  fit: BoxFit.cover,
                  height: 170,
                  width: double.infinity,
                ),
              ),
              Container(
                color: Colors.white,
                padding: const EdgeInsets.all(6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      nomStream,
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      chaineRadio,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------------
// PAGE DÉTAIL D’UNE ÉMISSION
// ------------------------------------------------------
class AlbumStreaming extends StatelessWidget {
  final String tagStream;
  final String imageStream;
  final String nomStream;
  final String chaineRadio;

  const AlbumStreaming({
    super.key,
    required this.tagStream,
    required this.imageStream,
    required this.nomStream,
    required this.chaineRadio,
  });

  @override
  Widget build(BuildContext context) {
    // ✅ Correction : ajout de la liste "diffusions"
    final List<Map<String, String>> diffusions = [
      {'titre': 'Diffusion 1 -', 'date': 'Date: 12-10 2025'},
      {'titre': 'Diffusion 2 -', 'date': 'Date: 18-10-2025'},
      {'titre': 'Diffusion 3 -','date': 'Date:  22-10-2025'},
      {'titre': 'Diffusion 4 -', 'date': 'Date: 25-10-2025'},
    ];

    return Scaffold(
      body: Column(
        children: [
          Hero(
            tag: tagStream,
            child: Image.asset(
              imageStream,
              fit: BoxFit.cover,
              height: 250,
              width: double.infinity,
            ),
          ),

          Container(
            width: double.infinity,
            color: Colors.deepPurple,
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
              nomStream,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 4),
            Text(
              chaineRadio,
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            ],
            ),
          ),

          Expanded(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: ListView.builder(
                itemCount: diffusions.length,
                itemBuilder: (context, index) {
                  final diffusion = diffusions[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: 8),
                    padding: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                            flex: 3,
                            child: Text(
                              diffusion['titre']!,
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                        ),
                        Expanded(
                            flex: 1,
                            child: Center(
                              child: Icon(Icons.speaker_group, color: Colors.black),
                        ),
                        ),
                        Expanded(
                            flex: 3,
                            child: Text(
                              diffusion['date']!,
                              style: TextStyle(color: Colors.grey[700]),
                              textAlign: TextAlign.right,
                            ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text(
          nomStream,
          style: const TextStyle(color: Colors.white),
        ),
      ),
    );
  }
}

// ------------------------------------------------------
// PAGE RECHERCHE
// ------------------------------------------------------
class PageRecherche extends StatelessWidget {
  const PageRecherche({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Page de recherche',
        style: TextStyle(color: Colors.white, fontSize: 20),
      ),
    );
  }
}

// ------------------------------------------------------
// PAGE PROFIL
// ------------------------------------------------------
class PageProfil extends StatelessWidget {
  const PageProfil({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Page de profil utilisateur',
        style: TextStyle(color: Colors.white, fontSize: 20),
      ),
    );
  }
}
