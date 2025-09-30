import 'package:flutter/material.dart';
import 'package:latihan_kuis/data/game_store_data.dart';
import 'package:latihan_kuis/pages/detail_pages.dart';
import 'package:latihan_kuis/pages/login_page.dart';
import 'package:latihan_kuis/pages/profile_pages.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePages extends StatelessWidget {
  final String username;
  const HomePages({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("HomePage"),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return LoginPage();
                  },
                ),
                (route) => false,
              );
            },
            icon: Icon(Icons.person),
          ),
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return ProfilePages();
                  },
                ),
              );
            },
            icon: Icon(Icons.logout_outlined, color: Colors.red),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text("Halo $username", style: TextStyle(fontSize: 25)),
            Expanded(
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                ),
                itemBuilder: (context, index) {
                  return _gameStore(context, index);
                },
                itemCount: gameList.length,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _gameStore(BuildContext context, int index) {
    final game = gameList[index];

    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => DetailPage(game: game)),
        );
      },
      child: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.lightBlueAccent,
          border: Border.all(width: 2),
        ),
        child: Column(
          children: [
            Expanded(
              child: Image.network(game.imageUrls[0], fit: BoxFit.cover),
            ),
            SizedBox(height: 4),
            Text(game.name, style: GoogleFonts.montserrat(fontSize: 12)),
            Text(
              "Review: ${game.reviewAverage}",
              style: GoogleFonts.montserrat(fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}
