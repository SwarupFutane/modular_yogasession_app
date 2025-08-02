import 'package:flutter/material.dart';

class SessionCard extends StatelessWidget {
  final String sessionPath;
  final VoidCallback onTap;

  const SessionCard({
    super.key,
    required this.sessionPath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              colors: [Colors.white, Color(0xFFF8F9FA)],
            ),
          ),
          child: Row(
            children: [
              _buildIcon(),
              const SizedBox(width: 16),
              _buildContent(),
              const Icon(
                Icons.arrow_forward_ios,
                color: Color(0xFF636E72),
                size: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIcon() {
    return Container(
      width: 60,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xFF6A4C93).withOpacity(0.1),
      ),
      child: const Icon(
        Icons.self_improvement,
        color: Color(0xFF6A4C93),
        size: 30,
      ),
    );
  }

  Widget _buildContent() {
    return const Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Cat-Cow Flow',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2D3436),
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Spinal Mobility • 4 rounds',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF636E72),
            ),
          ),
        ],
      ),
    );
  }
}