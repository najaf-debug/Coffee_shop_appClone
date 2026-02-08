import 'package:coffee_shop_app/models/coffee.dart';
import 'package:flutter/material.dart';

class CoffeeShop extends ChangeNotifier {
  // coffee for sale list
  final List<Coffee> _coffeeForSale = [
    // black coffee
    Coffee(
      name: 'Black Coffee',
      price: '150.0',
      imagePath: 'assets/images/black_coffee.png',
    ),
    // latte
    Coffee(name: 'Latte', price: '200.0', imagePath: 'assets/images/latte.png'),
    // espresso
    Coffee(
      name: 'Espresso',
      price: '300.0',
      imagePath: 'assets/images/espresso.png',
    ),
    // iced_coffee
    Coffee(
      name: 'Iced Coffee',
      price: '250.0',
      imagePath: 'assets/images/ice-coffee.png',
    ),
  ];

  // user cart list
  List<Coffee> _userCart = [];

  // get coffee list
  List<Coffee> get coffeeShop => _coffeeForSale;

  // get user cart list
  List<Coffee> get userCart => _userCart;
  // add coffee to cart
  void addCoffeeToCart(Coffee coffee) {
    _userCart.add(coffee);
    notifyListeners();
  }

  // remove coffee from cart
  void removeCoffeeFromCart(Coffee coffee) {
    userCart.remove(coffee);
    notifyListeners();
  }
}
