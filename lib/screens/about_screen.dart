import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Về Ứng Dụng', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 40),
            // Logo Section
            Center(
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: primaryColor.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.auto_awesome_rounded, size: 80, color: primaryColor),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Modern News',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: primaryColor,
                letterSpacing: 1.2,
              ),
            ),
            const Text(
              'Phiên bản 2.0.0 - Giao diện mới',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
            const SizedBox(height: 40),
            
            // Info Cards
            _buildInfoCard(
              context,
              Icons.rocket_launch_rounded,
              'Sứ mệnh',
              'Mang đến trải nghiệm đọc tin tức nhanh chóng, mượt mà và hiện đại nhất cho người dùng.',
            ),
            _buildInfoCard(
              context,
              Icons.palette_rounded,
              'Thiết kế',
              'Sử dụng ngôn ngữ thiết kế Material 3 với các thành phần bo góc, đổ bóng nhẹ nhàng và màu sắc tinh tế.',
            ),
            _buildInfoCard(
              context,
              Icons.code_rounded,
              'Công nghệ',
              'Phát triển trên nền tảng Flutter mạnh mẽ, đảm bảo hiệu suất tối ưu trên cả Android và iOS.',
            ),
            
            const SizedBox(height: 40),
            const Divider(indent: 50, endIndent: 50),
            const SizedBox(height: 20),
            const Text(
              'Phát triển bởi',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            const Text(
              'Trần Quốc Đạt',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            Text(
              '20222016@euat.edu.vn',
              style: TextStyle(color: primaryColor, decoration: TextDecoration.underline),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(BuildContext context, IconData icon, String title, String content) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 4),
                Text(
                  content,
                  style: TextStyle(color: Colors.grey[600], height: 1.5, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
