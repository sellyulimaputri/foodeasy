// ignore_for_file: library_private_types_in_public_api, use_key_in_widget_constructors, use_build_context_synchronously

import '../../main.dart';

class CategoryFormPage extends StatefulWidget {
  final Category? category; // jika ada data category, berarti sedang edit

  const CategoryFormPage({this.category});

  @override
  _CategoryFormPageState createState() => _CategoryFormPageState();
}

class _CategoryFormPageState extends State<CategoryFormPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final CategoryService categoryService = CategoryService();

  @override
  void initState() {
    super.initState();
    // jika sedang edit, isi form dengan data category
    if (widget.category != null) {
      nameController.text = widget.category!.name;
    }
  }

  // fungsi untuk menyimpan data (tambah atau edit)
  Future<void> saveCategory() async {
    if (_formKey.currentState!.validate()) {
      final String name = nameController.text.trim();

      if (widget.category == null) {
        //tambah category baru
        await categoryService.addCategory(Category(id: '', name: name));
      } else {
        // edit category yang sudah ada
        await categoryService.updateCategory(Category(
          id: widget.category!.id,
          name: name,
        ));
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.category == null ? "Tambah Kategori" : "Edit Kategori"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: "Nama Kategori"),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama kategori tidak boleh kosong';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: saveCategory,
                child: const Text("Simpan"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}