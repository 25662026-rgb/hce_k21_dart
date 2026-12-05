import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// 1. Mô hình dữ liệu công việc
class CongViec {
  String tieuDe;
  bool hoanThanh;
  CongViec(this.tieuDe, {this.hoanThanh = false});
}

// 2. Lớp quản lý trạng thái tập trung bằng ChangeNotifier
class TodoProvider extends ChangeNotifier {
  final List<CongViec> _ds = [
    CongViec('Hoc quan ly trang thai Provider'),
    CongViec('Thuc hanh chuyen man hinh Navigator'),
  ];

  List<CongViec> get ds => _ds;
  int get soHoanThanh => _ds.where((e) => e.hoanThanh).length;

  void them(String tieuDe) {
    if (tieuDe.trim().isEmpty) return;
    _ds.add(CongViec(tieuDe.trim()));
    notifyListeners();
  }

  void toggle(int index) {
    _ds[index].hoanThanh = !_ds[index].hoanThanh;
    notifyListeners();
  }

  void xoa(int index) {
    _ds.removeAt(index);
    notifyListeners();
  }
}

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => TodoProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Todo Provider - Lab 8',
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: const TrangChinhTodo(),
    );
  }
}

// 3. Màn hình chính hiển thị danh sách và thống kê số lượng hoàn thành
class TrangChinhTodo extends StatelessWidget {
  const TrangChinhTodo({super.key});

  @override
  Widget build(BuildContext context) {
    final todo = context.watch<TodoProvider>();

    return Scaffold(
      appBar: AppBar(
        title: Text('Cong viec (${todo.soHoanThanh}/${todo.ds.length})'),
      ),
      body: todo.ds.isEmpty
          ? const Center(child: Text('Chua co cong viec nao. Bam dau + de them!'))
          : ListView.builder(
              itemCount: todo.ds.length,
              itemBuilder: (context, index) {
                final cv = todo.ds[index];
                return ListTile(
                  leading: Checkbox(
                    value: cv.hoanThanh,
                    onChanged: (_) => context.read<TodoProvider>().toggle(index),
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
                    onPressed: () => context.read<TodoProvider>().xoa(index),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Chuyển sang màn hình Thêm công việc bằng Navigator.push
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ManHinhThemCongViec()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}

// 4. Màn hình thứ hai để nhập công việc mới
class ManHinhThemCongViec extends StatefulWidget {
  const ManHinhThemCongViec({super.key});

  @override
  State<ManHinhThemCongViec> createState() => _ManHinhThemCongViecState();
}

class _ManHinhThemCongViecState extends State<ManHinhThemCongViec> {
  final TextEditingController _controller = TextEditingController();

  void _luuVaQuayLai() {
    if (_controller.text.trim().isEmpty) return;
    context.read<TodoProvider>().them(_controller.text);
    Navigator.pop(context); // Quay lại màn hình chính
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Them cong viec moi')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              autofocus: true,
              decoration: const InputDecoration(
                labelText: 'Ten cong viec',
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _luuVaQuayLai(),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _luuVaQuayLai,
                icon: const Icon(Icons.save),
                label: const Text('Luu cong viec'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}