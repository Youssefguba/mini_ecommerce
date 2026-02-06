import 'package:flutter/material.dart';
import 'package:mini_ecommerce/product_model_item.dart';

// Class widget

// Class widget is better than function widget

class ProductScreen extends StatefulWidget {
 const ProductScreen({super.key});

  static const List<String> titles = ['All', 'Featured', 'New'];

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 12,
      children: [
        // Search Bar
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Search',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              // helperText: 'Password should contains 8 characters and above.',
              // labelText: 'Write your search here',
              prefixIcon: Icon(Icons.search, color: Colors.black),
              // suffixIcon: Icon(Icons.search, color: Colors.black),
            ),
          ),
        ),

        // Container(
        //   width: 420,
        //   height: 58,
        //   decoration: BoxDecoration(
        //     color: Colors.grey.shade200,
        //     borderRadius: BorderRadius.circular(8),
        //   ),
        //   child: Row(
        //     spacing: 8,
        //     children: [
        //       SizedBox(width: 8),
        //       Icon(Icons.search, color: Colors.black),
        //       // SizedBox(width: 8),
        //       Text('Search', style: TextStyle(color: Colors.black)),
        //     ],
        //   ),
        // ),

        // Filters
        Container(
          margin: EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            spacing: 12,
            children: List<Widget>.generate(ProductScreen.titles.length, (index) {
              // return Container(
              //   decoration: BoxDecoration(
              //     color: Colors.grey.shade300,
              //     borderRadius: BorderRadius.circular(12),
              //   ),
              //   padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              //   child: Text(
              //     titles[index],
              //     style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
              //   ),
              // );
              return _buildFilterWidget(ProductScreen.titles[index]);
            }),

            // [
            //   for (int i = 0; i < titles.length; i++) _buildFilterWidget(titles[i]),
            //  _buildFilterWidget('All'),
            //  _buildFilterWidget('Feature'),
            //  _buildFilterWidget('New'),
            // ],
          ),
        ),

        // Grid View
        // Products List
        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.symmetric(horizontal: 16),
            // scrollDirection: Axis.horizontal,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 20,
              childAspectRatio: 0.95,
            ),
            itemCount: ProductItemModel.listOfItems.length,
            itemBuilder: (context, index) {
              final item = ProductItemModel.listOfItems[index];
              return _buildProductItem(item);
            },
            // children: List.generate(500, (index) {
            //   return _buildProductItem();
            // }),
          ),
        ),
      ],
    );
  }

  Widget _buildProductItem(ProductItemModel item) {
    // LIFO (Last in First out) = Stack
    // FIFO (First In First Out) = Queue

    // rtl = right to left
    // ltr = left to right

    return SizedBox(
      height: 240,
      child: Stack(
        alignment: AlignmentDirectional.topEnd,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // DecorationImage + Radius in Container
              // vs
              // ClipRRect
              Container(
                height: 173,
                width: 173,
                decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(image: AssetImage(item.image)),
                ),
                // child: Image.asset(item.image),
              ),
              Text(item.name),
              Text('\$${item.price}'),
            ],
          ),

          IconButton(
            onPressed: () {
              setState(() {
                // if(isFavourite == true) {
                //   isFavourite = false;
                // } else {
                //   isFavourite = true;
                // }
                //
                item.isFavourite = !item.isFavourite;
              });
            },
            icon: item.isFavourite
                ? Icon(Icons.favorite, color: Colors.red)
                : Icon(Icons.favorite_outline_rounded),
          ),
        ],
      ),
    );
  }

  // Function
  Widget _buildFilterWidget(String text) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        text,
        style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
      ),
    );
  }
}

// List.generate & for loop = building widgets
// Build all items at the same time.

// 1. Custom Function
// 2. For loop
// 3. Inheritance

// Column = not scrollable
// GridView = Scrollable
