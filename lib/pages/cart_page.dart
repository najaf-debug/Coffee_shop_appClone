import 'package:coffee_shop_app/models/coffee.dart';
import 'package:coffee_shop_app/models/coffee_shop.dart';
import 'package:coffee_shop_app/widgets/coffee_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  // remove coffee from cart
  void removeFromCart(Coffee coffee) {
    Provider.of<CoffeeShop>(
      context,
      listen: false,
    ).removeCoffeeFromCart(coffee);
  }

  // pay button tapped

  void payNow() {
    /*
    fill out your payment details here and then clear the cart after successful payment
    */
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<CoffeeShop>(
        builder: (context, value, child) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              children: [
                // heading message
                Text("Your Cart", style: TextStyle(fontSize: 20)),

                // display the list of coffee in the cart
                Expanded(
                  child: ListView.builder(
                    itemCount: value.userCart.length,
                    itemBuilder: (context, index) {
                      // get individual cart item
                      Coffee eachCoffee = value.userCart[index];

                      // return the tile for this coffee
                      return CoffeeTile(
                        coffee: eachCoffee,
                        onPressed: () => removeFromCart(eachCoffee),
                        icon: Icon(Icons.delete),
                      );
                    },
                  ),
                ),
                // pay now button
                GestureDetector(
                  onTap: payNow,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: Colors.brown,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      "Pay Now",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
