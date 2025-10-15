
class Shop{
  late String name;
  late String type;
  late double price;

  String getname(String name){
    this.name = name;
    return this.name;
  }

  double getPrice(double price) {
    this.price = price;
    return this.price;
  }

  String getType(String type) {
    this.type = type;
    return this.type;
  }
}
void main() {
  Shop myShop1 = Shop();
  print("Shop Name: ${myShop1.getname('Khmer Food')}");
  print("Shop Type: ${myShop1.getType('Khmer Noodle')}");
  print("Shop Price: \$${myShop1.getPrice(5.00)}");

  Shop myShop2 = Shop();
  print("Shop Name: ${myShop2.getname('Gold shop')}");
  print("Shop Type: ${myShop2.getType('Jewelry')}");
  print("Shop Price: \$${myShop2.getPrice(1000.00)}");

  Shop myShop3 = Shop();
  print("Shop Name: ${myShop3.getname('Book Store')}");
  print("Shop Type: ${myShop3.getType('Books')}");
  print("Shop Price: \$${myShop3.getPrice(20.00)}");
}
  