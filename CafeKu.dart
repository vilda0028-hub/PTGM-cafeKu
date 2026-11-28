import 'package:flutter/material.dart';

void main() {
  runApp(const CafeKu());
}

// MODEL DATA MENU
class Menu {
  String nama;
  int harga;

  Menu({
    required this.nama,
    required this.harga,
  });
}

// APLIKASI CAFEKU
class CafeKu extends StatelessWidget {
  const CafeKu({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CafeKu',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFFF8F0),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF795548),
        ),
      ),
      home: const HalamanCafe(),
    );
  }
}

// HALAMAN UTAMA
class HalamanCafe extends StatefulWidget {
  const HalamanCafe({super.key});

  @override
  State<HalamanCafe> createState() => _HalamanCafeState();
}

class _HalamanCafeState extends State<HalamanCafe> {
  final _formKey = GlobalKey<FormState>();

  // DAFTAR MENU
  final List<Menu> daftarMenu = [
    Menu(nama: 'Kopi Susu', harga: 15000),
    Menu(nama: 'Cappuccino', harga: 18000),
    Menu(nama: 'Es Cokelat', harga: 12000),
  ];

  // CONTROLLER
  final TextEditingController ctrlNama = TextEditingController();
  final TextEditingController ctrlHarga = TextEditingController();

  @override
  void dispose() {
    ctrlNama.dispose();
    ctrlHarga.dispose();
    super.dispose();
  }

  // FORMAT HARGA RUPIAH
  String formatRupiah(int harga) {
    final angka = harga.toString();
    final hasil = StringBuffer();

    for (int i = 0; i < angka.length; i++) {
      if (i > 0 && (angka.length - i) % 3 == 0) {
        hasil.write('.');
      }
      hasil.write(angka[i]);
    }

    return 'Rp ${hasil.toString()}';
  }

  // RESET FORM
  void resetForm() {
    ctrlNama.clear();
    ctrlHarga.clear();
  }

  // FORM TAMBAH DAN EDIT MENU
  void tampilForm(int? index) {
    resetForm();

    if (index != null) {
      final menu = daftarMenu[index];
      ctrlNama.text = menu.nama;
      ctrlHarga.text = menu.harga.toString();
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: const Color(0xFFFFFBF6),
          title: Text(
            index == null ? 'Tambah Menu' : 'Edit Menu',
          ),
          content: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: ctrlNama,
                    decoration: const InputDecoration(
                      labelText: 'Nama Menu',
                      prefixIcon: Icon(Icons.coffee),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nama menu tidak boleh kosong';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 15),

                  TextFormField(
                    controller: ctrlHarga,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Harga Menu',
                      prefixIcon: Icon(Icons.payments),
                      hintText: 'Contoh: 15000',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Harga tidak boleh kosong';
                      }

                      final harga = int.tryParse(value.trim());

                      if (harga == null || harga <= 0) {
                        return 'Masukkan harga yang benar';
                      }

                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Batal'),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF795548),
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                if (!_formKey.currentState!.validate()) {
                  return;
                }

                setState(() {
                  final menuBaru = Menu(
                    nama: ctrlNama.text.trim(),
                    harga: int.parse(ctrlHarga.text.trim()),
                  );

                  if (index == null) {
                    daftarMenu.add(menuBaru);
                  } else {
                    daftarMenu[index] = menuBaru;
                  }
                });

                Navigator.pop(dialogContext);
              },
              child: const Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  // HAPUS MENU
  void hapusMenu(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Menu'),
          content: const Text(
            'Apakah kamu yakin ingin menghapus menu ini?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Batal'),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  daftarMenu.removeAt(index);
                });

                Navigator.pop(dialogContext);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  // KARTU MENU
  Widget kartuMenu(Menu menu, int index) {
    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          children: [
            const CircleAvatar(
              radius: 27,
              backgroundColor: Color(0xFFF1E1D2),
              child: Icon(
                Icons.coffee,
                color: Color(0xFF795548),
                size: 28,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    menu.nama,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    formatRupiah(menu.harga),
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF795548),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            IconButton(
              onPressed: () => tampilForm(index),
              icon: const Icon(
                Icons.edit,
                color: Colors.orange,
              ),
              tooltip: 'Edit',
            ),

            IconButton(
              onPressed: () => hapusMenu(index),
              icon: const Icon(
                Icons.delete,
                color: Colors.red,
              ),
              tooltip: 'Hapus',
            ),
          ],
        ),
      ),
    );
  }

  // TAMPILAN UTAMA
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF795548),
        foregroundColor: Colors.white,
        title: const Text(
          'CafeKu',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: const Icon(Icons.local_cafe),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // JUDUL
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Daftar Menu',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4E342E),
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  'Kelola menu dan harga CafeKu',
                  style: TextStyle(
                    color: Colors.brown.shade400,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),

          // DAFTAR MENU
          Expanded(
            child: daftarMenu.isEmpty
                ? const Center(
                    child: Text(
                      'Belum ada menu',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                    ),
                    itemCount: daftarMenu.length,
                    itemBuilder: (context, index) {
                      return kartuMenu(
                        daftarMenu[index],
                        index,
                      );
                    },
                  ),
          ),
        ],
      ),

      // TOMBOL TAMBAH MENU
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => tampilForm(null),
        backgroundColor: const Color(0xFF795548),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Menu'),
      ),
    );
  }
}
