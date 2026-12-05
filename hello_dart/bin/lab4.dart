// Bước 1: Lớp cơ bản và constructor rút gọn
class TaiKhoan {
  final String chuTaiKhoan;
  double soDu;

  TaiKhoan(this.chuTaiKhoan, {this.soDu = 0});

  void napTien(double soTien) {
    soDu += soTien;
    print('$chuTaiKhoan nap $soTien, so du moi: $soDu');
  }

  bool rutTien(double soTien) {
    if (soTien > soDu) {
      print('$chuTaiKhoan rut that bai: khong du so du');
      return false;
    }
    soDu -= soTien;
    print('$chuTaiKhoan rut $soTien, so du con lai: $soDu');
    return true;
  }

  @override
  String toString() => 'TaiKhoan($chuTaiKhoan, so du: $soDu)';
}

// Bước 2: Kế thừa và đa hình
class TaiKhoanTietKiem extends TaiKhoan {
  final double laiSuatNam;

  TaiKhoanTietKiem(super.chuTaiKhoan, this.laiSuatNam, {super.soDu});

  void congLaiThang() {
    final tien = soDu * laiSuatNam / 12;
    napTien(tien);
  }

  @override
  bool rutTien(double soTien) {
    print('Luu y: rut tu tai khoan tiet kiem co the mat lai suat.');
    return super.rutTien(soTien);
  }
}

// Bước 3: Lớp trừu tượng (Interface ngầm định)
abstract class CoTheInSaoKe {
  String inSaoKe();
}

class TaiKhoanThanhToan extends TaiKhoan implements CoTheInSaoKe {
  TaiKhoanThanhToan(super.chuTaiKhoan, {super.soDu});

  @override
  String inSaoKe() => 'Sao ke: $chuTaiKhoan - So du hien tai: $soDu';
}

// Bước 4: Mixin
mixin GhiNhatKy {
  final List<String> nhatKy = [];

  void ghi(String noiDung) {
    nhatKy.add(noiDung);
    print('[LOG] $noiDung');
  }
}

class TaiKhoanVIP extends TaiKhoan with GhiNhatKy {
  TaiKhoanVIP(super.chuTaiKhoan, {super.soDu});

  @override
  void napTien(double soTien) {
    super.napTien(soTien);
    ghi('Nap $soTien vao tai khoan VIP');
  }
}

void main() {
  print('--- Buoc 1: Tai khoan co ban ---');
  final tk1 = TaiKhoan('Nguyen Van A', soDu: 1000);
  tk1.napTien(500);
  tk1.rutTien(2000);
  tk1.rutTien(300);
  print(tk1);

  print('\n--- Buoc 2: Tai khoan tiet kiem ---');
  final tkTietKiem = TaiKhoanTietKiem('Tran Thi B', 0.06, soDu: 12000);
  tkTietKiem.congLaiThang();
  tkTietKiem.rutTien(1000);

  print('\n--- Buoc 3: Tai khoan thanh toan ---');
  final tkThanhToan = TaiKhoanThanhToan('Le Van C', soDu: 5000);
  print(tkThanhToan.inSaoKe());

  print('\n--- Buoc 4: Tai khoan VIP (Mixin) ---');
  final tkVip = TaiKhoanVIP('Pham Thi D', soDu: 50000);
  tkVip.napTien(10000);
  print('Lich su log: ${tkVip.nhatKy}');
}