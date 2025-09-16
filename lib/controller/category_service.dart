// ignore_for_file: use_build_context_synchronously

import '../../main.dart';

class CategoryService {
  final CollectionReference categoryCollection =
      FirebaseFirestore.instance.collection('categories');

  // tambah kategori
  Future<void> addCategory(Category category) async {
    await categoryCollection.add(category.toMap());
  }

  // ambil semua kategori
  Stream<List<Category>> getCategories() {
    return categoryCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Category.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }

  // perbarui kategori
  Future<void> updateCategory(Category category) async {
    await categoryCollection.doc(category.id).update(category.toMap());
  }

  Future<void> confirmDeleteCategory(BuildContext context, String categoryId) async {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Konfirmasi Hapus"),
          content: const Text("Apakah Anda yakin ingin menghapus kategori ini?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("Batal"),
            ),
            TextButton(
              onPressed: () async {
                await deleteCategory(categoryId);
                Navigator.of(context).pop();
              },
              child: const Text("Hapus", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
  
  // hapus kategori
  Future<void> deleteCategory(String categoryId) async {
    await categoryCollection.doc(categoryId).delete();
  }
}
