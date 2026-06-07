import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/pengajuan_seminar.dart';
import '../controllers/todo_controller.dart';

class EditPengajuanPage extends StatefulWidget {
  final int index;
  final PengajuanSeminar pengajuan;

  const EditPengajuanPage({
    super.key,
    required this.index,
    required this.pengajuan,
  });

  @override
  State<EditPengajuanPage> createState() => _EditPengajuanPageState();
}

class _EditPengajuanPageState extends State<EditPengajuanPage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _namaCtrl;
  late final TextEditingController _nimCtrl;
  late final TextEditingController _judulCtrl;
  late final TextEditingController _dosenCtrl;
  late final TextEditingController _ruanganCtrl;
  late DateTime? _tanggalSeminar;
  late bool _berkasLengkap;

  @override
  void initState() {
    super.initState();
    // Pre-fill semua field dengan data yang sudah ada
    _namaCtrl = TextEditingController(text: widget.pengajuan.nama);
    _nimCtrl = TextEditingController(text: widget.pengajuan.nim);
    _judulCtrl = TextEditingController(text: widget.pengajuan.judul);
    _dosenCtrl = TextEditingController(text: widget.pengajuan.dosenPembimbing);
    _ruanganCtrl = TextEditingController(text: widget.pengajuan.ruangan);
    _tanggalSeminar = widget.pengajuan.tanggalSeminar;
    _berkasLengkap = widget.pengajuan.berkasLengkap;
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _nimCtrl.dispose();
    _judulCtrl.dispose();
    _dosenCtrl.dispose();
    _ruanganCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickTanggalSeminar() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _tanggalSeminar ?? now,
      firstDate: DateTime(now.year - 2),
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null) {
      setState(() {
        _tanggalSeminar = picked;
      });
    }
  }

  void _simpanPerubahan() {
    if (_formKey.currentState!.validate() && _tanggalSeminar != null) {
      final updated = PengajuanSeminar(
        nama: _namaCtrl.text.trim(),
        nim: _nimCtrl.text.trim(),
        judul: _judulCtrl.text.trim(),
        dosenPembimbing: _dosenCtrl.text.trim(),
        tanggalSeminar: _tanggalSeminar!,
        ruangan: _ruanganCtrl.text.trim(),
        berkasLengkap: _berkasLengkap,
      );
      context.read<TodoController>().updatePengajuan(widget.index, updated);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pengajuan berhasil diperbarui!'),
          backgroundColor: Color(0xFF00AA13),
        ),
      );
      Navigator.pop(context);
    } else if (_tanggalSeminar == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tanggal seminar wajib dipilih!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F7),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.deepPurple,
        title: const Text(
          'Edit Pengajuan Seminar',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              const Text(
                'Edit Data Pengajuan',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
              const SizedBox(height: 24),
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _namaCtrl,
                        decoration: InputDecoration(
                          labelText: 'Nama Mahasiswa',
                          prefixIcon: const Icon(Icons.person,
                              color: Colors.deepPurple),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Nama wajib diisi'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _nimCtrl,
                        decoration: InputDecoration(
                          labelText: 'NIM',
                          prefixIcon: const Icon(Icons.credit_card,
                              color: Colors.deepPurple),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'NIM wajib diisi'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _judulCtrl,
                        decoration: InputDecoration(
                          labelText: 'Judul Tugas Akhir',
                          prefixIcon: const Icon(Icons.assignment,
                              color: Colors.deepPurple),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Judul wajib diisi'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _dosenCtrl,
                        decoration: InputDecoration(
                          labelText: 'Dosen Pembimbing',
                          prefixIcon: const Icon(Icons.school,
                              color: Colors.deepPurple),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Dosen wajib diisi'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      InkWell(
                        onTap: _pickTanggalSeminar,
                        child: InputDecorator(
                          decoration: InputDecoration(
                            labelText: 'Tanggal Seminar',
                            prefixIcon: const Icon(Icons.date_range,
                                color: Colors.deepPurple),
                            filled: true,
                            fillColor: Colors.grey.shade100,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                          ),
                          child: Text(
                            _tanggalSeminar != null
                                ? _tanggalSeminar!
                                    .toLocal()
                                    .toString()
                                    .split(' ')[0]
                                : 'Pilih tanggal',
                            style: TextStyle(
                              color: _tanggalSeminar != null
                                  ? Colors.black
                                  : Colors.grey,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _ruanganCtrl,
                        decoration: InputDecoration(
                          labelText: 'Ruangan Seminar',
                          prefixIcon: const Icon(Icons.meeting_room,
                              color: Colors.deepPurple),
                          filled: true,
                          fillColor: Colors.grey.shade100,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Ruangan wajib diisi'
                            : null,
                      ),
                      const SizedBox(height: 16),
                      SwitchListTile(
                        title: const Text(
                          'Berkas Lengkap',
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                        activeColor: Colors.deepPurple,
                        value: _berkasLengkap,
                        onChanged: (value) {
                          setState(() {
                            _berkasLengkap = value;
                          });
                        },
                        secondary: Icon(
                          _berkasLengkap ? Icons.check_circle : Icons.cancel,
                          color: _berkasLengkap ? Colors.green : Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: _simpanPerubahan,
                  icon: const Icon(Icons.save, color: Colors.white),
                  label: const Text(
                    'Simpan Perubahan',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
