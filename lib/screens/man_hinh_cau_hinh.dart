import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ManHinhCauHinh extends StatefulWidget {
  const ManHinhCauHinh({super.key});

  @override
  State<ManHinhCauHinh> createState() => _ManHinhCauHinhState();
}

class _ManHinhCauHinhState extends State<ManHinhCauHinh> {
  // Các biến trạng thái
  bool _amThanh = false;
  int _diemCaoNhat = 3500;
  bool _tuDongLuu = false;
  double _volume = 50.0;

  @override
  void initState() {
    super.initState();
    _taiDuLieuCauHinh();
  }

  // Đọc dữ liệu từ bộ nhớ
  Future<void> _taiDuLieuCauHinh() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _amThanh = prefs.getBool('am_thanh') ?? true;
      _tuDongLuu = prefs.getBool('tu_dong_luu') ?? true;
      _volume = prefs.getDouble('volume') ?? 50.0;
    });
  }

  // Ghi dữ liệu xuống bộ nhớ
  Future<void> _luuDuLieuCauHinh() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('am_thanh', _amThanh);
    await prefs.setBool('tu_dong_luu', _tuDongLuu);
    await prefs.setDouble('volume', _volume);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cấu hình game đố vui', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Dòng 1: Âm thanh
            Row(
              children: [
                const SizedBox(width: 150, child: Text('Âm thanh', style: TextStyle(fontSize: 16))),
                Checkbox(
                  value: _amThanh,
                  onChanged: (bool? value) {
                    setState(() => _amThanh = value ?? false);
                    _luuDuLieuCauHinh();
                  },
                ),
                Text(_amThanh ? 'Bật' : 'Tắt'),
              ],
            ),
            const SizedBox(height: 16),

            // Dòng 2: Điểm cao nhất
            Row(
              children: [
                const SizedBox(width: 150, child: Text('Điểm cao nhất', style: TextStyle(fontSize: 16))),
                Padding(
                  padding: const EdgeInsets.only(left: 12.0),
                  child: Text(_diemCaoNhat.toString(), style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Dòng 3: Tự động lưu game
            Row(
              children: [
                const SizedBox(width: 150, child: Text('Tự động lưu game', style: TextStyle(fontSize: 16))),
                Checkbox(
                  value: _tuDongLuu,
                  onChanged: (bool? value) {
                    setState(() => _tuDongLuu = value ?? false);
                    _luuDuLieuCauHinh();
                  },
                ),
                Text(_tuDongLuu ? 'Bật' : 'Tắt'),
              ],
            ),
            const SizedBox(height: 32),

            // Dòng 4 & 5: Volume Slider
            const Text('Volume', style: TextStyle(fontSize: 16)),
            Slider(
              value: _volume,
              min: 0,
              max: 100,
              divisions: 100,
              label: _volume.round().toString(),
              activeColor: Colors.black87,
              inactiveColor: Colors.black26,
              onChanged: (double value) {
                setState(() => _volume = value);
              },
              onChangeEnd: (double value) {
                _luuDuLieuCauHinh(); // Tối ưu: Chỉ lưu khi đã buông tay khỏi thanh kéo
              },
            ),
          ],
        ),
      ),
    );
  }
}