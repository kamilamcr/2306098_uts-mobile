import 'package:flutter/material.dart';
import 'models/quest_model.dart';

class QuestWidget extends StatelessWidget {

  final QuestModel quest;
  final VoidCallback onTap;

  const QuestWidget({
    super.key,
    required this.quest,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(

      onTap: onTap,

      child: Container(

        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),

        decoration: BoxDecoration(

          color: const Color(0xFF12121A),

          borderRadius: BorderRadius.circular(16),

          border: Border.all(
            color: const Color(0xFF1E3A5F),
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.blue.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),

        child: Row(
          children: [

            Container(
              width: 46,
              height: 46,

              decoration: BoxDecoration(
                color: const Color(0xFF2979FF)
                    .withOpacity(0.12),

                borderRadius:
                    BorderRadius.circular(12),
              ),

              child: Icon(

                quest.isTaken
                    ? Icons.check_circle
                    : Icons.circle_outlined,

                color: const Color(0xFF2979FF),
                size: 28,
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    quest.title,

                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    "Rank: ${quest.rank}",

                    style: const TextStyle(
                      color: Color(0xFF90CAF9),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios,
              size: 18,
              color: Color(0xFF2979FF),
            ),
          ],
        ),
      ),
    );
  }
}