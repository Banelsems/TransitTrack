/// Écran de scan QR Code pour le suivi de colis.
///
/// Utilise la caméra de l'appareil via [MobileScanner] pour détecter
/// les QR codes contenant un numéro de suivi TransitTrack. Une fois
/// un code valide détecté, l'utilisateur est redirigé vers l'écran
/// de suivi correspondant.
///
/// Le scanner est automatiquement arrêté après la première détection
/// pour éviter les navigations multiples.
library;

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

/// Écran de scan QR Code.
///
/// Affiche un flux caméra plein écran avec détection automatique
/// des codes-barres et QR codes.
class ScanScreen extends StatefulWidget {
  /// Crée une instance de [ScanScreen].
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  /// Contrôleur du scanner caméra.
  final MobileScannerController controller = MobileScannerController();

  /// Indique si un code a déjà été détecté (évite les doublons).
  bool _detected = false;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  /// Traite les codes-barres détectés par le scanner.
  ///
  /// Extrait la valeur du premier code détecté et navigue vers
  /// l'écran de suivi. Le flag [_detected] empêche les navigations
  /// multiples si plusieurs frames détectent le même code.
  void _handleBarcode(BarcodeCapture capture) {
    if (_detected) return;

    for (final barcode in capture.barcodes) {
      final value = barcode.rawValue;
      if (value != null && value.isNotEmpty) {
        _detected = true;
        controller.stop();
        context.push('/track/$value');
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
