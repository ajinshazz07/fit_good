import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ShoppingScreen extends StatelessWidget {
  const ShoppingScreen({super.key});

  Future<void> _launchUrl(BuildContext context, String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open the link')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> categories = [
      {
        "title": "Gym Equipment",
        "icon": Icons.fitness_center,
        "shoppingUrl": "https://www.decathlon.in/",
        "wikiUrl": "https://en.wikipedia.org/wiki/Exercise_equipment"
      },
      {
        "title": "Healthy Food",
        "icon": Icons.fastfood,
        "shoppingUrl": "https://www.bigbasket.com/",
        "wikiUrl": "https://en.wikipedia.org/wiki/Healthy_diet"
      },
      {
        "title": "Fashion",
        "icon": Icons.shopping_bag,
        "shoppingUrl": "https://www.myntra.com/",
        "wikiUrl": "https://en.wikipedia.org/wiki/Fashion"
      },
      {
        "title": "Electronics",
        "icon": Icons.tv,
        "shoppingUrl": "https://www.amazon.in/",
        "wikiUrl": "https://en.wikipedia.org/wiki/Electronics"
      },
      {
        "title": "Home & Furniture",
        "icon": Icons.chair,
        "shoppingUrl": "https://www.pepperfry.com/",
        "wikiUrl": "https://en.wikipedia.org/wiki/Furniture"
      },
      {
        "title": "Beauty",
        "icon": Icons.brush,
        "shoppingUrl": "https://www.nykaa.com/",
        "wikiUrl": "https://en.wikipedia.org/wiki/Cosmetics"
      },
      {
        "title": "Grocery",
        "icon": Icons.local_grocery_store,
        "shoppingUrl": "https://www.blinkit.com/",
        "wikiUrl": "https://en.wikipedia.org/wiki/Grocery_store"
      },
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Colors.blueGrey,
      ),
      child: Scaffold(
        appBar: AppBar(
          leading: const Icon(Icons.shop),
          title: const Text("Shopping"),
          backgroundColor: Colors.red,
          actions: [
            IconButton(
              icon: const Icon(Icons.shopping_cart),
              onPressed: () => _launchUrl(context, "https://www.amazon.in/"),
            )
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(12.0),
          child: GridView.builder(
            itemCount: categories.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.85,
            ),
            itemBuilder: (context, index) {
              return Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(categories[index]["icon"], size: 40, color: Colors.red),
                    const SizedBox(height: 10),
                    Text(
                      categories[index]["title"],
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.shopping_cart, color: Colors.green),
                          onPressed: () => _launchUrl(context, categories[index]["shoppingUrl"]),
                          tooltip: "Shop Now",
                        ),
                        IconButton(
                          icon: const Icon(Icons.info_outline, color: Colors.blue),
                          onPressed: () => _launchUrl(context, categories[index]["wikiUrl"]),
                          tooltip: "Learn More",
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _launchUrl(context, "https://www.amazon.in/"),
          label: const Text("Shop on Amazon"),
          icon: const Icon(Icons.shopping_bag),
          backgroundColor: Colors.red,
        ),
      ),
    );
  }
}
