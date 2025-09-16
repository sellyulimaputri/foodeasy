
// ignore_for_file: use_key_in_widget_constructors

import '../../main.dart';

class MenuPage extends StatefulWidget {
  @override
  // ignore: library_private_types_in_public_api
  _MenuPageState createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final MenuService menuService = MenuService();
  String searchQuery = '';
  String selectedCategoryId = 'all'; // Default ke 'all'
  List<Map<String, String>> categories =
      []; // Daftar kategori dengan id dan nama

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    List<Map<String, String>> loadedCategories =
        await menuService.loadCategories();
    setState(() {
      categories = loadedCategories;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Menu Makanan"),
        backgroundColor: Colors.orange,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  flex: 2, // Mengatur lebar TextField lebih besar
                  child: TextField(
                    decoration: const InputDecoration(
                      labelText: 'Cari Menu',
                      prefixIcon: Icon(Icons.search),
                      // border: OutlineInputBorder(
                      //   borderRadius: BorderRadius.circular(8.0),
                      // ),
                    ),
                    onChanged: (value) {
                      setState(() {
                        searchQuery = value;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 8.0), // Jarak antara TextField dan Dropdown
                Expanded(
                  flex: 1, // Mengatur lebar Dropdown lebih kecil
                  child: DropdownButtonFormField<String>(
                    value: selectedCategoryId,
                    // decoration: InputDecoration(
                    //   border: OutlineInputBorder(
                    //     borderRadius: BorderRadius.circular(8.0),
                    //   ),
                    // ),
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedCategoryId = newValue!;
                      });
                    },
                    items: categories.map<DropdownMenuItem<String>>(
                        (Map<String, String> category) {
                      return DropdownMenuItem<String>(
                        value: category['id'],
                        child: Text(category['name']!),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<List<Menu>>(
              stream: menuService.getMenus(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }

                List<Menu> menus = snapshot.data!;

                // Filter menus based on search query and selected category
                List<Menu> filteredMenus = menus.where((menu) {
                  bool matchesSearch = menu.name
                      .toLowerCase()
                      .contains(searchQuery.toLowerCase());
                  bool matchesCategory = selectedCategoryId == 'all' ||
                      menu.idCategory == selectedCategoryId;
                  return matchesSearch && matchesCategory;
                }).toList();

                return ListView.builder(
                  itemCount: filteredMenus.length,
                  itemBuilder: (context, index) {
                    final menu = filteredMenus[index];
                    return ListTile(
                      leading: CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(menu.imageUrl),
                        backgroundColor: Colors.transparent,
                      ),
                      title: Text(menu.name),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Rp ${menu.price.toStringAsFixed(0)}"),
                          const SizedBox(height: 4),
                          FutureBuilder<String>(
                            future:
                                menuService.getCategoryName(menu.idCategory),
                            builder: (context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return const CircularProgressIndicator();
                              } else if (snapshot.hasError) {
                                return Text('Error: ${snapshot.error}');
                              } else if (snapshot.hasData) {
                                return Text(
                                  snapshot.data!,
                                  style: const TextStyle(color: Colors.grey),
                                );
                              } else {
                                return const Text('Kategori Tidak Diketahui');
                              }
                            },
                          ),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.orange),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      MenuFormPage(menu: menu),
                                ),
                              );
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              menuService.confirmDeleteMenu(context, menu.id);
                            },
                          ),
                        ],
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MenuDetailPage(menu: menu),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange,
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => MenuFormPage()),
          );
        },
      ),
    );
  }
}
