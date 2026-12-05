
void main() {
  var diem = 8.5;
  final monHoc = 'Dart & Flutter';
  const soTinChi = 3;
  String? ghiChu;

  print('Mon: $monHoc ($soTinChi tin chi) - Diem: $diem');
  print('Ghi chu: ${ghiChu ?? "khong co"}');
 

print('Xep loai: ${xepLoai(8.5)}');
print('Thu: ${tenThu(2)}');
inSoNguyenTo(30);

void tinhTongSoChan() {
  var i = 1;
  var tong = 0;
  while (i <= 100) {
    if (i % 2 == 0) {
      tong += i;
    }
    i++;
  }
  print('Tong cac so chan tu 1 den 100 la: $tong');
}
}

String xepLoai(double diem) {
  if (diem >= 9.0) {
    return 'Xuat sac';
  } else if (diem >= 8.0) {
    return 'Gioi';
  } else if (diem >= 6.5) {
    return 'Kha';
  } else if (diem >= 5.0) {
    return 'Trung binh';
  } else {
    return 'Yeu';
  }
}

String tenThu(int soThu) {
  switch (soThu) {
    case 2:
      return 'Thu Hai';
    case 3:
      return 'Thu Ba';
    case 7:
      return 'Chu Nhat';
    default:
      return 'Khong xac dinh';
  }
}
void inSoNguyenTo(int gioiHan) {
  for (var n = 2; n <= gioiHan; n++) {
    var laSoNguyenTo = true;

    for (var i = 2; i * i <= n; i++) {
      if (n % i == 0) {
        laSoNguyenTo = false;
        break;
      }
    }

    if (laSoNguyenTo) {
      print('$n la so nguyen to');
    }
  }
}