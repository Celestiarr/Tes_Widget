import 'package:flutter/material.dart';
import 'register_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flutter"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const RegisterPage()),
              );
            },
            icon: const Icon(Icons.person_add, color: Colors.white),
            label: const Text(
              "Register",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Center(
              child: Text(
                'mulai pratikum',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.blue,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
            Container(
              width: 200.0,
              height: 100.0,
              color: Colors.orange,
              alignment: Alignment.center,
              child: const Text(
                'Ini didalam Container',
                style: TextStyle(color: Colors.white, fontSize: 18.0),
              ),
            ),

            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.star, color: Colors.amber, size: 30.0),
                Text('Bintang 1', style: TextStyle(fontSize: 20.0)),
                SizedBox(height: 20.0),
                Icon(Icons.star_half, size: 50.0, color: Colors.amber),
                Text('Bintang 2', style: TextStyle(fontSize: 20.0)),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                Icon(Icons.home, color: Colors.blue, size: 40.0),
                Icon(Icons.search, color: Colors.green, size: 40.0),
                Icon(Icons.settings, color: Colors.grey, size: 40.0),
              ],
            ),
            Container(
              padding: const EdgeInsets.all(16.0),
              color: Colors.lightBlue[50],
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'menu pilihan',
                    style: TextStyle(color: Colors.white, fontSize: 18.0),
                  ),
                  const SizedBox(height: 20.0),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      Icon(Icons.coffee, color: Colors.brown, size: 40.0),
                      Icon(Icons.fastfood, color: Colors.orange, size: 40.0),
                      Icon(Icons.local_pizza, color: Colors.red, size: 40.0),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(
                  'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
                  width: 200.0,
                  height: 200.0,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 10.0),
                const Text(
                  'Gambar dari internet',
                  style: TextStyle(fontSize: 18.0),
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'silahkan klik tombol dibawah',
                  style: TextStyle(fontSize: 18.0),
                ),
                const SizedBox(height: 20.0),
                ElevatedButton(
                  onPressed: () {
                    debugPrint('tombol berhasil di klik');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30.0,
                      vertical: 15.0,
                    ),
                  ),
                  child: const Text(
                    'Klik Saya',
                    style: TextStyle(color: Colors.white, fontSize: 16.0),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}