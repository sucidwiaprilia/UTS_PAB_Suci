import 'package:flutter/material.dart';

/// Halaman yang menampilkan detail lengkap dari satu item kegiatan.
///
/// Halaman ini bersifat stateful untuk mengelola status 'reminder' (pengingat)
/// yang dipilih oleh pengguna.
class DetailKegiatanPage extends StatefulWidget {
  const DetailKegiatanPage({super.key});

  @override
  State<DetailKegiatanPage> createState() => _DetailKegiatanPageState();
}

class _DetailKegiatanPageState extends State<DetailKegiatanPage> {
  // Data dummy untuk UI. Dalam aplikasi nyata, data ini akan diterima
  // melalui constructor widget.
  static const String judul = 'Rapat Proyek EduPlanner';
  static const String waktu = 'Senin, 03 Nov 2025, 10:00 - 11:30';
  static const String lokasi = 'Ruang Rapat A, Gedung IT PLN';
  static const String deskripsi =
      'Membahas progres milestone 2 untuk aplikasi EduPlanner. Pastikan membawa laptop dan catatan masing-masing. Akan dihadiri oleh Manajer Proyek.';

  /// Menyimpan nilai pengingat yang dipilih (dalam menit).
  /// 'null' berarti tidak ada pengingat.
  String? _selectedReminder = '15'; // Default 15 menit

  /// Menampilkan bottom sheet modal untuk memilih durasi pengingat.
  void _showReminderOptions(BuildContext context) {
    // Kumpulan opsi pengingat yang tersedia.
    final Map<String, String> reminderOptions = {
      '10': '10 menit sebelumnya',
      '15': '15 menit sebelumnya',
      '30': '30 menit sebelumnya',
      '60': '1 jam sebelumnya',
    };

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Atur Pengingat',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 16),

              // Membuat daftar ListTile dari reminderOptions Map.
              ...reminderOptions.entries.map((entry) {
                return ListTile(
                  leading: Icon(
                    _selectedReminder == entry.key
                        ? Icons.check_circle_rounded
                        : Icons.radio_button_unchecked_rounded,
                    color: _selectedReminder == entry.key
                        ? Theme.of(context).colorScheme.primary
                        : Colors.grey,
                  ),
                  title: Text(entry.value),
                  onTap: () {
                    setState(() {
                      _selectedReminder = entry.key;
                    });
                    Navigator.pop(context);
                  },
                );
              }).toList(),

              // Opsi tambahan untuk 'Tidak ada' pengingat.
              ListTile(
                leading: Icon(
                  _selectedReminder == null
                      ? Icons.check_circle_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: _selectedReminder == null
                      ? Theme.of(context).colorScheme.primary
                      : Colors.grey,
                ),
                title: const Text('Tidak ada'),
                onTap: () {
                  setState(() {
                    _selectedReminder = null;
                  });
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  /// Mengonversi nilai state [_selectedReminder] menjadi teks (String)
  /// yang mudah dibaca oleh pengguna.
  String _getReminderText() {
    if (_selectedReminder == '10') return '10 menit sebelum acara';
    if (_selectedReminder == '15') return '15 menit sebelum acara';
    if (_selectedReminder == '30') return '30 menit sebelum acara';
    if (_selectedReminder == '60') return '1 jam sebelum acara';
    return 'Tidak ada'; // Default jika null
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Kegiatan')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              judul,
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            _buildDetailRow(
              context,
              icon: Icons.access_time_filled_rounded,
              title: 'Waktu',
              content: waktu,
            ),
            _buildDetailRow(
              context,
              icon: Icons.location_on_rounded,
              title: 'Lokasi',
              content: lokasi,
            ),
            _buildDetailRow(
              context,
              icon: Icons.description_rounded,
              title: 'Deskripsi',
              content: deskripsi,
            ),
            const Divider(height: 40),

            // Kartu untuk mengatur pengingat.
            Card(
              elevation: 0,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
              child: ListTile(
                leading: Icon(
                  _selectedReminder != null
                      ? Icons.notifications_active_rounded
                      : Icons.notifications_off_rounded,
                  color: Theme.of(context).colorScheme.primary,
                ),
                title: const Text(
                  'Tambahkan Pengingat',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(_getReminderText()),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  _showReminderOptions(context);
                },
              ),
            ),
            const SizedBox(height: 32),

            // Tombol aksi (Edit & Hapus)
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.edit_rounded),
                    label: const Text('Edit'),
                    onPressed: () {
                      // TODO: Implementasi logika edit
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.delete_outline_rounded),
                    label: const Text('Hapus'),
                    // Menggunakan warna 'error' dari tema untuk aksi destruktif.
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.error,
                      foregroundColor: Theme.of(context).colorScheme.onError,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context); // Kembali ke halaman sebelumnya
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Widget helper untuk membangun baris detail (ikon, judul, konten).
  Widget _buildDetailRow(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Colors.grey.shade600),
                ),
                const SizedBox(height: 4),
                Text(
                  content,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
