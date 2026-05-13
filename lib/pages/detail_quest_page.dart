import 'package:flutter/material.dart';
import '../models/quest_model.dart';

class DetailQuestPage extends StatefulWidget {

  final QuestModel quest;

  const DetailQuestPage({
    super.key,
    required this.quest,
  });

  @override
  State<DetailQuestPage> createState() =>
      _DetailQuestPageState();
}

class _DetailQuestPageState
    extends State<DetailQuestPage> {

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFF0A0A0F),

      appBar: AppBar(

        elevation: 0,
        backgroundColor: const Color(0xFF12121A),

        leading: const Icon(
          Icons.shield,
          color: Color(0xFF2979FF),
        ),

        title: const Text(
          "Detail Quest",

          style: TextStyle(
            color: Color(0xFF2979FF),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            ClipRRect(
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),

              child: Image.network(
                widget.quest.image,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(18),

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    widget.quest.title,

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 18),

                  Container(

                    padding: const EdgeInsets.all(14),

                    decoration: BoxDecoration(
                      color: const Color(0xFF12121A),

                      borderRadius:
                          BorderRadius.circular(16),

                      border: Border.all(
                        color: const Color(0xFF1E3A5F),
                      ),
                    ),

                    child: Column(
                      children: [

                        Row(
                          children: [

                            const Icon(
                              Icons.workspace_premium,
                              color: Color(0xFF2979FF),
                            ),

                            const SizedBox(width: 10),

                            Text(
                              "Rank : ${widget.quest.rank}",

                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        Row(
                          children: [

                            const Icon(
                              Icons.monetization_on,
                              color: Color(0xFF2979FF),
                            ),

                            const SizedBox(width: 10),

                            Text(
                              "Reward : ${widget.quest.reward}",

                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  const Text(
                    "Quest Description",

                    style: TextStyle(
                      color: Color(0xFF2979FF),
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    widget.quest.desc,

                    style: const TextStyle(
                      color: Colors.white70,
                      height: 1.5,
                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(height: 36),

                  SizedBox(
                    width: double.infinity,
                    height: 54,

                    child: ElevatedButton(

                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color(0xFF2979FF),

                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(14),
                        ),
                      ),

                      onPressed: () {

                        setState(() {
                          widget.quest.isTaken = true;
                        });

                        Navigator.pop(context);
                      },

                      child: Text(

                        widget.quest.isTaken
                            ? "Quest Taken"
                            : "Ambil Quest",

                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}