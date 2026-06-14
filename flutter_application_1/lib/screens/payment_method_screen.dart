import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/appbar_doctors.dart';
import 'package:flutter_application_1/widgets/payment_option.dart';
import 'package:go_router/go_router.dart';

class PaymentMethodScreen extends StatefulWidget {
  const PaymentMethodScreen({super.key});

  @override
  State<PaymentMethodScreen> createState() => _PaymentMethodScreenState();
}

class _PaymentMethodScreenState extends State<PaymentMethodScreen> {
  int _selectedMethod = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppbarDoctorsScreens(
        heading: 'Payment Method',
        showDoctorsButtons: false,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Credit & Debit Card',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () => context.pushNamed('add_card'),
              child: PaymentOption(
                img: 'assets/images/icons/credit_card.svg',
                text: 'Add New Card',
                selected: _selectedMethod == 0,
                onTap: () => setState(() => _selectedMethod = 0),
              ),
            ),
            const SizedBox(height: 44),
            const Text(
              'More Payment Option',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
            ),
            const SizedBox(height: 12),
            PaymentOption(
              img: 'assets/images/icons/credit_card.svg',
              text: 'Apple Play',
              selected: _selectedMethod == 1,
              onTap: () => setState(() => _selectedMethod = 1),
            ),
            const SizedBox(height: 10),
            PaymentOption(
              img: 'assets/images/icons/credit_card.svg',
              text: 'PayPal',
              selected: _selectedMethod == 2,
              onTap: () => setState(() => _selectedMethod = 2),
            ),
            const SizedBox(height: 10),
            PaymentOption(
              img: 'assets/images/icons/credit_card.svg',
              text: 'Google Play',
              selected: _selectedMethod == 3,
              onTap: () => setState(() => _selectedMethod = 3),
            ),
          ],
        ),
      ),
    );
  }
}
