import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomePage extends StatelessWidget {
  final String userEmail;
  const HomePage({super.key, required this.userEmail});

  @override
  Widget build(BuildContext context) {
    final FirebaseAuth _auth = FirebaseAuth.instance;

    final List<Map<String, String>> dishes = [
      {"name": "Chicken Rice", "image": "images/chicken.jpeg"},
      {"name": "Beef Burger", "image": "images/burger.jpeg"},
      {"name": "Veg Pizza", "image": "images/pizza.jpeg"},
      {"name": "Pasta Alfredo", "image": "images/dosa.jpeg"},
      {"name": "Grilled Sandwich", "image": "images/sandwich.jpeg"},
      {"name": "Fresh Salad", "image": "images/salad.jpeg"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('⭐️ Starlight Restaurant ⭐️'),
        backgroundColor: Colors.deepPurpleAccent[100],
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await _auth.signOut();
              Navigator.pushReplacementNamed(context, '/login');
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Welcome, $userEmail!',
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Text(
                'Enjoy our delicious dishes!',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),

            // Grid
            Expanded(
              child: GridView.builder(
                itemCount: dishes.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 5,
                  mainAxisSpacing: 5,
                  childAspectRatio: 0.9,
                ),
                itemBuilder: (context, index) {
                  final dish = dishes[index];
                  return GestureDetector(
                    onTap: () {},
                    child: Column(
                      children: [
                        SizedBox(
                          height: 200,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(dish["image"]!, fit: BoxFit.cover),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          dish["name"]!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
