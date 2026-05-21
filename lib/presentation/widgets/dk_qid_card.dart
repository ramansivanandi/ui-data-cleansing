import 'package:flutter/material.dart';

class DkQidCard extends StatelessWidget {
  final String side;
  final String name;

  const DkQidCard({
    super.key,
    this.side = 'front',
    this.name = 'AHMED ABDALLA',
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.6,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFEF6E0), Color(0xFFF6E9C6)],
          ),
          border: Border.all(color: const Color(0xFFE8DBB5)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(15),
              blurRadius: 2,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Header
            Positioned(
              top: 10,
              left: 12,
              right: 12,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('State of Qatar',
                          style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1F3A66))),
                      SizedBox(height: 1),
                      Text('ID. Card',
                          style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF1F3A66))),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: const [
                      Text('دولة قطر',
                          style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF9A1B26))),
                      SizedBox(height: 1),
                      Text('بطاقة هوية',
                          style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF9A1B26))),
                    ],
                  ),
                ],
              ),
            ),
            // Emblem
            Positioned(
              top: 8,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [Color(0xFFB98423), Color(0xFF7A5715)],
                    ),
                    border: Border.fromBorderSide(
                        BorderSide(color: Color(0xFF4E370B))),
                  ),
                ),
              ),
            ),
            // Chip
            Positioned(
              left: 14,
              top: 0,
              bottom: 30,
              child: Center(
                child: Container(
                  width: 36,
                  height: 28,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFFC9A95A), Color(0xFF8E7228)],
                    ),
                  ),
                ),
              ),
            ),
            // Portrait area
            Positioned(
              right: 14,
              top: 30,
              bottom: 28,
              child: Container(
                width: 52,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFFC0C0C0), Color(0xFF888888)],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      top: 6,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Container(
                          width: 22,
                          height: 22,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFF7A7A7A),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      left: -6,
                      right: -6,
                      height: 26,
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Color(0xFF6B6B6B),
                          borderRadius:
                              BorderRadius.vertical(top: Radius.circular(26)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Fake field lines
            Positioned(
              left: 14,
              bottom: 32,
              right: 70,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(height: 5, width: 80, color: const Color(0x3F1F3A66),
                      margin: const EdgeInsets.only(bottom: 3)),
                  Container(height: 5, width: 60, color: const Color(0x2E1F3A66),
                      margin: const EdgeInsets.only(bottom: 3)),
                  Container(height: 5, width: 70, color: const Color(0x2E1F3A66)),
                ],
              ),
            ),
            // Name footer
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withAlpha(153),
                  border: Border(
                      top: BorderSide(
                          color: const Color(0xFF1F3A66).withAlpha(38))),
                ),
                child: Row(
                  children: [
                    Text('Name:',
                        style: TextStyle(
                            fontSize: 8.5,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF1F3A66).withAlpha(179))),
                    const SizedBox(width: 8),
                    Text(name,
                        style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1F3A66))),
                  ],
                ),
              ),
            ),
            // Back side overlay
            if (side == 'back')
              Positioned.fill(
                child: Center(
                  child: Transform.rotate(
                    angle: -0.21,
                    child: Text('SPECIMEN',
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 4,
                            color: const Color(0xFFDC2E2E).withAlpha(140))),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
