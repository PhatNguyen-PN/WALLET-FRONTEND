import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import '../../core/constants.dart';
import '../../widgets/top_bar.dart';

class QrScreen extends StatefulWidget {
  const QrScreen({super.key});
  @override State<QrScreen> createState() => _QrScreenState();
}
class _QrScreenState extends State<QrScreen> {
  final controller = MobileScannerController();
  String? value;

  @override Widget build(BuildContext context) => Scaffold(
    appBar: const VaultTopBar(title: 'Thanh toán QR', back: true),
    body: Column(children: [
      Expanded(child: Stack(fit: StackFit.expand, children: [
        MobileScanner(controller: controller, onDetect: (capture) {
          if (capture.barcodes.isNotEmpty) setState(() => value = capture.barcodes.first.rawValue);
        }),
        Center(child: Container(width: 256, height: 256, decoration: BoxDecoration(border: Border.all(color: AppColors.primary, width: 3), borderRadius: BorderRadius.circular(28)))),
        Positioned(bottom: 30, left: 20, right: 20, child: Text(value == null ? 'Đưa mã QR vào khung quét' : 'Mã: $value', textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w700))),
      ])),
      Container(padding: const EdgeInsets.all(16), color: AppColors.surface, child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
        IconButton(onPressed: () => controller.toggleTorch(), icon: const Icon(Icons.flash_on)),
        const Text('Quét QR', style: TextStyle(fontWeight: FontWeight.w700)),
        IconButton(onPressed: () => controller.switchCamera(), icon: const Icon(Icons.cameraswitch)),
      ])),
    ]),
  );
}
