import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:go_router/go_router.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  final MobileScannerController controller = MobileScannerController();
  bool isScanned = false;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _handleBarcode(BarcodeCapture capture) {
    if (isScanned) return;

    final List<Barcode> barcodes = capture.barcodes;
    for (final barcode in barcodes) {
      final String? code = barcode.rawValue;
      if (code != null) {
        setState(() {
          isScanned = true;
        });
        
        // Parse the QR code
        String trackingNumber = code;
        if (code.contains('/track/')) {
          try {
            final uri = Uri.parse(code);
            // Assume URL like https://slug.transittrack.com/track/ABC123
            // Path segments: ['track', 'ABC123'] (if base is root)
            // If full URL: https://slug.domain.com/track/ABC123
            final segments = uri.pathSegments;
            final trackIndex = segments.indexOf('track');
            if (trackIndex != -1 && trackIndex + 1 < segments.length) {
              trackingNumber = segments[trackIndex + 1];
            }
          } catch (e) {
            // Fallback to raw code if parsing fails
          }
        }

        context.push('/track/$trackingNumber').then((_) {
          // Reset scan state when returning
          if (mounted) {
            setState(() {
              isScanned = false;
            });
          }
        });
        return;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scanner un QR Code')),
      body: MobileScanner(
        controller: controller,
        onDetect: _handleBarcode,
      ),
    );
  }
}
