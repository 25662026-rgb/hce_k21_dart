import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo App - Lab 7',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const TrangTodo(),
    );
  }
}

// Bước 1: Mô hình dữ liệu công việc
class CongViec {
  String tieuDe;
  bool hoanThanh;
  CongViec(this.tieuDe, {this.hoanThanh = false});
}

// Bước 2 & 3: Khung StatefulWidget và danh sách công việc
class TrangTodo extends StatefulWidget {
  const TrangTodo({super.key});

  @override
  State<TrangTodo> createState() => _TrangTodoState();
}

class _TrangTodoState extends State<TrangTodo> {
  final List<CongViec> _dsCongViec = [
    CongViec('Hoc Dart co ban'),
    CongViec('Hoc Flutter widget'),
  ];
  final TextEditingController _controller = TextEditingController();

  void _themCongViec() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      _dsCongViec.add(CongViec(_controller.text.trim()));
      _controller.clear();
    });
  }

  void _toggleHoanThanh(int index) {
    setState(() {
      _dsCongViec[index].hoanThanh = !_dsCongViec[index].hoanThanh;
    });
  }

  void _xoaCongViec(int index) {
    setState(() => _dsCongViec.removeAt(index));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Danh sach cong viec')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Nhap cong viec moi...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _themCongViec,
                  child: const Text('Them'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _dsCongViec.length,
              itemBuilder: (context, index) {
                final cv = _dsCongViec[index];
                return ListTile(
                  leading: Checkbox(
                    value: cv.hoanThanh,
                    onChanged: (_) => _toggleHoanThanh(index),
                  ),
                  title: Text(
                    cv.tieuDe,
                    style: TextStyle(
                      decoration: cv.hoanThanh
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      color: cv.hoanThanh ? Colors.grey : Colors.black,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _xoaCongViec(index),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}