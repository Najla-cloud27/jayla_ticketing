import 'package:flutter/material.dart';
import 'package:jayla_ticketing/core/components/components.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:timer_count_down/timer_count_down.dart';


class PaymentQrisDialog extends StatelessWidget {
  const PaymentQrisDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('Scan QR Code to pay'),
          SpaceHeight(24),
          InkWell(
            onTap: () {},
            child: SizedBox(
              height: 200,
              width: 200,
              child: QrImageView(
                data: 'bayar-qris',
                version: QrVersions.auto,
                size: 100,
              ),
            ),
          ),
          SpaceHeight(24),
          Countdown(
            seconds: 60,
            build: (context, time) => Text.rich(
              TextSpan(
                text: 'QR Code expires in ',
                children: [
                  TextSpan(
                    text: '$time seconds',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
              )
          )
        ],
      ),
    );
  }
}