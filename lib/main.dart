import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class Food {
  String name;
  double price;
  int id;
  String category;

  Food({required this.name, required this.price, required this.id, required this.category});
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final List<Food> foodList = [
    Food(name: "Pizza", price: 299.0, id: 101, category: "Fast Food"),
    Food(name: "Burger", price: 149.0, id: 102, category: "Fast Food"),
    Food(name: "Biryani", price: 199.0, id: 103, category: "Indian"),
    Food(name: "Pasta", price: 179.0, id: 104, category: "Italian"),
    Food(name: "Ice Cream", price: 99.0, id: 105, category: "Dessert"),
    Food(name: "Salad", price: 129.0, id: 106, category: "Healthy"),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Dynamic Food List View",
      home: Scaffold(
        appBar: AppBar(
          title: Text("Food Menu"),
          backgroundColor: const Color.fromARGB(255, 237, 29, 29),
        ),
        body: ListView.builder(
          itemCount: foodList.length,
          itemBuilder: (context, index) {
            final food = foodList[index];
            return Column(
              children: [
                ListTile(
                  leading: CircleAvatar(
                    child: Text(food.name[0]),
                  ),
                  title: Text(food.name),
                  subtitle: Text("Price: ₹${food.price}, Category: ${food.category}"),
                  trailing: TextButton(
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: Text("Order Now"),
                          content: Text("Would you like to order ${food.name}?"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: Text("Ok"),
                            )
                          ],
                        ),
                      );
                    },
                    child: Text("Order"),
                  ),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text("${food.name} is selected."),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
