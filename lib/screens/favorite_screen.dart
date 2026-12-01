import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wisata_candi/data/candi_data.dart';
import 'package:wisata_candi/models/candi.dart';
import 'package:wisata_candi/screens/detail_screen.dart';

class FavoriteScreen extends StatefulWidget {
  const FavoriteScreen({super.key});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  bool _isSignedIn = false;
  List<Candi> _favoriteCandis = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final bool signedIn = prefs.getBool('isSignedIn') ?? false;
    final List<Candi> favorites = candiList
        .where((candi) =>
            prefs.getBool('favorite_${candi.name}') ?? false)
        .toList();
    setState(() {
      _isSignedIn = signedIn;
      _favoriteCandis = favorites;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Candi Favorit')),
      body: !_isSignedIn
          ? Center(
              child: ElevatedButton(
                onPressed: () =>
                  Navigator.pushNamed(context, '/signin'),
                child: const Text('Sign In untuk melihat favorite'),
              ),
          )
        : _favoriteCandis.isEmpty
          ? const Center(child: Text('Belum ada candi favorit'))
          : ListView.builder(
              itemCount: _favoriteCandis.length,
              itemBuilder: (context, index) {
                final candi = _favoriteCandis[index];
                return InkWell(
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => 
                          DetailScreen(modelCandi: candi),
                      ),
                    );
                    _loadFavorites();
                  },
                  child: Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            width: 100,
                            height: 100,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(
                                candi.imageAsset,
                                fit: BoxFit.cover,
                              ),
                            ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            candi.name,
                            style: const TextStyle(
                              fontSize: 16, 
                              fontWeight: FontWeight.bold,
                          ),
                          ),
                          const SizedBox(height: 4),
                          Text(candi.location),
                        ],
                      ),
                    ),
                        ],
                      ),
                  ),
                );
                  },
                ),
    );
  }
}