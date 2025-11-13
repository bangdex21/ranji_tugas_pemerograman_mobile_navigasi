// lib/main.dart
import 'package:flutter/material.dart';

void main() {
  runApp(const StudentFormApp());
}

class StudentFormApp extends StatelessWidget {
  const StudentFormApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Formulir Mahasiswa - Tugas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo, brightness: Brightness.dark),
        useMaterial3: true,
      ),
      home: const WebScaffold(child: HomePage()),
    );
  }
}

/// WebScaffold: menambahkan navbar & footer sederhana untuk tampilan web
class WebScaffold extends StatelessWidget {
  final Widget child;
  const WebScaffold({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const TopNavBar(),
          Expanded(child: child),
          const FooterBar(),
        ],
      ),
    );
  }
}

class TopNavBar extends StatelessWidget {
  const TopNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 3,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        constraints: const BoxConstraints(maxHeight: 70),
        child: Row(
          children: [
            const Icon(Icons.school, size: 32),
            const SizedBox(width: 8),
            const Text('Portal Tugas - PTI', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const Spacer(),
            // Simple nav buttons
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const WebScaffold(child: HomePage())));
              },
              child: const Text('Home'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const WebScaffold(child: FormPage())));
              },
              child: const Text('Form Mahasiswa'),
            ),
            TextButton(
              onPressed: () {
                // go to a blank About or Document page — use Home for simplicity
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Versi tugas: Navigasi & Form')));
              },
              child: const Text('Info'),
            ),
          ],
        ),
      ),
    );
  }
}

class FooterBar extends StatelessWidget {
  const FooterBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.indigo.shade50,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      child: Row(
        children: [
          const Text('© 2025 - Universitas Muhammadiyah Tasikmalaya'),
          const Spacer(),
          Text('Dibuat untuk tugas: Navigasi, State, Validasi', style: TextStyle(color: Colors.indigo.shade700)),
        ],
      ),
    );
  }
}

// ------------------ HOME PAGE ------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // responsive center card
    return SingleChildScrollView(
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 920),
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text('Aplikasi Formulir Mahasiswa', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      const Text(
                        'Contoh aplikasi untuk memenuhi tugas: Navigasi, State Management, dan Validasi Form.\n'
                        'Klik tombol di bawah untuk mengisi data mahasiswa.',
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 18),
                      Wrap(
                        spacing: 12,
                        children: [
                          ElevatedButton.icon(
                            icon: const Icon(Icons.input),
                            label: const Text('Buka Form'),
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (_) => const WebScaffold(child: FormPage())));
                            },
                          ),
                          OutlinedButton.icon(
                            icon: const Icon(Icons.picture_as_pdf),
                            label: const Text('Unduh Laporan (PDF)'),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Laporan sudah dibuat (lokal). Unggah ke GitHub).')));
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              // quick feature cards
              GridView.count(
                crossAxisCount: MediaQuery.of(context).size.width > 700 ? 3 : 1,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 3,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                children: const [
                  FeatureTile(icon: Icons.navigation, title: 'Navigasi', subtitle: 'push & pop antar halaman'),
                  FeatureTile(icon: Icons.update, title: 'State', subtitle: 'Live preview dengan setState()'),
                  FeatureTile(icon: Icons.verified, title: 'Validasi', subtitle: 'Aturan ganda setiap field'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const FeatureTile({required this.icon, required this.title, required this.subtitle, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        child: Row(
          children: [
            Icon(icon, size: 28, color: Theme.of(context).colorScheme.primary),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(subtitle, style: const TextStyle(fontSize: 12)),
              ],
            )
          ],
        ),
      ),
    );
  }
}

