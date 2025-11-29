import 'package:application/helper/colors.dart';
import 'package:application/widgets/transaction_card.dart';
import 'package:flutter/material.dart';

class CardScreen extends StatefulWidget {
  const CardScreen({super.key});

  @override
  State<CardScreen> createState() => _CardScreenState();
}

class _CardScreenState extends State<CardScreen> {
  @override
  Widget build(BuildContext context) {
    final resHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, size: 25, color: Colors.white),
        ),
        actions: [Icon(Icons.more_vert, size: 25, color: Colors.white)],
      ),
      body: ListView(
        padding: const EdgeInsets.only(left: 10, right: 10),
        children: [
          SizedBox(height: resHeight * 0.025),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Votre carte",
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  Text(
                    "Vous avez 3 cartes actives",
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
              MaterialButton(
                onPressed: () {},
                color: Color(0xffffd674),
                textColor: Colors.black,
                shape: CircleBorder(),
                padding: EdgeInsets.all(8.0),
                minWidth: 0,
                child: Icon(Icons.add, size: 30),
              ),
            ],
          ),
          SizedBox(height: resHeight * 0.025),

          Container(
            decoration: BoxDecoration(
              color: kprimarycolor,
              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image.asset('assets/images/chip.png', width: 50),
                  SizedBox(height: 10),
                  Text(
                    "4562 1122 4595 7852",
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  Text(
                    "Boris Johnson",
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Date d'expiration",
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          Text(
                            "11/2030",
                            style: Theme.of(context).textTheme.titleSmall,
                          ),
                        ],
                      ),
                      Image.asset('assets/images/mastercard.png', width: 50),
                    ],
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: resHeight * 0.025),

          TransactionCard(
            amount: "-2000",
            date: "June 14",
            image: 'assets/images/burger.png',
            title: "KFC",
          ),

          SizedBox(height: resHeight * 0.015),

          TransactionCard(
            amount: "+30000",
            date: "June 28",
            image: 'assets/images/paypal.png',
            title: "Paypal",
          ),

          SizedBox(height: resHeight * 0.015),

          TransactionCard(
            amount: "-6500",
            date: "Aug 28",
            image: 'assets/images/maintenance.png',
            title: "Maintenance",
          ),
        ],
      ),
    );
  }
}
