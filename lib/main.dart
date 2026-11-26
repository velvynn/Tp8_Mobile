import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'theme_provider.dart'; 

void main() {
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
      builder: (context, themeProvider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Tema & Nama',
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: themeProvider.themeMode,
          home: const HomePage(),
        );
      },
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _nameController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = themeProvider.isDarkMode;
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan Aplikasi'),
        centerTitle: true,
        leading: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                const Text(
                  "Profil Pengguna",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 15),

                Text(
                  themeProvider.userName.isEmpty 
                      ? "Belum ada nama tersimpan" 
                      : "Halo, ${themeProvider.userName}!",
                  style: TextStyle(
                    fontSize: 20, 
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w600
                  ),
                ),
                const SizedBox(height: 15),

                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Ketik Nama Anda',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                const SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.save),
                    label: const Text('SIMPAN NAMA'),
                    onPressed: () {
                      String namaBaru = _nameController.text.trim();
                      
                      if (namaBaru.isNotEmpty) {
                        themeProvider.saveUserName(namaBaru);
                        
                        _nameController.clear();
                        FocusScope.of(context).unfocus();
                        
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Nama berhasil disimpan!')),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Nama tidak boleh kosong!')),
                        );
                      }
                    },
                  ),
                ),

                const Divider(height: 40, thickness: 2), // Garis pembatas

                Icon(
                  isDark ? Icons.dark_mode : Icons.light_mode,
                  size: 80,
                  color: colorScheme.primary,
                ),
                const SizedBox(height: 10),
                Text(
                  isDark ? 'Dark Mode' : 'Light Mode',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 10),
                Card(
                  child: SwitchListTile(
                    secondary: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
                    title: Text(isDark ? 'Mode Gelap Aktif' : 'Mode Gelap Mati'),
                    value: isDark,
                    onChanged: (value) {
                      themeProvider.toggleTheme(value);
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}