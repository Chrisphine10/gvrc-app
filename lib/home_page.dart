import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme_provider.dart';
// Assuming Page2 and Page3 are defined in page2.dart and page3.dart

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: themeProvider.themeMode == ThemeMode.dark
              ? [Colors.blueGrey[800]!, Colors.blueGrey[900]!]
              : [Colors.teal[200]!, Colors.teal[400]!],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text(
            'Gaming Hub',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: themeProvider.themeMode == ThemeMode.dark ? Colors.white70 : Colors.black87,
            ),
          ),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0,
          actions: [
            IconButton(
              icon: Icon(themeProvider.themeMode == ThemeMode.dark ? Icons.light_mode : Icons.dark_mode),
              onPressed: () {
                themeProvider.toggleTheme();
              },
              color: themeProvider.themeMode == ThemeMode.dark ? Colors.white70 : Colors.black87,
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  SizedBox(height: 20),
                  Text(
                    'Featured Games',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: themeProvider.themeMode == ThemeMode.dark ? Colors.white : Colors.black,
                    ),
                  ),
                  SizedBox(height: 20),
                  _buildGameCard(
                    context,
                    title: 'Period Calendar',
                    imagePath: 'assets/images/placeholder_icon_1.png',
                    onTap: () {
                      // TODO: Navigate to Period Calendar game
                    },
                  ),
                  _buildGameCard(
                    context,
                    title: 'Tetris',
                    imagePath: 'assets/images/placeholder_icon_2.png',
                    onTap: () {
                      // TODO: Navigate to Tetris game
                    },
                  ),
                  _buildGameCard(
                    context,
                    title: 'Bounce',
                    imagePath: 'assets/images/placeholder_icon_3.png',
                    onTap: () {
                      // TODO: Navigate to Bounce game
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildGameCard(BuildContext context, {required String title, required String imagePath, required VoidCallback onTap}) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ListTile(
 leading: Image.asset(imagePath, width: 40, height: 40),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        trailing: Icon(Icons.arrow_forward_ios, color: Colors.grey[600]),
        onTap: onTap,
      ),
    );
  }
}