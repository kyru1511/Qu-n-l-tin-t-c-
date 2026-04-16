import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('About News App'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.blue,
              child: Icon(Icons.newspaper, size: 50, color: Colors.white),
            ),
            SizedBox(height: 20),
            Text(
              'Quản Lý Tin Tức Cá Nhân',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              'Version 1.0.0',
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 30),
            Text(
              'Ứng dụng này giúp bạn cập nhật những tin tức mới nhất từ các nguồn tin cậy. Bạn có thể tìm kiếm, đọc chi tiết và lưu lại những bài báo yêu thích của mình.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            Spacer(),
            Text(
              'Phát triển bởi: 20222016@euat.edu.vn',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