// ------------------ FORM PAGE ------------------
class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _nimCtrl = TextEditingController();
  final TextEditingController _emailCtrl = TextEditingController();
  final TextEditingController _ageCtrl = TextEditingController();

  // Live preview values
  String previewName = '';
  String previewNIM = '';
  String previewEmail = '';
  String previewAge = '';

  @override
  void initState() {
    super.initState();
    _nameCtrl.addListener(() => setState(() => previewName = _nameCtrl.text));
    _nimCtrl.addListener(() => setState(() => previewNIM = _nimCtrl.text));
    _emailCtrl.addListener(() => setState(() => previewEmail = _emailCtrl.text));
    _ageCtrl.addListener(() => setState(() => previewAge = _ageCtrl.text));
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _nimCtrl.dispose();
    _emailCtrl.dispose();
    _ageCtrl.dispose();
    super.dispose();
  }

  // Validations: each field has at least 2 rules
  String? _validateName(String? v) {
    if (v == null || v.trim().isEmpty) return 'Nama wajib diisi';
    if (v.trim().length < 3) return 'Nama minimal 3 karakter';
    if (v.trim().length > 50) return 'Nama terlalu panjang';
    return null;
  }

  String? _validateNIM(String? v) {
    if (v == null || v.trim().isEmpty) return 'NIM wajib diisi';
    final pattern = RegExp(r'^[0-9]{8,12}$'); // angka 8-12 digit
    if (!pattern.hasMatch(v.trim())) return 'NIM harus berupa 8-12 digit angka';
    return null;
  }

  String? _validateEmail(String? v) {
    if (v == null || v.trim().isEmpty) return 'Email wajib diisi';
    final rx = RegExp(r'^[\w\.-]+@[\w\.-]+\.[a-zA-Z]{2,}$');
    if (!rx.hasMatch(v.trim())) return 'Format email tidak valid';
    if (v.trim().length > 60) return 'Email terlalu panjang';
    return null;
  }

  String? _validateAge(String? v) {
    if (v == null || v.trim().isEmpty) return 'Umur wajib diisi';
    final n = int.tryParse(v.trim());
    if (n == null) return 'Umur harus angka';
    if (n <= 0 || n > 120) return 'Umur tidak realistis';
    return null;
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    _nameCtrl.clear();
    _nimCtrl.clear();
    _emailCtrl.clear();
    _ageCtrl.clear();
    setState(() {
      previewName = '';
      previewNIM = '';
      previewEmail = '';
      previewAge = '';
    });
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Form dikosongkan')));
  }

  Future<void> _submit() async {
    // validasi
    if (!(_formKey.currentState?.validate() ?? false)) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Periksa kembali input Anda')));
      return;
    }

    // konfirmasi
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Konfirmasi Pengiriman'),
        content: const Text('Kirim data mahasiswa ke halaman hasil?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Batal')),
          ElevatedButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Kirim')),
        ],
      ),
    );

    if (ok != true) return;

    // navigasi ke ResultPage (kirim data)
    Navigator.push(context, MaterialPageRoute(builder: (_) => WebScaffold(child: ResultPage(
      name: previewName.trim(),
      nim: previewNIM.trim(),
      email: previewEmail.trim(),
      age: previewAge.trim(),
    ))));
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 920),
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              // header card
              Card(
                elevation: 3,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const Icon(Icons.app_registration, size: 48),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text('Formulir Pendaftaran Mahasiswa', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            SizedBox(height: 4),
                            Text('Isi data di bawah dengan benar. Semua field wajib diisi.'),
                          ],
                        ),
                      ),
                      OutlinedButton.icon(
                        onPressed: _resetForm,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Reset Cepat'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              // layout dua kolom responsif: form + preview
              LayoutBuilder(builder: (context, constraints) {
                final wide = constraints.maxWidth > 760;
                return Flex(
                  direction: wide ? Axis.horizontal : Axis.vertical,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // left: form
                    Expanded(
                      flex: 3,
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              children: [
                                TextFormField(
                                  controller: _nameCtrl,
                                  decoration: const InputDecoration(
                                    labelText: 'Nama Lengkap',
                                    hintText: 'Contoh: Budi Santoso',
                                    prefixIcon: Icon(Icons.person),
                                  ),
                                  validator: _validateName,
                                  textInputAction: TextInputAction.next,
                                ),
                                const SizedBox(height: 12),
                                TextFormField(
                                  controller: _nimCtrl,
                                  decoration: const InputDecoration(
                                    labelText: 'NIM',
                                    hintText: 'Contoh: 20012345',
                                    prefixIcon: Icon(Icons.confirmation_number),
                                  ),
                                  validator: _validateNIM,
                                  keyboardType: TextInputType.number,
                                  textInputAction: TextInputAction.next,
                                ),
                                const SizedBox(height: 12),
                                TextFormField(
                                  controller: _emailCtrl,
                                  decoration: const InputDecoration(
                                    labelText: 'Email',
                                    hintText: 'Contoh: nama@domain.com',
                                    prefixIcon: Icon(Icons.email),
                                  ),
                                  validator: _validateEmail,
                                  keyboardType: TextInputType.emailAddress,
                                  textInputAction: TextInputAction.next,
                                ),
                                const SizedBox(height: 12),
                                TextFormField(
                                  controller: _ageCtrl,
                                  decoration: const InputDecoration(
                                    labelText: 'Umur',
                                    hintText: 'Contoh: 20',
                                    prefixIcon: Icon(Icons.calendar_today),
                                  ),
                                  validator: _validateAge,
                                  keyboardType: TextInputType.number,
                                  textInputAction: TextInputAction.done,
                                ),
                                const SizedBox(height: 18),
                                Row(
                                  children: [
                                    Expanded(
                                      child: ElevatedButton.icon(
                                        onPressed: _submit,
                                        icon: const Icon(Icons.send),
                                        label: const Text('Kirim'),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: OutlinedButton.icon(
                                        onPressed: _resetForm,
                                        icon: const Icon(Icons.delete_outline),
                                        label: const Text('Kosongkan'),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 16, height: 16),

                    // right: live preview
                    Expanded(
                      flex: 2,
                      child: Column(
                        children: [
                          Card(
                            elevation: 2,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Preview Langsung', style: TextStyle(fontWeight: FontWeight.bold)),
                                  const SizedBox(height: 8),
                                  InfoRow(label: 'Nama', value: previewName),
                                  InfoRow(label: 'NIM', value: previewNIM),
                                  InfoRow(label: 'Email', value: previewEmail),
                                  InfoRow(label: 'Umur', value: previewAge),
                                  const SizedBox(height: 8),
                                  Text('Status Validasi:', style: TextStyle(fontWeight: FontWeight.w600, color: Colors.indigo.shade700)),
                                  const SizedBox(height: 6),
                                  // show simple validation flags
                                  ValidationFlag(text: 'Nama valid', valid: _validateName(previewName) == null),
                                  ValidationFlag(text: 'NIM valid', valid: _validateNIM(previewNIM) == null),
                                  ValidationFlag(text: 'Email valid', valid: _validateEmail(previewEmail) == null),
                                  ValidationFlag(text: 'Umur valid', valid: _validateAge(previewAge) == null),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          // small tips card
                          Card(
                            color: const Color.fromARGB(255, 242, 244, 245),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text('Tips Pengisian', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black)),
                                  SizedBox(height: 6),
                                  Text('- Pastikan email aktif.\n- NIM menggunakan angka (8-12 digit).', style: TextStyle(color: Colors.black)),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

// small widgets
class InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const InfoRow({required this.label, required this.value, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(width: 70, child: Text('$label:')),
          Expanded(child: Text(value.isEmpty ? '-' : value, overflow: TextOverflow.ellipsis)),
        ],
      ),
    );
  }
}

class ValidationFlag extends StatelessWidget {
  final String text;
  final bool valid;
  const ValidationFlag({required this.text, required this.valid, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(valid ? Icons.check_circle : Icons.cancel, size: 16, color: valid ? Colors.green : Colors.red),
        const SizedBox(width: 6),
        Text(text),
      ],
    );
  }
}

// ------------------ RESULT PAGE ------------------
class ResultPage extends StatelessWidget {
  final String name;
  final String nim;
  final String email;
  final String age;

  const ResultPage({required this.name, required this.nim, required this.email, required this.age, super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 920),
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Card(
                color: Colors.black,
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text('Hasil Input Mahasiswa', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 12),
                      InfoRow(label: 'Nama', value: name),
                      InfoRow(label: 'NIM', value: nim),
                      InfoRow(label: 'Email', value: email),
                      InfoRow(label: 'Umur', value: age),
                      const SizedBox(height: 18),
                      Wrap(
                        spacing: 10,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Data tersimpan: $name | $nim')));
                            },
                            icon: const Icon(Icons.save),
                            label: const Text('Simpan (simulasi)'),
                          ),
                          OutlinedButton.icon(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.arrow_back),
                            label: const Text('Kembali'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    children: [
                      const Text('Catatan Penilaian', style: TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      const Text('- Implementasi navigasi (push/pop).'),
                      const Text('- State management via setState().'),
                      const Text('- Validasi tiap field dengan minimal dua aturan.'),
                      const Text('- Reset form & notifikasi (SnackBar, AlertDialog).'),
                    ],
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
