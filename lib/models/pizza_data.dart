import 'pizza.dart';

class PizzaData {
  static List<Pizza> buildList() {
    List<Pizza> list = [];
    list.add(Pizza(1, 'Barbecue', 'La garniture', 'https://cdn.pixabay.com/photo/2017/12/10/14/47/pizza-3010062_1280.jpg', 8));
    list.add(Pizza(2, 'Hawai', 'La garniture', 'https://cdn.pixabay.com/photo/2017/12/05/20/10/pizza-3000285_1280.png', 9));
    list.add(Pizza(3, 'Epinards', 'La garniture', 'https://cdn.pixabay.com/photo/2016/04/21/22/50/pizza-1344720_1280.jpg', 7));
    list.add(Pizza(4, 'Végétarienne', 'La garniture', 'https://cdn.pixabay.com/photo/2016/11/29/13/02/cheese-1869708_1280.jpg', 10));
    return list;
  }
}

