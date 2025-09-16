// ignore_for_file: use_key_in_widget_constructors

import '../../main.dart';

class CategoryPage extends StatelessWidget {
  final CategoryService categoryService = CategoryService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Kategori Makanan"),
        backgroundColor: Colors.orange,
      ),
      body: StreamBuilder<List<Category>>(
        stream: categoryService.getCategories(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            // ignore: prefer_const_constructors
            return Center(child: CircularProgressIndicator());
          }

          List<Category> categories = snapshot.data!;

          return ListView.builder(
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              return ListTile(
                title: Text(category.name),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // tombol edit
                    IconButton(
                      icon: const Icon(Icons.edit, color: Colors.orange),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  CategoryFormPage(category: category)),
                        );
                      },
                    ),
                    // tombol hapus
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        categoryService.confirmDeleteCategory(
                            context, category.id);
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const CategoryFormPage()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
