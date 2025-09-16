// // ignore_for_file: library_private_types_in_public_api, use_key_in_widget_constructors, unused_import, prefer_const_constructors_in_immutables, prefer_const_constructors, use_build_context_synchronously

// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import '../../model/menu_model.dart';
// import '../../controller/menu_service.dart';

// class MenuFormPage extends StatefulWidget {
//   final Menu? menu; // jika ada data menu, berarti sedang edit

//   MenuFormPage({this.menu});

//   @override
//   _MenuFormPageState createState() => _MenuFormPageState();
// }

// class _MenuFormPageState extends State<MenuFormPage> {
//   final _formKey = GlobalKey<FormState>();
//   final TextEditingController nameController = TextEditingController();
//   final TextEditingController priceController = TextEditingController();
//   final TextEditingController imageUrlController = TextEditingController();
//   final TextEditingController descriptionController = TextEditingController();
//   final MenuService menuService = MenuService();

//   @override
//   void initState() {
//     super.initState();
//     // jika sedang edit, isi form dengan data menu
//     if (widget.menu != null) {
//       nameController.text = widget.menu!.name;
//       priceController.text = widget.menu!.price.toString();
//       imageUrlController.text = widget.menu!.imageUrl;
//       descriptionController.text = widget.menu!.description;
//     }
//   }

//   // fungsi untuk menyimpan data (tambah atau edit)
//   Future<void> saveMenu() async {
//     if (_formKey.currentState!.validate()) {
//       final String name = nameController.text.trim();
//       final double price = double.tryParse(priceController.text.trim()) ?? 0;
//       final String imageUrl = imageUrlController.text.trim();
//       final String description = descriptionController.text.trim();

//       if (widget.menu == null) {
//         //tambah menu baru
//         await menuService.addMenu(Menu(
//             id: '',
//             name: name,
//             price: price,
//             imageUrl: imageUrl,
//             description: description));
//       } else {
//         // edit menu yang sudah ada
//         await menuService.updateMenu(Menu(
//             id: widget.menu!.id,
//             name: name,
//             price: price,
//             imageUrl: imageUrl,
//             description: description));
//       }

//       // kembali ke halaman daftar menu setelah simpan
//       Navigator.pop(context);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//           title: Text(widget.menu == null ? "Tambah Menu" : "Edit Menu")),
//       body: Padding(
//         padding: EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               TextFormField(
//                 controller: nameController,
//                 decoration: InputDecoration(labelText: "Nama Makanan"),
//                 validator: (value) =>
//                     value!.isEmpty ? "Nama tidak boleh kosong" : null,
//               ),
//               TextFormField(
//                 controller: priceController,
//                 decoration: InputDecoration(labelText: "Harga"),
//                 keyboardType: TextInputType.number,
//                 validator: (value) =>
//                     value!.isEmpty ? "Harga tidak boleh kosong" : null,
//               ),
//               TextFormField(
//                 controller: imageUrlController,
//                 decoration: InputDecoration(labelText: "URL Gambar"),
//                 validator: (value) =>
//                     value!.isEmpty ? "URL gambar tidak boleh kosong" : null,
//               ),
//               TextFormField(
//                 controller: descriptionController,
//                 decoration: InputDecoration(labelText: "Deskripsi Makanan"),
//                 validator: (value) =>
//                     value!.isEmpty ? "Deskripsi tdak boleh kosong" : null,
//               ),
//               SizedBox(height: 20),
//               ElevatedButton(
//                 onPressed: saveMenu,
//                 child: Text(widget.menu == null ? "Tambah" : "Simpan"),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// // tambahkan ini field id_category diambil dari id categories(dropdown) menggunakan cloud firestore

// ignore_for_file: library_private_types_in_public_api, use_key_in_widget_constructors, unused_import, prefer_const_constructors_in_immutables, prefer_const_constructors, use_build_context_synchronously

import '../../main.dart';

class MenuFormPage extends StatefulWidget {
  final Menu? menu;

  MenuFormPage({this.menu});

  @override
  _MenuFormPageState createState() => _MenuFormPageState();
}

class _MenuFormPageState extends State<MenuFormPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final TextEditingController imageUrlController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final MenuService menuService = MenuService();
  String? selectedCategoryId;

  @override
  void initState() {
    super.initState();
    if (widget.menu != null) {
      nameController.text = widget.menu!.name;
      priceController.text = widget.menu!.price.toString();
      imageUrlController.text = widget.menu!.imageUrl;
      descriptionController.text = widget.menu!.description;
      selectedCategoryId = widget.menu!.idCategory;
    }
  }

  Future<void> saveMenu() async {
    if (_formKey.currentState!.validate()) {
      final String name = nameController.text.trim();
      final double price = double.tryParse(priceController.text.trim()) ?? 0;
      final String imageUrl = imageUrlController.text.trim();
      final String description = descriptionController.text.trim();

      if (selectedCategoryId == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Kategori harus dipilih")),
        );
        return;
      }

      if (widget.menu == null) {
        await menuService.addMenu(Menu(
          id: '',
          name: name,
          price: price,
          imageUrl: imageUrl,
          description: description,
          idCategory: selectedCategoryId!,
        ));
      } else {
        await menuService.updateMenu(Menu(
          id: widget.menu!.id,
          name: name,
          price: price,
          imageUrl: imageUrl,
          description: description,
          idCategory: selectedCategoryId!,
        ));
      }

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.menu == null ? "Tambah Menu" : "Edit Menu"),
        backgroundColor: Colors.orange,
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(labelText: "Nama Makanan"),
                validator: (value) =>
                    value!.isEmpty ? "Nama tidak boleh kosong" : null,
              ),
              TextFormField(
                controller: priceController,
                decoration: InputDecoration(labelText: "Harga"),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.isEmpty ? "Harga tidak boleh kosong" : null,
              ),
              TextFormField(
                controller: imageUrlController,
                decoration: InputDecoration(labelText: "URL Gambar"),
                validator: (value) =>
                    value!.isEmpty ? "URL gambar tidak boleh kosong" : null,
              ),
              TextFormField(
                controller: descriptionController,
                decoration: InputDecoration(labelText: "Deskripsi Makanan"),
                validator: (value) =>
                    value!.isEmpty ? "Deskripsi tidak boleh kosong" : null,
              ),
              SizedBox(height: 20),
              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('categories')
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return CircularProgressIndicator();
                  }
                  var categories = snapshot.data!.docs;
                  return DropdownButtonFormField<String>(
                    value: selectedCategoryId,
                    hint: Text("Pilih Kategori"),
                    items: categories.map((category) {
                      return DropdownMenuItem(
                        value: category.id,
                        child: Text(category['name']),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedCategoryId = value;
                      });
                    },
                    validator: (value) =>
                        value == null ? "Kategori harus dipilih" : null,
                  );
                },
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: saveMenu,
                child: Text(widget.menu == null ? "Tambah" : "Simpan"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
