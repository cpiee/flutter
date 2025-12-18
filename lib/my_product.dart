import 'package:flutter/material.dart';
import 'package:testt/api.dart';
import 'package:testt/model/product.dart';

class MyProduct extends StatefulWidget {
  const MyProduct({super.key});

  @override
  State<MyProduct> createState() => _MyProductState();
}

class _MyProductState extends State<MyProduct> {
  late Future<List<Product>> futureProducts;

  @override
  void initState() {
    super.initState();
    futureProducts = test_api.getAllProduct();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: _buildShopeeAppBar(),
      body: FutureBuilder<List<Product>>(
        future: futureProducts,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.done &&
              snap.data != null) {
            return _buildBody(snap.data!);
          } else if (snap.hasError) {
            return Center(child: Text("Lỗi: ${snap.error}"));
          } else {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFFFF5722)),
            );
          }
        },
      ),
    );
  }

  // SHOPEE APPBAR
  PreferredSizeWidget _buildShopeeAppBar() {
    return AppBar(
      elevation: 0,
      backgroundColor: const Color(0xFFFF5722), // MÀU CAM SHOPEE
      titleSpacing: 0,
      title: Row(
        children: [
          const SizedBox(width: 10),
          const Text(
            "Shopee",
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 10),

          // SEARCH BAR SHOPEE
          Expanded(
            child: Container(
              height: 36,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: [
                  const Icon(Icons.search, color: Colors.grey, size: 20),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      "Tìm kiếm trên Shopee",
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
        ],
      ),

      actions: [
        IconButton(
          icon: const Icon(Icons.shopping_cart_outlined, color: Colors.white),
          onPressed: () {},
        ),
      ],
    );
  }

  Widget _buildBody(List<Product> products) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildShopeeFlashSaleHeader(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: products.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.62,
                mainAxisSpacing: 6,
                crossAxisSpacing: 6,
              ),
              itemBuilder: (context, index) {
                return _buildShopeeCard(products[index]);
              },
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // FLASH SALE SHOPEE
  Widget _buildShopeeFlashSaleHeader() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Text(
                "Shopee Flash Sale",
                style: TextStyle(
                  color: Color(0xFFFF5722),
                  fontWeight: FontWeight.w900,
                  fontSize: 15,
                ),
              ),
              const SizedBox(width: 6),
              _buildCountDownTimer(),
            ],
          ),
          const Text(
            "Xem thêm >",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCountDownTimer() {
    return Row(
      children: [
        _buildTimerBox("02"),
        const Text(":", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10)),
        _buildTimerBox("15"),
        const Text(":", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 10)),
        _buildTimerBox("40"),
      ],
    );
  }

  Widget _buildTimerBox(String t) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        t,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 10,
        ),
      ),
    );
  }

  // CARD SHOPEE STYLE
  Widget _buildShopeeCard(Product product) {
    double originalPrice = product.price * 1.3;
    int discount = 23;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: Colors.grey.shade200,
          width: 0.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: Padding(
                  padding: const EdgeInsets.all(2.0),
                  child: Image.network(
                    product.image,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              // SHOPEE MALL BADGE
              Positioned(
                top: 0,
                left: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
                  decoration: const BoxDecoration(
                    color: Color(0xFFD0011B), // red Shopee Mall
                    borderRadius: BorderRadius.only(
                      bottomRight: Radius.circular(4),
                    ),
                  ),
                  child: const Text(
                    "Mall",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 8,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              // DISCOUNT TAG
              Positioned(
                top: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 1),
                  color: const Color(0xFFFFD600),
                  child: Text(
                    "-$discount%",
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(5.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    product.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Colors.black87,
                      height: 1.2,
                    ),
                  ),

                  // FREE SHIP TAG SHOPEE
                  Container(
                    margin: const EdgeInsets.only(top: 2),
                    padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Color(0xFF03A9F4),
                        width: 0.6,
                      ),
                    ),
                    child: const Text(
                      "FreeShip Xtra",
                      style: TextStyle(fontSize: 7, color: Color(0xFF03A9F4)),
                    ),
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "₫${product.price.toStringAsFixed(0)}",
                        style: const TextStyle(
                          color: Color(0xFFFF5722),
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "₫${originalPrice.toStringAsFixed(0)}",
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 9,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ),

                  // SHOPEE SOLD BAR
                  Stack(
                    children: [
                      Container(
                        height: 8,
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFE0E0),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      Container(
                        height: 8,
                        width: 40,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFFFF5722), Color(0xFFFF9800)],
                          ),
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      const Center(
                        child: Text(
                          "Đã bán",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 6,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void main() {
  runApp(
    const MaterialApp(debugShowCheckedModeBanner: false, home: MyProduct()),
  );
}
