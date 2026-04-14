import 'package:flutter/material.dart';
// Gọi file màn hình từ thư mục screens vào đây
import 'screens/man_hinh_cau_hinh.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Tắt cái mác Debug góc phải
      title: 'Cấu hình Game',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const ManHinhCauHinh(), // Trỏ thẳng đến màn hình cấu hình
    );
  }
}