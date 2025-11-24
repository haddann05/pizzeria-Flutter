import 'boisson.dart';

class BoissonData {
  static List<Boisson> buildList() {
    List<Boisson> list = [];
    list.add(Boisson(1, 'Coca-Cola', 'https://cdn.pixabay.com/photo/2014/09/26/19/51/coca-cola-462776_1280.jpg', 2.0, 35.0));
    list.add(Boisson(2, 'Perrier', 'https://cdn.pixabay.com/photo/2016/11/18/19/01/bottle-1837373_1280.jpg', 1.5, 0.0));
    list.add(Boisson(3, 'Fanta', 'https://cdn.pixabay.com/photo/2014/09/26/19/51/drink-462777_1280.jpg', 2.0, 28.0));
    list.add(Boisson(4, 'Sprite', 'https://cdn.pixabay.com/photo/2014/09/26/19/51/drink-462778_1280.jpg', 2.0, 22.0));
    return list;
  }
}

