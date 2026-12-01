import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:landtrust_app/modules/auth/widgets/payment_info_box.dart';

void main() {
  testWidgets('PaymentInfoBox renders with copy button', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(
        body: PaymentInfoBox(
          fee: 1000,
          paymentMethods: [
            {'providerName': 'bKash', 'accountNumber': '01711889900', 'accountType': 'Personal'},
          ],
        ),
      ),
    ));
    expect(find.byType(PaymentInfoBox), findsOneWidget);
    expect(find.text('কপি'), findsOneWidget);
  });
}
