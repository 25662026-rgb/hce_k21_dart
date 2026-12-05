// Bước 1: Hàm với tham số tùy chọn và đặt tên
String gioiThieu(String ten, [String? biDanh]) {
  if (biDanh == null) return 'Toi la $ten';
  return 'Toi la $ten, biet danh $biDanh';
}

double tinhDiemTB({
  required double giuaKy,
  required double cuoiKy,
  double heSoCK = 0.6,
}) {
  return giuaKy * (1 - heSoCK) + cuoiKy * heSoCK;
}

// Bước 3: Đếm tần suất ký tự bằng Map
void demTanSuatChu(String cauVan) {
  final Map<String, int> tanSuat = {};
  for (final ky in cauVan.toLowerCase().split('')) {
    if (ky == ' ') continue;
    tanSuat[ky] = (tanSuat[ky] ?? 0) + 1;
  }
  tanSuat.forEach((k, v) => print("'$k' xuat hien $v lan"));
}

// Bước 4: Tự định nghĩa Exception và xử lý lỗi
class DiemKhongHopLeException implements Exception {
  final String message;
  DiemKhongHopLeException(this.message);
}

String xepLoaiAnToan(double diem) {
  try {
    if (diem < 0 || diem > 10) {
      throw DiemKhongHopLeException('Diem $diem nam ngoai [0, 10]');
    }
    return diem >= 5 ? 'Dat' : 'Khong dat';
  } on DiemKhongHopLeException catch (e) {
    return 'Loi: ${e.message}';
  } finally {
    print('Da kiem tra xong diem $diem');
  }
}

void main() {
  // Chạy thử Bước 1
  print(gioiThieu('An'));
  print(gioiThieu('Binh', 'Binh Boong'));
  print('Diem TB: ${tinhDiemTB(giuaKy: 7.5, cuoiKy: 8.5)}');

 final sinhVien = [
    {'ten': 'An', 'diem': 8.5},
    {'ten': 'Binh', 'diem': 6.0},
    {'ten': 'Chi', 'diem': 9.2},
  ];

  for (final sv in sinhVien) {
    print('${sv['ten']}: ${sv['diem']}');
  }

  final diemCaoNhat = sinhVien
      .map((sv) => sv['diem'] as double)
      .reduce((a, b) => a > b ? a : b);
  print('Diem cao nhat: $diemCaoNhat');

  final svGioi = sinhVien.where((sv) => (sv['diem'] as double) >= 8.0).toList();
  print('Sinh vien gioi: $svGioi');

  // Chạy thử Bước 3
  demTanSuatChu('lap trinh dart va flutter');

  // Chạy thử Bước 4
  print(xepLoaiAnToan(8.0));
  print(xepLoaiAnToan(-2));
}