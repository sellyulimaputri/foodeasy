// ignore_for_file: avoid_print, use_build_context_synchronously

import '../../main.dart';

class MenuService {
  final CollectionReference menuCollection =
      FirebaseFirestore.instance.collection('menus');

  // tambah menu makanan
  Future<void> addMenu(Menu menu) async {
    await menuCollection.add(menu.toMap());
  }

  // ambil semua menu makanan
  Stream<List<Menu>> getMenus() {
    return menuCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Menu.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  // perbarui menu makanan
  Future<void> updateMenu(Menu menu) async {
    await menuCollection.doc(menu.id).update(menu.toMap());
  }

  Future<void> confirmDeleteMenu(BuildContext context, String menuId) async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Konfirmasi Hapus"),
          content: const Text("Apakah Anda yakin ingin menghapus menu ini?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("Batal"),
            ),
            TextButton(
              onPressed: () async {
                await deleteMenu(menuId);
                Navigator.of(context).pop();
              },
              child: const Text("Hapus", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  // hapus menu makanan
  Future<void> deleteMenu(String menuId) async {
    await menuCollection.doc(menuId).delete();
  }

  // ambil nama kategori berdasarkan id kategori (menu_page.dart, menu_detail_page.dart)
  Future<String> getCategoryName(String categoryId) async {
    try {
      // Mengakses koleksi 'categories' di Firestore berdasarkan categoryId
      DocumentSnapshot categoryDoc = await FirebaseFirestore.instance
          .collection('categories') // Nama koleksi kategori
          .doc(categoryId) // ID kategori
          .get();

      if (categoryDoc.exists) {
        return categoryDoc['name'] ??
            'Kategori Tidak Diketahui'; // Mengambil field 'name'
      } else {
        return 'Kategori Tidak Ditemukan';
      }
    } catch (e) {
      print('Error fetching category: $e');
      return 'Terjadi kesalahan';
    }
  }

  // Fungsi untuk mengambil daftar kategori dari Firestore (search di menu_page.dart)
  Future<List<Map<String, String>>> loadCategories() async {
    var categoryDocs =
        await FirebaseFirestore.instance.collection('categories').get();
    return [
          {'id': 'all', 'name': 'Semua'} // Default category
        ] +
        categoryDocs.docs.map((doc) {
          return {'id': doc.id, 'name': doc['name'] as String};
        }).toList();
  }
}
