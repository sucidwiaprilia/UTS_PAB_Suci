import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Halaman utama (dashboard) setelah pengguna berhasil login.
///
/// Menampilkan ringkasan, statistik, dan daftar kegiatan mendatang.
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // State untuk melacak tanggal yang dipilih di kalender pop-up.
  late DateTime _selectedDate;
  late DateTime _focusedDate;

  @override
  void initState() {
    super.initState();
    _selectedDate = DateTime.now();
    _focusedDate = DateTime.now();
  }

  /// Menampilkan dialog `showDatePicker` bawaan dengan tema aplikasi.
  Future<void> _showCalendarPopup(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      // Menerapkan tema aplikasi ke dialog kalender.
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
              primary: Theme.of(context).colorScheme.primary,
              onPrimary: Colors.white,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null && pickedDate != _selectedDate) {
      setState(() {
        _selectedDate = pickedDate;
        _focusedDate = pickedDate;
        // TODO: Tambahkan logika untuk memfilter daftar kegiatan
        // berdasarkan `_selectedDate` yang baru.
      });
    }
  }

  /// Widget untuk kartu header gradient yang menampilkan sapaan dan tanggal.
  Widget _buildHeaderCard(BuildContext context) {
    final theme = Theme.of(context);
    final String formattedDate = DateFormat(
      'EEEE, d MMMM',
      'id_ID',
    ).format(DateTime.now());

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [
            theme.colorScheme.primary,
            theme.colorScheme.primary.withOpacity(0.7),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            formattedDate,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Anda punya 3 kegiatan hari ini', // Data dummy
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  /// Widget container untuk elemen non-agenda (motivasi, statistik).
  Widget _buildCreativeSpace(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        // Kartu Motivasi
        Card(
          child: ListTile(
            leading: Icon(
              Icons.format_quote_rounded,
              color: theme.colorScheme.primary,
              size: 28,
            ),
            title: const Text(
              "Kamu tidak perlu menjadi luar biasa untuk memulai, tapi kamu harus memulai untuk menjadi luar biasa.",
              style: TextStyle(fontStyle: FontStyle.italic, height: 1.4),
            ),
            subtitle: const Padding(
              padding: EdgeInsets.only(top: 8.0),
              child: Text(
                "- Zig Ziglar",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Kartu Statistik
        Row(
          children: [
            _buildStatCard(
              context,
              count: "5",
              title: "Selesai",
              icon: Icons.check_circle_rounded,
              color: Colors.green.shade400,
            ),
            const SizedBox(width: 16),
            _buildStatCard(
              context,
              count: "2",
              title: "Menunggu",
              icon: Icons.hourglass_top_rounded,
              color: Colors.orange.shade400,
            ),
          ],
        ),
      ],
    );
  }

  /// Widget helper untuk kartu statistik individual (Selesai, Menunggu).
  Widget _buildStatCard(
    BuildContext context, {
    required String count,
    required String title,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Icon(icon, color: color, size: 32),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    count,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(title, style: TextStyle(color: Colors.grey.shade600)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Menampilkan bottom sheet modal untuk formulir 'Tambah Kegiatan Baru'.
  void _showTambahKegiatanSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Memastikan sheet aman dari keyboard
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        // Menampilkan widget _TambahKegiatanSheet yang stateful.
        return _TambahKegiatanSheet();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.calendar_month_rounded),
            tooltip: 'Buka Kalender',
            onPressed: () {
              _showCalendarPopup(context);
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout_rounded),
            tooltip: 'Logout',
            onPressed: () {
              Navigator.pushReplacementNamed(context, '/');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeaderCard(context),
            const SizedBox(height: 20),

            _buildCreativeSpace(context),

            const SizedBox(height: 24),
            Text(
              'Kegiatan Akan Datang',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),

            _buildActivityTile(
              context,
              title: 'Rapat Proyek EduPlanner',
              time: '10:00 - 11:30',
              icon: Icons.work_outline_rounded,
              color: Theme.of(context).colorScheme.primary,
            ),
            _buildActivityTile(
              context,
              title: 'Belajar Flutter State Management',
              time: '13:00 - 15:00',
              icon: Icons.laptop_mac_rounded,
              color: Colors.teal.shade300,
            ),
            _buildActivityTile(
              context,
              title: 'Presentasi UI/UX',
              time: 'Besok, 09:00',
              icon: Icons.slideshow_rounded,
              color: Colors.purple.shade200,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Memanggil fungsi untuk menampilkan bottom sheet.
          _showTambahKegiatanSheet(context);
        },
        tooltip: 'Tambah Kegiatan',
        child: const Icon(Icons.add_rounded),
      ),
    );
  }

  /// Widget helper untuk satu item dalam daftar 'Kegiatan Akan Datang'.
  Widget _buildActivityTile(
    BuildContext context, {
    required String title,
    required String time,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withOpacity(0.1),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(time),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          Navigator.pushNamed(context, '/detail');
        },
      ),
    );
  }
}

//--- Formulir Bottom Sheet ---

/// Widget stateful internal untuk formulir di dalam bottom sheet.
///
/// Dibuat stateful untuk mengelola [TextEditingController] dan state
/// untuk pemilih tanggal/waktu.
class _TambahKegiatanSheet extends StatefulWidget {
  @override
  State<_TambahKegiatanSheet> createState() => _TambahKegiatanSheetState();
}

class _TambahKegiatanSheetState extends State<_TambahKegiatanSheet> {
  // Controller untuk setiap field input teks.
  final _judulController = TextEditingController();
  final _lokasiController = TextEditingController();
  final _deskripsiController = TextEditingController();

  // State untuk menyimpan tanggal dan waktu yang dipilih.
  DateTime? _selectedDate;
  TimeOfDay? _startTime;
  TimeOfDay? _endTime;

  @override
  void dispose() {
    // Membersihkan controller saat widget di-dispose.
    _judulController.dispose();
    _lokasiController.dispose();
    _deskripsiController.dispose();
    super.dispose();
  }

  /// Menampilkan dialog pemilih tanggal (showDatePicker).
  Future<void> _pickDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
              primary: Theme.of(context).colorScheme.primary,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null && pickedDate != _selectedDate) {
      setState(() {
        _selectedDate = pickedDate;
      });
    }
  }

  /// Menampilkan dialog pemilih waktu (showTimePicker).
  ///
  /// [isStartTime] digunakan untuk menentukan apakah state `_startTime`
  /// atau `_endTime` yang perlu diperbarui.
  Future<void> _pickTime(BuildContext context, bool isStartTime) async {
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
              primary: Theme.of(context).colorScheme.primary,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedTime != null) {
      setState(() {
        if (isStartTime) {
          _startTime = pickedTime;
        } else {
          _endTime = pickedTime;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Formulir dibungkus dengan Padding untuk merespons keyboard.
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
        top: 24,
        left: 24,
        right: 24,
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Tambah Kegiatan Baru',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 24),

            TextField(
              controller: _judulController,
              decoration: const InputDecoration(
                labelText: 'Judul Kegiatan',
                prefixIcon: Icon(Icons.title_rounded),
              ),
            ),
            const SizedBox(height: 16),

            Text(
              'Waktu',
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(color: Colors.grey.shade600),
            ),
            ListTile(
              leading: Icon(
                Icons.calendar_today_rounded,
                color: Theme.of(context).colorScheme.primary,
              ),
              title: Text(
                _selectedDate == null
                    ? 'Pilih Tanggal'
                    : DateFormat(
                        'EEEE, d MMM y',
                        'id_ID',
                      ).format(_selectedDate!),
              ),
              onTap: () => _pickDate(context),
            ),
            Row(
              children: [
                Expanded(
                  child: ListTile(
                    leading: Icon(
                      Icons.access_time_rounded,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    title: Text(
                      _startTime == null
                          ? 'Mulai'
                          : _startTime!.format(context),
                    ),
                    onTap: () => _pickTime(context, true),
                  ),
                ),
                Expanded(
                  child: ListTile(
                    leading: Icon(
                      Icons.access_time_rounded,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    title: Text(
                      _endTime == null ? 'Selesai' : _endTime!.format(context),
                    ),
                    onTap: () => _pickTime(context, false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _lokasiController,
              decoration: const InputDecoration(
                labelText: 'Lokasi',
                prefixIcon: Icon(Icons.location_on_rounded),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _deskripsiController,
              decoration: const InputDecoration(
                labelText: 'Deskripsi',
                prefixIcon: Icon(Icons.description_rounded),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 24),

            ElevatedButton(
              onPressed: () {
                // TODO: Implementasi logika simpan data.
                Navigator.pop(context); // Tutup bottom sheet
              },
              child: const Text('Simpan Kegiatan'),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
