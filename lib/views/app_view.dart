import 'package:flutter/material.dart';
import '../models/app_model.dart';

class AppView extends StatefulWidget {
  const AppView({super.key});

  @override
  State<AppView> createState() => _AppViewState();
}

class _AppViewState extends State<AppView> {
  final AppModel _app = AppModel();

  Color _getWarnaNilai() {
    if (_app.isNol) return Colors.grey;
    return _app.isPositif ? Colors.green : Colors.red;
  }

  String _getStatusText() {
    if (_app.isNol) return 'Nol';
    return _app.isPositif ? 'Positif' : 'Negatif';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aplikasi Counter'),
        backgroundColor: Colors.blue,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                _app.reset();
              });
            },
          ),
        ],
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Nilai Saat Ini:',
              style: TextStyle(fontSize: 24, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                color: _getWarnaNilai(),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: _getWarnaNilai().withOpacity(0.3),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Text(
                '${_app.nilai}',
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              _getStatusText(),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w500,
                color: _getWarnaNilai(),
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          // FAB Tambah
          FloatingActionButton(
            onPressed: () {
              setState(() {
                _app.tambah();
              });
            },
            heroTag: 'tambah',
            tooltip: 'Tambah',
            backgroundColor: Colors.green,
            child: const Icon(Icons.add, size: 30),
          ),
          const SizedBox(height: 16),

          // FAB Kurang
          FloatingActionButton(
            onPressed: () {
              setState(() {
                _app.kurang();
              });
            },
            heroTag: 'kurang',
            tooltip: 'Kurang',
            backgroundColor: Colors.red,
            child: const Icon(Icons.remove, size: 30),
          ),
        ],
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}
