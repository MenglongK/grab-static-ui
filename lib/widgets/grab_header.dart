import 'package:flutter/material.dart';
import '../theme/grab_colors.dart';

class GrabHeader extends StatelessWidget {
  const GrabHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: GrabColors.headerGreen,
      padding: const EdgeInsets.only(left: 12, right: 12, top: 6, bottom: 12),
      child: Row(
        children: [
          // QR Scanner Icon Button
          _buildScannerButton(),
          const SizedBox(width: 10),

          // Search Places Bar
          Expanded(child: _buildSearchBar()),
          const SizedBox(width: 10),

          // GrabRewards "G" Coin
          _buildRewardCoin(),
          const SizedBox(width: 8),

          // User Profile Avatar
          _buildUserAvatar(),
        ],
      ),
    );
  }

  Widget _buildScannerButton() {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: CustomPaint(
            size: const Size(22, 22),
            painter: _ScannerIconPainter(),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(
            Icons.search,
            color: Color(0xFF6E7375),
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'Search places',
              style: TextStyle(
                color: GrabColors.searchHint,
                fontSize: 14.5,
                fontWeight: FontWeight.w400,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRewardCoin() {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          center: Alignment(-0.2, -0.2),
          radius: 0.8,
          colors: [
            Color(0xFFFFDF00),
            Color(0xFFFAB800),
            Color(0xFFF09000),
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: const Text(
        'G',
        style: TextStyle(
          color: Colors.white,
          fontSize: 17,
          fontWeight: FontWeight.w900,
          height: 1.0,
          letterSpacing: -0.5,
        ),
      ),
    );
  }

  Widget _buildUserAvatar() {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withValues(alpha: 0.4), width: 1.2),
      ),
      child: ClipOval(
        child: Image.network(
          'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=200&auto=format&fit=crop&q=80',
          width: 34,
          height: 34,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Image.asset(
              'assets/images/avatar.png',
              width: 34,
              height: 34,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey.shade400,
                  child: const Icon(Icons.person, color: Colors.white, size: 20),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

/// Custom painter for the QR Scanner icon in Grab app
class _ScannerIconPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final w = size.width;
    final h = size.height;
    const corner = 5.0;

    // Top-Left corner
    final pathTL = Path()
      ..moveTo(0, corner)
      ..lineTo(0, 2)
      ..arcToPoint(const Offset(2, 0), radius: const Radius.circular(2))
      ..lineTo(corner, 0);
    canvas.drawPath(pathTL, paint);

    // Top-Right corner
    final pathTR = Path()
      ..moveTo(w - corner, 0)
      ..lineTo(w - 2, 0)
      ..arcToPoint(Offset(w, 2), radius: const Radius.circular(2))
      ..lineTo(w, corner);
    canvas.drawPath(pathTR, paint);

    // Bottom-Left corner
    final pathBL = Path()
      ..moveTo(0, h - corner)
      ..lineTo(0, h - 2)
      ..arcToPoint(Offset(2, h), radius: const Radius.circular(2))
      ..lineTo(corner, h);
    canvas.drawPath(pathBL, paint);

    // Bottom-Right corner
    final pathBR = Path()
      ..moveTo(w - corner, h)
      ..lineTo(w - 2, h)
      ..arcToPoint(Offset(w, h - 2), radius: const Radius.circular(2))
      ..lineTo(w, h - corner);
    canvas.drawPath(pathBR, paint);

    // Center horizontal scanning line
    canvas.drawLine(
      Offset(w * 0.22, h * 0.5),
      Offset(w * 0.78, h * 0.5),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
