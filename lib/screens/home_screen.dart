import 'package:flutter/material.dart';
import 'package:wisata_candi/data/candi_data.dart';
import 'package:wisata_candi/models/candi.dart';
import 'package:wisata_candi/widgets/item_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // TODO: 1. Buat appBar berjudul Wisata Candi
      appBar: AppBar(title: const Text('Wisata Candi')),
      // TODO: 2. Buat body dengan Gridview.builder
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        padding : const EdgeInsets.all(8),
        itemCount: candiList.length,
        itemBuilder: (contet, index) {
          Candi candi =candiList[index];
          // TODO: 3. Kembalikan ItemCard dari itemBuilder
           return ItemCard(candi: candi);
       },
      ),
    );
  }
}