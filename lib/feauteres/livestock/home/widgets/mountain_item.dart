import 'package:flutter/material.dart';

class MountainItem extends StatelessWidget {
  const MountainItem({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: TopMountainClipper(),
      child: SizedBox(
        height: 240,
        width: double.infinity,
        child: Stack(
          children: [
            Image.asset(
              'assets/images/crops.jpeg',
              fit: BoxFit.cover,
            ),
            Container(
              color: Colors.black45,
            ),
          ],
        ),
      ),
    );
  }
}

/// A simple mountain‐shaped clipper—tweak the points to match your design exactly.
class TopMountainClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    // swapped so slope runs left (deeper) → right (higher)
    final leftBottomY = size.height * 0.90;
    final rightBottomY = size.height * 0.84;

    return Path()
      ..moveTo(0, size.height * 0.20)
      ..lineTo(size.width * 0.15, size.height * 0.10)
      ..lineTo(size.width * 0.30, size.height * 0.18)
      ..lineTo(size.width * 0.45, size.height * 0.05)
      ..lineTo(size.width * 0.60, size.height * 0.15)
      ..lineTo(size.width * 0.75, size.height * 0.08)
      ..lineTo(size.width * 0.90, size.height * 0.18)
      ..lineTo(size.width, size.height * 0.12)
      // now drop to the new right‐bottom (higher up)
      ..lineTo(size.width, rightBottomY)
      // then back to the new left‐bottom (closer to the true bottom)
      ..lineTo(0, leftBottomY)
      ..close();
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> old) => false;
}
