import 'package:flutter/material.dart';
import 'product.dart';
import 'product_details.dart';

class ProductBlock extends StatelessWidget {
  final Product product;

  ProductBlock({required this.product});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => ProductDetailsPage(product: product),
    ),
  );
},

      child: Container(
        color: Colors.brown[100],
        margin: EdgeInsets.all(8.0),
        child: Column(
          children: [
            Image.asset(
              product.image,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 10),
            Text(
              product.name,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.brown,
              ),
            ),
            SizedBox(height: 5),
            Text(
              '\$${product.price.toStringAsFixed(2)}',
              style: TextStyle(
                fontSize: 13,
                color: Colors.brown[700],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
