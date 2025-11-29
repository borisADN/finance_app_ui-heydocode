import 'package:application/helper/colors.dart';
import 'package:flutter/material.dart';

class TransactionCard extends StatelessWidget {
  final String title;
  final String image;
  final String date;
  final String amount;
  const TransactionCard({
    super.key,
    required this.title,
    required this.image,
    required this.date,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ksecondarycolor,
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: ListTile(
          leading: Image.asset(image, color: Colors.white, width: 30),
          title: Text(title, style: Theme.of(context).textTheme.titleLarge),
          subtitle: Text(date, style: Theme.of(context).textTheme.bodyLarge),
          trailing: Text(amount, style: Theme.of(context).textTheme.bodyLarge),
        ),
      ),
    );
  }
}
