import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../model/dienthoai.dart';

class LoadDienThoai extends StatefulWidget {
  const LoadDienThoai({super.key});

  @override
  State<LoadDienThoai> createState() => _LoadDienThoaiState();
}

class _LoadDienThoaiState extends State<LoadDienThoai> {
  List<DienThoai> dsDienThoai = [];

  bool isLoading = false;

  // ĐỔI PORT ĐÚNG THEO API CỦA BẠN
  final String apiUrl =
      "http://10.0.2.2:5203/api/DienThoai";

  @override
  void initState() {
    super.initState();
    loadData();
  }

  Future<void> loadData() async {
    setState(() {
      isLoading = true;
    });

    try {
      final response =
      await http.get(Uri.parse(apiUrl));

      if (response.statusCode == 200) {
        final List data =
        jsonDecode(response.body);

        setState(() {
          dsDienThoai = data
              .map((e) =>
              DienThoai.fromJson(e))
              .toList();

          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text("Lỗi: $e"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
        const Text("DANH MỤC SẢN PHẨM"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: isLoading
          ? const Center(
        child:
        CircularProgressIndicator(),
      )
          : ListView.builder(
        itemCount: dsDienThoai.length,
        itemBuilder: (context, index) {
          final item =
          dsDienThoai[index];

          return Card(
            margin:
            const EdgeInsets.all(
                5),
            child: ListTile(
              leading: Image.asset(
                "assets/${item.hinhAnh}",
                width: 70,
                fit: BoxFit.cover,
              ),
              title: Text(
                item.tenDt,
                style:
                const TextStyle(
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,
                children: [
                  Text(
                    item.moTa,
                    maxLines: 2,
                    overflow:
                    TextOverflow
                        .ellipsis,
                  ),
                  const SizedBox(
                      height: 5),
                  Text(
                    "Giá: ${item.gia.toInt()} đ",
                    style:
                    const TextStyle(
                      color: Colors.red,
                      fontWeight:
                      FontWeight
                          .bold,
                    ),
                  ),
                ],
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        ChiTietDienThoai(
                          item: item,
                        ),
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

class ChiTietDienThoai extends StatelessWidget {
  final DienThoai item;

  const ChiTietDienThoai({
    super.key,
    required this.item,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
        const Text("THÔNG TIN SẢN PHẨM"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding:
          const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Text(
                "Tên: ${item.tenDt}",
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(
                  height: 15),

              Center(
                child: Image.asset(
                  "assets/${item.hinhAnh}",
                  height: 300,
                ),
              ),

              const SizedBox(
                  height: 20),

              Text(
                "Giá: ${item.gia.toInt()} đ",
                style: const TextStyle(
                  fontSize: 22,
                ),
              ),

              const SizedBox(
                  height: 20),

              const Text(
                "Mô tả",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(
                  height: 10),

              Text(
                item.moTa,
                style:
                const TextStyle(
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}