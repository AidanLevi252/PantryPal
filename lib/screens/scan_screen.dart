import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import 'item_screen.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  bool _scanned = false;

  void _onDetect(BarcodeCapture capture) {
    if (_scanned) return;

    final barcodes = capture.barcodes;

    if (barcodes.isEmpty) return;

    final code = barcodes.first.rawValue;

    if (code == null || code.isEmpty) return;

    _scanned = true;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => AddItemScreen(scannedBarcode: code)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Scan Barcode")),
      body: MobileScanner(onDetect: _onDetect),
    );
  }
}
