class DienThoai {
  int maDT;
  String tenDt;
  double gia;
  String moTa;
  String hinhAnh;

  DienThoai({
    required this.maDT,
    required this.tenDt,
    required this.gia,
    required this.moTa,
    required this.hinhAnh,
  });

  factory DienThoai.fromJson(
      Map<String, dynamic> json) {
    return DienThoai(
      maDT: json["maDt"],
      tenDt: json["tenDt"] ?? "",
      gia: (json["gia"] as num).toDouble(),
      moTa: json["moTa"] ?? "",
      hinhAnh: json["hinhAnh"] ?? "",
    );
  }
}