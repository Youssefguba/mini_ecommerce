class ProductItemModel {
  final String name;
  final String image;
  final double price;
  bool isFavourite;

  ProductItemModel({
    required this.name,
    required this.image,
    required this.price,
    this.isFavourite = false,
  });

  static List<ProductItemModel> listOfItems = [
    ProductItemModel(
      name: 'Cozy Knit Sweater',
      image: 'assets/cloths/sweater.png',
      price: 100,
    ),
    ProductItemModel(
      name: 'Classic Leather Boots',
      image: 'assets/cloths/shoes_2.png',
      price: 100,
    ),
    ProductItemModel(
      name: 'Minimalist Backpack',
      image: 'assets/cloths/bag.png',
      price: 100,
    ),
    ProductItemModel(
      name: 'Urban Streetwear Jacket',
      image: 'assets/cloths/shirt.png',
      price: 100,
    ),
    ProductItemModel(
      name: 'Vintage Denim Jeans',
      image: 'assets/cloths/pants.png',
      price: 100,
    ),
    ProductItemModel(
      name: 'Athletic Running Shoes',
      image: 'assets/cloths/shoes.png',
      price: 100,
    ),
  ];
}
