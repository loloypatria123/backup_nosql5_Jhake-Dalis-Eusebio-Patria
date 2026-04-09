import 'package:flutter/material.dart';
import 'dart:html' as html;

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: BackupScreen()),
  );
}

class BackupScreen extends StatefulWidget {
  const BackupScreen({super.key});

  @override
  State<BackupScreen> createState() => _BackupScreenState();
}

class _BackupScreenState extends State<BackupScreen> {
  String _status = "Ready to Backup NoSQL Database";

  void _startBackup() {
    setState(() {
      _status = "Requesting backup...";
    });

    const String url = "http://127.0.0.1:8000/download-student-backup";

    html.AnchorElement(href: url)
      ..setAttribute("download", "student_backup.gz")
      ..click();

    setState(() {
      _status = "Backup started! Check downloads.";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Database Backup")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_status),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: _startBackup,
              child: const Text("Backup MongoDB"),
            ),
          ],
        ),
      ),
    );
  }
}
