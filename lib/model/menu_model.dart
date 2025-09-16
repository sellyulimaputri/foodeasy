class Menu {
  String id;
  String name;
  double price;
  String imageUrl;
  String description;
  String idCategory;

  Menu(
      {required this.id,
      required this.name,
      required this.price,
      required this.imageUrl,
      required this.description,
      required this.idCategory});

  // konversi dari map (firestore) ke objek menu
  factory Menu.fromMap(Map<String, dynamic> data, String documentId) {
    return Menu(
      id: documentId,
      name: data['name'],
      price: (data['price'] as num).toDouble(),
      imageUrl: data['imageUrl'],
      description: data['description'],
      idCategory: data['idCategory'],
    );
  }

  // konversi dari objek menu ke map (firestore)
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'price': price,
      'imageUrl': imageUrl,
      'description': description,
      'idCategory': idCategory,
    };
  }
}
