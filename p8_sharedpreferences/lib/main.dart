import 'package:flutter/material.dart';
import 'package:p8_sharedpreferences/theme_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, tema, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Theme Demo',
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: tema.themeMode,
          home: HomePage(),
        );
      },
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.settings),
        title: Text('Theme Setting'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 20,),
            Card(
              child: Padding(
                padding: EdgeInsets.all(50),
                child: Column(
                  children: [
                    Icon(
                      isDark ? Icons.dark_mode : Icons.light_mode,
                      size: 50,
                      color: isDark ? Colors.grey : Colors.orange,
                    ),
                    SizedBox(height: 15,),
                    Text(isDark ? 'Dark Mode' : 'Light Mode',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: .bold
                    ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15,),
            Card(
              child: SwitchListTile(
                title: Text('Mode Hitam'),
                subtitle: Text(isDark ? 'Aktif' : 'Non Aktif'),
                value: isDark,
                onChanged: (value) {
                  Provider.of<ThemeProvider>(context, listen: false).toggleTheme(value);
                },
              ),
            ),
            // ===== TAMBAHAN: form nama pengguna =====
            SizedBox(height: 15,),
            NamaCard(),
          ],
        ),
      ),
    );
  }
}

// ===== TAMBAHAN: widget input nama + tampilan nama tersimpan =====
class NamaCard extends StatefulWidget {
  const NamaCard({super.key});

  @override
  State<NamaCard> createState() => _NamaCardState();
}

class _NamaCardState extends State<NamaCard> {
  final _namaController = TextEditingController();

  @override
  void dispose() {
    _namaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final nama = Provider.of<ThemeProvider>(context).nama;

    return SizedBox(
      width: double.infinity,
      child: Card(
        margin: EdgeInsets.symmetric(horizontal: 16),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            children: [
              Text(
                nama.isEmpty ? 'Belum ada nama tersimpan' : 'Halo, $nama!',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 15,),
              TextField(
                controller: _namaController,
                decoration: InputDecoration(
                  labelText: 'Nama Pengguna',
                  prefixIcon: Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              SizedBox(height: 15,),
              ElevatedButton(
                onPressed: () {
                  final input = _namaController.text.trim();
                  if (input.isEmpty) return;
                  Provider.of<ThemeProvider>(context, listen: false).simpanNama(input);
                  _namaController.clear();
                  FocusScope.of(context).unfocus();
                },
                child: Text('Simpan Nama'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}