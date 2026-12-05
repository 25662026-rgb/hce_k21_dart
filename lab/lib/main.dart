import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// 1. Mô hình dữ liệu Bài viết (Post) ánh xạ từ JSON
class BaiViet {
  final int id;
  final String title;
  final String body;

  BaiViet({required this.id, required this.title, required this.body});

  factory BaiViet.fromJson(Map<String, dynamic> json) {
    return BaiViet(
      id: json['id'] as int,
      title: json['title'] as String,
      body: json['body'] as String,
    );
  }
}

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'REST API - Lab 9',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const TrangDanhSachBaiViet(),
    );
  }
}

class TrangDanhSachBaiViet extends StatefulWidget {
  const TrangDanhSachBaiViet({super.key});

  @override
  State<TrangDanhSachBaiViet> createState() => _TrangDanhSachBaiVietState();
}

class _TrangDanhSachBaiVietState extends State<TrangDanhSachBaiViet> {
  late Future<List<BaiViet>> _futureBaiViet;

  @override
  void initState() {
    super.initState();
    _futureBaiViet = taiDanhSachBaiViet();
  }

  // 2. Hàm gọi REST API bất đồng bộ bằng gói http
  Future<List<BaiViet>> taiDanhSachBaiViet() async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts?_limit=15');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> duLieuJson = jsonDecode(response.body);
      return duLieuJson.map((item) => BaiViet.fromJson(item)).toList();
    } else {
      throw Exception('Loi may chu: ${response.statusCode}');
    }
  }

  void _taiLai() {
    setState(() {
      _futureBaiViet = taiDanhSachBaiViet();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tin tuc tu API (Lab 9)'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Tai lai du lieu',
            onPressed: _taiLai,
          ),
        ],
      ),
      // 3. FutureBuilder tự động xử lý 3 trạng thái: Đang tải / Lỗi / Có dữ liệu
      body: FutureBuilder<List<BaiViet>>(
        future: _futureBaiViet,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Khong the tai du lieu:\n${snapshot.error}', textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  ElevatedButton(onPressed: _taiLai, child: const Text('Thu lai')),
                ],
              ),
            );
          }

          final dsBaiViet = snapshot.data ?? [];
          return ListView.separated(
            itemCount: dsBaiViet.length,
            separatorBuilder: (_, __) => const Divider(height: 1),
            itemBuilder: (context, index) {
              final bv = dsBaiViet[index];
              return ListTile(
                leading: CircleAvatar(child: Text('${bv.id}')),
                title: Text(
                  bv.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  bv.body,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              );
            },
          );
        },
      ),
    );
  }
}