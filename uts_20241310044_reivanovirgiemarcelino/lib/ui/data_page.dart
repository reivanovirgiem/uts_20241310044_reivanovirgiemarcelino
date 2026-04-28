import 'package:flutter/material.dart';
import 'package:uts_20241310044_reivanovirgiemarcelino/models/game.dart';
import 'package:uts_20241310044_reivanovirgiemarcelino/ui/data_form.dart';
import 'package:uts_20241310044_reivanovirgiemarcelino/ui/data_detail.dart';

class DataPage extends StatefulWidget {
  const DataPage({super.key});

  @override
  State<DataPage> createState() => _DataPageState();
}

class _DataPageState extends State<DataPage> {
  List<Game> games = [
    Game(id: '1', title: 'VALORANT', genre: 'FPS', releaseYear: 2020, platform: 'PC', rating: 4.7),
    Game(id: '2', title: 'Mobile Legends', genre: 'MOBA', releaseYear: 2016, platform: 'Mobile', rating: 4.8),
    Game(id: '3', title: 'Dota 2', genre: 'MOBA', releaseYear: 2013, platform: 'PC', rating: 4.8),
    Game(id: '4', title: 'PUBG Mobile', genre: 'Battle Royale', releaseYear: 2018, platform: 'Mobile', rating: 4.7),
    Game(id: '5', title: 'Genshin Impact', genre: 'RPG', releaseYear: 2020, platform: 'PC/Mobile', rating: 4.8),
    Game(id: '6', title: 'Counter-Strike 2', genre: 'FPS', releaseYear: 2023, platform: 'PC', rating: 4.9),
    Game(id: '7', title: 'Free Fire', genre: 'Battle Royale', releaseYear: 2017, platform: 'Mobile', rating: 4.5),
    Game(id: '8', title: 'Call of Duty Mobile', genre: 'FPS', releaseYear: 2019, platform: 'Mobile', rating: 4.8),
    Game(id: '9', title: 'Elden Ring', genre: 'RPG', releaseYear: 2022, platform: 'Multi', rating: 4.9),
    Game(id: '10', title: 'Honkai Star Rail', genre: 'RPG', releaseYear: 2023, platform: 'Mobile/PC', rating: 4.9),
  ];

  // FUNGSI TAMBAH GAME
  void tambahGame(Game gameBaru) {
    setState(() {
      games.add(gameBaru);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('✅ ${gameBaru.title} berhasil ditambahkan!'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // FUNGSI HAPUS GAME
  void hapusGame(String id) {
    setState(() {
      games.removeWhere((game) => game.id == id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('🗑️ Game berhasil dihapus!'),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🎮 Koleksi Game Favorit', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: games.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.games, size: 80, color: Colors.grey.shade400),
                  const SizedBox(height: 16),
                  Text('Belum ada game', style: TextStyle(color: Colors.grey.shade600)),
                  const SizedBox(height: 8),
                  Text('Tekan tombol + untuk menambah', style: TextStyle(color: Colors.grey.shade500)),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: games.length,
              itemBuilder: (context, index) {
                final game = games[index];
                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: ListTile(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => DataDetail(game: game)),
                      );
                    },
                    leading: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(colors: [Colors.deepPurple, Colors.purple]),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        game.platform.toLowerCase().contains('mobile') ? Icons.phone_android : Icons.computer,
                        color: Colors.white,
                      ),
                    ),
                    title: Text(game.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text('${game.genre} • ${game.releaseYear} • ⭐ ${game.rating}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => hapusGame(game.id),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          // BUKA FORM DAN TUNGGU HASILNYA
          final gameBaru = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const DataForm()),
          );
          
          // KALAU ADA DATA YANG DIKEMBALIKAN, LANGSUNG TAMBAH
          if (gameBaru != null) {
            tambahGame(gameBaru);
          }
        },
        icon: const Icon(Icons.add),
        label: const Text('Tambah Game'),
        backgroundColor: Colors.deepPurple,
      ),
    );
  }
}