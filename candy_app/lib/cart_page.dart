
import 'package:flutter/material.dart';
import 'cart.dart';

class CartPage extends StatefulWidget {
  @override
  _CartPageState createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    final cart = Cart();

    return Scaffold(
      appBar: AppBar(
        title: Text('Your Cart'),
      ),
      body: cart.cartItems.isEmpty
          ? Center(child: Text('Your cart is empty!'))
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                      itemCount: cart.cartItems.length,
                      itemBuilder: (context, index) {
                        final product = cart.cartItems[index];
                        return ListTile(
                          title: Text(product.name),
                          subtitle: Text('Price: \$${product.price.toStringAsFixed(2)}'),
                          trailing: IconButton(
                            icon: Icon(Icons.remove_circle),
                            onPressed: () {
                              setState(() {
                                cart.removeProduct(product); // Remove items from cart
                              });
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  Divider(),
                  Text('Total: \$${cart.totalPrice.toStringAsFixed(2)}', style: TextStyle(fontSize: 20)),
                ],
              ),
            ),
    );
  }
}
