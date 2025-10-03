import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class HomeShimmer extends StatelessWidget {
  const HomeShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Row(
          children: [
            Expanded(child: _buildBox(height: 50)),
            const SizedBox(width: 16),
            _buildCircle(size: 40),
            const SizedBox(width: 16),
            Expanded(child: _buildBox(height: 50)),
          ],
        ),
        const SizedBox(height: 20),

        _buildBox(height: 55, radius: 16),
        const SizedBox(height: 20),

        _buildBox(height: 50, radius: 16),
        const SizedBox(height: 20),

        _buildBox(height: 150, radius: 24),
      ],
    );
  }

  Widget _buildBox({double height = 20, double radius = 8}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
    );
  }

  Widget _buildCircle({double size = 30}) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
        ),
      ),
    );
  }
}
