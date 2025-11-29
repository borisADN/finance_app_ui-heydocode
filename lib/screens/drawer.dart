import 'package:flutter/material.dart';

class DrawerScreen extends StatelessWidget {
  const DrawerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final resHeight = MediaQuery.of(context).size.height;
    return Container(
      width: double.infinity,
      child: Drawer(
        backgroundColor: Colors.black,
        child: ListView(
          padding: EdgeInsets.only(left: 25, right: 10),
          children: [
            SizedBox(height: resHeight * 0.075),
            Align(
              alignment: Alignment.topRight,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 56, 10, 162),
                  borderRadius: BorderRadius.all(Radius.circular(25)),
                ),
                child: IconButton(
                  style: IconButton.styleFrom(padding: EdgeInsets.all(5)),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.close, color: Colors.white, size: 30),
                ),
              ),
            ),
            Align(
              alignment: Alignment.topLeft,
              child: Container(
                height: 60,
                width: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage("assets/images/my_profile.jpg"),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            SizedBox(height: resHeight * 0.0175),
            Text(
              "Boris Johnson",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Text(
              "Développeur WEB et Mobile Fullstack",
              style: Theme.of(context).textTheme.titleMedium,
            ),
            SizedBox(height: resHeight * 0.04),
            DrawerItem(
              text: "Corporate APP",
              image: 'assets/images/corporation.png',
            ),
            DrawerItem(text: "Sécurité", image: 'assets/images/policeman.png'),
            DrawerItem(
              text: "E-commerce",
              image: 'assets/images/shopping-cart.png',
            ),
            DrawerItem(text: "Restaurants", image: 'assets/images/food.png'),
            DrawerItem(text: "Utilitaires", image: 'assets/images/tools.png'),
            DrawerItem(text: "Scanner", image: 'assets/images/scanner.png'),
          ],
        ),
      ),
    );
  }
}

class DrawerItem extends StatelessWidget {
  final String text;
  final String image;
  const DrawerItem({super.key, required this.text, required this.image});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      onTap: () {
        Navigator.pop(context);
      },
      leading: Image.asset(image, color: Colors.white, width: 30, height: 30),
      title: Text(text, style: Theme.of(context).textTheme.bodyMedium),
    );
  }
}
