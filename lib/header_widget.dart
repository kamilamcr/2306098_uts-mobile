import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HeaderWidget extends StatelessWidget {

  final String name;
  final String role;
  final String rank;
  final int level;

  const HeaderWidget({
    super.key,
    required this.name,
    required this.role,
    required this.rank,
    required this.level,
  });

  @override
  Widget build(BuildContext context) {

    return Container(

      padding: const EdgeInsets.all(15),

      decoration: BoxDecoration(

        color: const Color(0xFF12121A),

        borderRadius: BorderRadius.circular(18),

        border: Border.all(
          color: const Color(0xFF1E3A5F),
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Row(
        children: [

          Stack(
            children: [

              CircleAvatar(
                radius: 32,

                backgroundImage: const NetworkImage(
                  "https://picsum.photos/seed/picsum/536/354",
                ),
              ),

              Positioned(
                right: 3,
                bottom: 0,

                child: Container(

                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 3,
                  ),

                  decoration: BoxDecoration(
                    color: const Color(0xFF2979FF),
                    borderRadius: BorderRadius.circular(10),
                  ),

                  child: Text(
                    "Lv $level",

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [

                Text(
                  name,

                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  role,

                  style: const TextStyle(
                    color: Color(0xFF90CAF9),
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),

          Container(

            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 10,
            ),

            decoration: BoxDecoration(
              color: const Color(0xFF2979FF)
                  .withOpacity(0.15),

              borderRadius:
                  BorderRadius.circular(14),

              border: Border.all(
                color: const Color(0xFF2979FF),
              ),
            ),

            child: Text(
              rank,

              style: GoogleFonts.bubblegumSans(
                textStyle: const TextStyle(
                  fontSize: 42,
                  color: Color(0xFF2979FF),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}