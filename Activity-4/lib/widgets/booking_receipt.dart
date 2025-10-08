import 'package:flutter/material.dart';

class BookingReceipt extends StatelessWidget {
  final String receiptText;

  const BookingReceipt({Key? key, required this.receiptText}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (receiptText.isEmpty) {
      return SizedBox.shrink();
    }
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16),
      color: Colors.grey[200],
      child: SingleChildScrollView(
        child: Text(
          receiptText,
          style: TextStyle(fontFamily: 'Courier', fontSize: 14),
        ),
      ),
    );
  }
}
