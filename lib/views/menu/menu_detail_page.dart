// ignore_for_file: use_key_in_widget_constructors, prefer_const_constructors

import '../../main.dart';

class MenuDetailPage extends StatelessWidget {
  final Menu menu;
  final MenuService menuService =
      MenuService(); // instance dari MenuService

  MenuDetailPage({required this.menu});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(menu.name),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  menu.imageUrl,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              menu.name,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            FutureBuilder<String>(
              future: menuService.getCategoryName(
                  menu.idCategory), // gunakan instance menuService
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return CircularProgressIndicator(); // loading
                } else if (snapshot.hasError) {
                  return Text('Error: ${snapshot.error}');
                } else if (snapshot.hasData) {
                  return Text(
                    snapshot.data!, // menampilkan nama kategori
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  );
                } else {
                  return Text('Kategori Tidak Diketahui');
                }
              },
            ),
            SizedBox(height: 8),
            Text(
              "Rp ${menu.price.toStringAsFixed(0)}",
              style: TextStyle(fontSize: 20, color: Colors.orange),
            ),
            SizedBox(height: 16),
            Text(
              "Deskripsi:",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              menu.description,
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
          ],
        ),
      ),
    );
  }
}
