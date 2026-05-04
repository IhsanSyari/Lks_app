import 'package:flutter/material.dart';
import '../db/database_helper.dart';
import '../models/barang.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Barang> listBarang = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    final data = await DatabaseHelper.instance.getAllBarang();
    setState(() {
      listBarang = data;
    });
  }

  void tambahBarang() async {
    await DatabaseHelper.instance.insertBarang(
      Barang(nama: "Barang Baru", harga: 10000),
    );
    loadData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Data Barang")),
      body: ListView.builder(
        itemCount: listBarang.length,
        itemBuilder: (context, index) {
          final barang = listBarang[index];
          return ListTile(
            title: Text(barang.nama),
            subtitle: Text("Rp ${barang.harga}"),
            trailing: IconButton(
              icon: Icon(Icons.delete),
              onPressed: () async {
                await DatabaseHelper.instance.deleteBarang(barang.id!);
                loadData();
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: tambahBarang,
        child: Icon(Icons.add),
      ),
    );
  }
}