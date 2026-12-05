import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';

// 1. Mô hình dữ liệu Bài viết (OOP + Factory JSON)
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

// 2. Quản lý danh sách bài viết Đã lưu bằng Provider
class BookmarkProvider extends ChangeNotifier {
  final List<BaiViet> _daLuu = [];

  List<BaiViet> get daLuu => _daLuu;

  bool kiemTraDaLuu(int id) => _daLuu.any((bv) => bv.id == id);

  void toggleLuu(BaiViet baiViet) {
    if (kiemTraDaLuu(baiViet.id)) {
      _daLuu.removeWhere((bv) => bv.id == baiViet.id);
    } else {
      _daLuu.add(baiViet);
    }
    notifyListeners();
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => BookmarkProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ung dung Tin Tuc - Lab 10',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const TrangChuTinTuc(),
    );
  }
}

// 3. Màn hình 1: Bảng tin từ REST API
class TrangChuTinTuc extends StatefulWidget {
  const TrangChuTinTuc({super.key});

  @override
  State<TrangChuTinTuc> createState() => _TrangChuTinTucState();
}

class _TrangChuTinTucState extends State<TrangChuTinTuc> {
  late Future<List<BaiViet>> _futureTinTuc;

  @override
  void initState() {
    super.initState();
    _futureTinTuc = taiTinTuc();
  }

  Future<List<BaiViet>> taiTinTuc() async {
    final url = Uri.parse('https://jsonplaceholder.typicode.com/posts?_limit=20');
    final res = await http.get(url);
    if (res.statusCode == 200) {
      final List<dynamic> list = jsonDecode(res.body);
      return list.map((e) => BaiViet.fromJson(e)).toList();
    }
    throw Exception('Khong the tai du lieu (${res.statusCode})');
  }

  @override
  Widget build(BuildContext context) {
    final bookmark = context.watch<BookmarkProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bang Tin Tong Hop'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Tai lai',
            onPressed: () => setState(() => _futureTinTuc = taiTinTuc()),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ActionChip(
              avatar: const Icon(Icons.bookmark, size: 18),
              label: Text('Da luu (${bookmark.daLuu.length})'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ManHinhDaLuu()),
                );
              },
            ),
          ),
        ],
      ),
      body: FutureBuilder<List<BaiViet>>(
        future: _futureTinTuc,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('Loi: ${snapshot.error}'),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () => setState(() => _futureTinTuc = taiTinTuc()),
                    child: const Text('Thu lai'),
                  ),
                ],
              ),
            );
          }

          final ds = snapshot.data ?? [];
          return ListView.builder(
            padding: const EdgeInsets.all(8),
            itemCount: ds.length,
            itemBuilder: (context, index) {
              final bv = ds[index];
              final daLuu = bookmark.kiemTraDaLuu(bv.id);

              return Card(
                margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
                child: ListTile(
                  leading: CircleAvatar(child: Text('${bv.id}')),
                  title: Text(
                    bv.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    bv.body,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: IconButton(
                    icon: Icon(
                      daLuu ? Icons.bookmark : Icons.bookmark_border,
                      color: daLuu ? Colors.indigo : null,
                    ),
                    onPressed: () => context.read<BookmarkProvider>().toggleLuu(bv),
                  ),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ManHinhChiTiet(baiViet: bv),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// 4. Màn hình 2: Chi tiết bài viết
class ManHinhChiTiet extends StatelessWidget {
  final BaiViet baiViet;
  const ManHinhChiTiet({super.key, required this.baiViet});

  @override
  Widget build(BuildContext context) {
    final bookmark = context.watch<BookmarkProvider>();
    final daLuu = bookmark.kiemTraDaLuu(baiViet.id);

    return Scaffold(
      appBar: AppBar(
        title: Text('Bai viet #${baiViet.id}'),
        actions: [
          IconButton(
            icon: Icon(daLuu ? Icons.bookmark : Icons.bookmark_border),
            onPressed: () => context.read<BookmarkProvider>().toggleLuu(baiViet),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              baiViet.title.toUpperCase(),
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Divider(height: 24),
            Text(
              baiViet.body,
              style: const TextStyle(fontSize: 16, height: 1.6),
            ),
          ],
        ),
      ),
    );
  }
}

// 5. Màn hình 3: Danh sách bài viết đã lưu
class ManHinhDaLuu extends StatelessWidget {
  const ManHinhDaLuu({super.key});

  @override
  Widget build(BuildContext context) {
    final dsDaLuu = context.watch<BookmarkProvider>().daLuu;

    return Scaffold(
      appBar: AppBar(title: Text('Danh sach da luu (${dsDaLuu.length})')),
      body: dsDaLuu.isEmpty
          ? const Center(child: Text('Ban chua luu bai viet nao.'))
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: dsDaLuu.length,
              itemBuilder: (context, index) {
                final bv = dsDaLuu[index];
                return Card(
                  child: ListTile(
                    title: Text(
                      bv.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(bv.body, maxLines: 2, overflow: TextOverflow.ellipsis),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () => context.read<BookmarkProvider>().toggleLuu(bv),
                    ),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ManHinhChiTiet(baiViet: bv),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
