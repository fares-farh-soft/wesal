import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:wesal_app/view/add_friends/add_friends.dart';

class QRScanPage extends StatefulWidget {
  const QRScanPage({super.key});

  @override
  State<QRScanPage> createState() => _QRScanPageState();
}

class _QRScanPageState extends State<QRScanPage> {
  MobileScannerController cameraController = MobileScannerController();

  @override
  void initState() {
    super.initState();
    _requestCameraPermission();
  }

  Future<void> _requestCameraPermission() async {
    var status = await Permission.camera.status;
    if (!status.isGranted) {
      await Permission.camera.request();
    }
  }

  bool isScanned = false;
  bool isErrorShown = false; // فلاج للرسالة

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('QR Scanner'),
        actions: [
          IconButton(
            icon: const Icon(Icons.flip_camera_ios),
            onPressed: () => cameraController.switchCamera(),
          ),
          IconButton(
            icon: const Icon(Icons.flash_on),
            onPressed: () => cameraController.toggleTorch(),
          ),
        ],
      ),
      body: MobileScanner(
        controller: cameraController,
        fit: BoxFit.cover,

        onDetect: (capture) {
          if (isScanned || isErrorShown) return;

          final List<Barcode> barcodes = capture.barcodes;
          for (final barcode in barcodes) {
            final String? code = barcode.rawValue;

            if (code != null && RegExp(r'^\d+$').hasMatch(code)) {
              isScanned = true;
              debugPrint('QR Data: $code');
              cameraController.stop();

              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => AddFriends(code: code)),
              );
            } else {
              isErrorShown = true; // عشان الرسالة تظهر مرة واحدة
              debugPrint('الكود غير رقمي: $code');
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('الرجاء مسح كود يحتوي على أرقام فقط'),
                ),
              );

              // إعادة السماح بعد 2 ثانية مثلاً
              Future.delayed(const Duration(seconds: 5), () {
                isErrorShown = false;
                cameraController.start();
              });
            }
          }
        },
      ),
    );
  }
}
