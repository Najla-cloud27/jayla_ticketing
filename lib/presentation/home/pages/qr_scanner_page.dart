// import 'package:esc_pos_utils_plus/esc_pos_utils_plus.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:jayla_ticketing/core/core.dart';
// import 'package:jayla_ticketing/presentation/home/model/product_model.dart';
// import 'package:jayla_ticketing/presentation/home/pages/order_detail_page.dart';
// import 'package:mobile_scanner/mobile_scanner.dart';

// class QrScannerPage extends StatefulWidget {
//   const QrScannerPage({super.key});

//   @override
//   State<QrScannerPage> createState() => _QrScannerPageState();
// }

// class _QrScannerPageState extends State<QrScannerPage> {
//   Barcode? _barcode;

//   void _handleBarcode(BarcodeCapture barcodes) {
//     if (mounted) {
//       _barcode = barcodes.barcodes.firstOrNull;
//       if (_barcode != null) {
//         debugPrint('Barcode: ${_barcode!.displayValue}');
//         context.pushReplacement(OrderDetailPage(dataProduks: produks));
//       }
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         centerTitle: true,
//         title: Text(
//           'Qr Scanner',
//           style: TextStyle(
//             color: AppColors.primary,
//             fontWeight: FontWeight.w700,
//           ),
//         ),
//         leading: GestureDetector(
//           onTap: () => context.pop(),
//           child: Padding(
//             padding: EdgeInsets.all(8),
//             child: Assets.images.back.image(),
//           ),
//         ),
//       ),
//       body: MobileScanner(onDetect: _handleBarcode,),
//     );
//   }
// }
