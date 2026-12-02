import 'package:flutter/material.dart';
import 'package:flutter_application_pas/data/food_data.dart';

class TransactionPage extends StatefulWidget {
  final Food food;

  const TransactionPage({super.key, required this.food});

  @override
  State<TransactionPage> createState() => _TransactionPageState();
}

class _TransactionPageState extends State<TransactionPage> {
  int jumlah = 1;

  String rupiah(double harga) {
    return 'Rp${harga.toInt()}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaksi Pembelian'),
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.network(widget.food.image, height: 180)),

            const SizedBox(height: 20),

            Text(
              widget.food.name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(widget.food.description),

            const SizedBox(height: 10),

            Text('Harga: ${rupiah(widget.food.price.toDouble())}'),

            const SizedBox(height: 20),

            const Text(
              'Jumlah Makanan',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            Row(
              children: [
                IconButton(
                  onPressed: () {
                    if (jumlah > 1) {
                      setState(() {
                        jumlah--;
                      });
                    }
                  },
                  icon: const Icon(Icons.remove_circle),
                ),

                Text('$jumlah'),

                IconButton(
                  onPressed: () {
                    setState(() {
                      jumlah++;
                    });
                  },
                  icon: const Icon(Icons.add_circle),
                ),
              ],
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  double subtotal = (widget.food.price * jumlah).toDouble();
                  double ppn = subtotal * 0.05;
                  double total = subtotal + ppn;

                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: const Text('Rincian Pembayaran'),
                        content: Text(
                          'Makanan: ${widget.food.name}\n'
                          'Jumlah: $jumlah\n'
                          'Subtotal: ${rupiah(subtotal)}\n'
                          'PPN (5%): ${rupiah(ppn)}\n'
                          'Total Bayar: ${rupiah(total)}',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text('BAYAR'),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: const Text('BAYAR'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
