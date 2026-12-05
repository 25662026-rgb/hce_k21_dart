// Bước 1: Future cơ bản và async/await
Future<String> taiDuLieuNguoiDung(int id) async {
  print('Dang tai du lieu nguoi dung $id...');
  await Future.delayed(Duration(seconds: 2)); // giả lập độ trễ mạng 2 giây
  return 'Nguoi dung #$id: Nguyen Van A';
}

// Bước 3: Hàm bất đồng bộ có thể phát sinh lỗi
Future<String> taiDuLieuCoTheLoi(int id) async {
  await Future.delayed(Duration(seconds: 1));
  if (id <= 0) {
    throw Exception('ID khong hop le: $id');
  }
  return 'Du lieu cho ID $id';
}

// Bước 4: Stream phát ra chuỗi giá trị theo thời gian
Stream<int> demNguoc(int tu) async* {
  for (var i = tu; i >= 0; i--) {
    await Future.delayed(Duration(seconds: 1));
    yield i;
  }
}

void main() async {
  print('--- Buoc 1: Future va async/await ---');
  final ketQua1 = await taiDuLieuNguoiDung(7);
  print(ketQua1);

  print('\n--- Buoc 2: Chay song song voi Future.wait ---');
  final batDau = DateTime.now();
  final ketQuaNhieu = await Future.wait([
    taiDuLieuNguoiDung(1),
    taiDuLieuNguoiDung(2),
    taiDuLieuNguoiDung(3),
  ]);
  print(ketQuaNhieu);
  print('Tong thoi gian: ${DateTime.now().difference(batDau).inSeconds} giay');

  print('\n--- Buoc 3: Xu ly loi bat dong bo ---');
  try {
    final r = await taiDuLieuCoTheLoi(-1);
    print(r);
  } catch (e) {
    print('Da bat duoc loi: $e');
  }

  print('\n--- Buoc 4: Stream dem nguoc ---');
  await for (final giaTri in demNguoc(5)) {
    print('Con lai: $giaTri');
  }
  print('Het gio!');
}