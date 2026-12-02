import 'package:flutter/material.dart';
import 'package:flutter_application_pas/data/food_data.dart';
import 'package:flutter_application_pas/pages/transaction_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  String rupiah(int harga) {
    return 'Rp${harga.toString()}';
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: foodList.length,
      itemBuilder: (context, index) {
        final food = foodList[index];

        return Card(
          margin: const EdgeInsets.all(10),
          child: ListTile(
            leading: Image.network(
              food.image,
              width: 70,
              height: 70,
              fit: BoxFit.cover,
            ),

            title: Text(
              food.name,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),

            subtitle: Text(rupiah(food.price)),

            trailing: const Icon(Icons.arrow_forward_ios),

            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => TransactionPage(food: food),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
