import 'package:flutter/material.dart';
import 'dart:collection';

import 'chip_widget.dart';
import 'header_widget.dart';
import 'pages/login_page.dart';
import 'quest.widget.dart';

import 'data/quest_data.dart';
import 'pages/detail_quest_page.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "uts_kamilaeni_2306098",
      initialRoute: "/",

      onGenerateRoute: (settings) {

        // LOGIN PAGE
        if (settings.name == "/") {
          return MaterialPageRoute(
            builder: (context) => const LoginPage(),
          );
        }

        // HOME PAGE
        if (settings.name == "/home") {
          final args = Map<String, dynamic>.from(
            settings.arguments as Map,
          );

          return MaterialPageRoute(
            builder: (context) => HomePage(userData: args),
          );
        }

        return null;
      },
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return HomePage(userData: HashMap());
  }
}

class HomePage extends StatefulWidget {
  final Map<String, dynamic> userData;

  const HomePage({
    super.key,
    required this.userData,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  Widget build(BuildContext context) {

    final String name = widget.userData["name"] ?? "";
    final String role = widget.userData["job"] ?? "";
    final String rank = widget.userData["rank"] ?? "";
    final int level = int.tryParse(widget.userData["level"] ?? "0") ?? 0;

    return Scaffold(

      backgroundColor: const Color.fromARGB(255, 241, 241, 241), // ← DIPERBAIKI

      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color.fromARGB(255, 255, 255, 255),

        title: const Text(
          "Adventure Guild",
          style: TextStyle(
            color: Color(0xFF2979FF),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(12),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            HeaderWidget(
              name: name,
              role: role,
              level: level,
              rank: rank,
            ),

            const SizedBox(height: 8),

            Row(
              children: [

                Expanded(
                  child: ChipWidget(
                    icon: Icons.favorite,
                    label: "HP",
                    value: 999,
                    backgroundColor: Colors.white,
                    borderColor: const Color(0xFF2979FF),
                  ),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: ChipWidget(
                    icon: Icons.shield,
                    label: "DEF",
                    value: 100,
                    backgroundColor: Colors.white,
                    borderColor: const Color(0xFF2979FF),
                  ),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: ChipWidget(
                    icon: Icons.water_drop,
                    label: "DMG",
                    value: 999,
                    backgroundColor: Colors.white,
                    borderColor: const Color(0xFF2979FF),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              "Quest List",
              style: TextStyle(
                color: Colors.black87,  // ← DISESUAIKAN karena background putih
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Expanded(
              child: ListView.builder(
                itemCount: questList.length,
                itemBuilder: (context, index) {
                  final quest = questList[index];
                  return QuestWidget(
                    quest: quest,
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => DetailQuestPage(quest: quest),
                        ),
                      );
                      setState(() {});
                    },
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