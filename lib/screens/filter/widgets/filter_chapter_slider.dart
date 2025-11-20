import 'package:flutter/material.dart';

class FilterChapterSlider extends StatefulWidget {
  const FilterChapterSlider({super.key});

  @override
  State<FilterChapterSlider> createState() => _FilterChapterSliderState();
}

class _FilterChapterSliderState extends State<FilterChapterSlider> {
  double _currentValue = 50;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Capitulos",
          style: TextStyle(
            fontSize: 16,
            color: Color(0xFF1A237E),
            fontWeight: FontWeight.w400,
          ),
        ),
        const SizedBox(height: 30), // Space for the bubble
        Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            // Custom Slider
            SliderTheme(
              data: SliderTheme.of(context).copyWith(
                activeTrackColor: const Color(0xFFE1BEE7), // Light purple
                inactiveTrackColor: const Color(0xFFE1BEE7).withOpacity(0.3),
                thumbColor: const Color(0xFFFF4081), // Pink
                overlayColor: const Color(0xFFFF4081).withOpacity(0.2),
                trackHeight: 4,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
              ),
              child: Slider(
                value: _currentValue,
                min: 0,
                max: 100,
                onChanged: (value) {
                  setState(() {
                    _currentValue = value;
                  });
                },
              ),
            ),
            // Value Bubble
            Positioned(
              left:
                  (_currentValue / 100) *
                      (MediaQuery.of(context).size.width - 64) -
                  10, // Approximate position
              top: -35,
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: const BoxDecoration(
                  color: Color(0xFFFF4081), // Pink
                  shape: BoxShape.circle,
                ),
                child: Text(
                  _currentValue.toInt().toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            // Custom Triangle for Bubble
            Positioned(
              left:
                  (_currentValue / 100) *
                      (MediaQuery.of(context).size.width - 64) +
                  2, // Approximate position
              top: -10,
              child: CustomPaint(
                size: const Size(10, 10),
                painter: TrianglePainter(),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("0", style: TextStyle(color: Colors.blue)),
              Text("100", style: TextStyle(color: Colors.blue)),
            ],
          ),
        ),
      ],
    );
  }
}

class TrianglePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFFF4081)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(size.width / 2, size.height);
    path.lineTo(size.width, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
