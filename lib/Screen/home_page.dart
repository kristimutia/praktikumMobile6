import 'package:flutter/material.dart';
import 'package:pertemuan6/Widget/Grid.dart';
import 'package:pertemuan6/Widget/List.dart';

class HalamanUtama extends StatelessWidget {
  const HalamanUtama({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        // Background lembut
        backgroundColor: Colors.grey[100],

        appBar: AppBar(
          elevation: 4,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.deepPurple,
                  Colors.purpleAccent,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          title: const Text(
            "Halaman List-List an",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          centerTitle: true,

          bottom: const TabBar(
            labelColor: Colors.white, // warna aktif
            unselectedLabelColor: Colors.white70, // warna tidak aktif
            indicatorColor: Colors.white,
            indicatorWeight: 3,
            tabs: [
              Tab(icon: Icon(Icons.list), text: "Menu List"),
              Tab(icon: Icon(Icons.grid_on), text: "Menu Grid"),
            ],
          ),
        ),

        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.white,
                Colors.deepPurple.shade50,
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: TabBarView(
            children: [
              TampilList(),
              TampilGrid(),
            ],
          ),
        ),
      ),
    );
  }
}
