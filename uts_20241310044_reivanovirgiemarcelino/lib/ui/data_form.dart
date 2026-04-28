import 'package:flutter/material.dart';
import 'package:uts_20241310044_reivanovirgiemarcelino/models/game.dart';

class DataForm extends StatefulWidget {
  const DataForm({super.key});

  @override
  State<DataForm> createState() => _DataFormState();
}

class _DataFormState extends State<DataForm> {
  final _formKey = GlobalKey<FormState>();
  
  // TEXTEDITINGCONTROLLER
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _genreController = TextEditingController();
  final TextEditingController _yearController = TextEditingController();
  final TextEditingController _platformController = TextEditingController();
  final TextEditingController _ratingController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _genreController.dispose();
    _yearController.dispose();
    _platformController.dispose();
    _ratingController.dispose();
    super.dispose();
  }

  // METHOD UNTUK TEXT FIELD
  Widget _buatTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.deepPurple),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.deepPurple, width: 2),
        ),
      ),
      keyboardType: keyboardType,
      validator: validator,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Game Baru'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('Informasi Game', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              
              _buatTextField(
                controller: _titleController,
                label: 'Judul Game',
                icon: Icons.gamepad,
                validator: (value) => value!.isEmpty ? 'Judul tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),
              
              _buatTextField(
                controller: _genreController,
                label: 'Genre',
                icon: Icons.category,
                validator: (value) => value!.isEmpty ? 'Genre tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),
              
              _buatTextField(
                controller: _yearController,
                label: 'Tahun Rilis',
                icon: Icons.calendar_today,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value!.isEmpty) return 'Tahun tidak boleh kosong';
                  if (int.tryParse(value) == null) return 'Masukkan angka yang valid';
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              const Text('Platform & Rating', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              
              _buatTextField(
                controller: _platformController,
                label: 'Platform',
                icon: Icons.devices,
                validator: (value) => value!.isEmpty ? 'Platform tidak boleh kosong' : null,
              ),
              const SizedBox(height: 16),
              
              _buatTextField(
                controller: _ratingController,
                label: 'Rating (1-5)',
                icon: Icons.star,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value!.isEmpty) return 'Rating tidak boleh kosong';
                  double? rating = double.tryParse(value);
                  if (rating == null) return 'Masukkan angka yang valid';
                  if (rating < 1 || rating > 5) return 'Rating harus 1-5';
                  return null;
                },
              ),
              const SizedBox(height: 32),
              
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    // BUAT GAME BARU
                    Game gameBaru = Game(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      title: _titleController.text,
                      genre: _genreController.text,
                      releaseYear: int.parse(_yearController.text),
                      platform: _platformController.text,
                      rating: double.parse(_ratingController.text),
                    );
                    // KEMBALI KE HALAMAN SEBELUMNYA DENGAN MEMBAWA DATA
                    Navigator.pop(context, gameBaru);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.save),
                    SizedBox(width: 8),
                    Text('SIMPAN GAME'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}