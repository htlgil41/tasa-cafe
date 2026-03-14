import 'package:flutter/material.dart';

class CardMoneyInfo extends StatelessWidget {
  const CardMoneyInfo({super.key, required this.bolivar});

  final double bolivar;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      height: 210,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          colors: [Color(0xFF1e3a8a), Color(0xFF1e1b4b)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(75, 30, 27, 75),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -20,
            top: -20,
            child: CircleAvatar(
              radius: 60,
              backgroundColor: const Color.fromARGB(48, 255, 255, 255),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: InfoDolar(bolivar: bolivar),
          ),
        ],
      ),
    );
  }
}

class InfoDolar extends StatelessWidget {
  const InfoDolar({super.key, required this.bolivar});

  final double bolivar;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Color.fromARGB(98, 255, 255, 255),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.auto_graph_rounded,
                    color: Colors.greenAccent,
                    size: 16,
                  ),
                  SizedBox(width: 8),
                  Text(
                    "Balance Estimado",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.info_outline, color: Colors.white38, size: 20),
          ],
        ),
        const Spacer(),
        Text(
          "$bolivar Bs",
          style: const TextStyle(
            color: Colors.white,
            fontSize: 36, // Más impacto
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          children: [
            Text(
              "≈ 1,00 USD",
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.w400,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.trending_up, color: Colors.greenAccent, size: 18),
          ],
        ),
      ],
    );
  }
}
