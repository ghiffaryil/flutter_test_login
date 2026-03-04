import 'package:flutter/material.dart';
import 'package:test_login/datasource/product/list_product.dart';
import 'package:test_login/model/product/list_product_res_model.dart';
import 'package:test_login/view/product/view_one_product.dart';

class ListProductPage extends StatefulWidget {
  const ListProductPage({super.key});

  @override
  State<ListProductPage> createState() => _ListProductPageState();
}

class _ListProductPageState extends State<ListProductPage> {
  // List listProductData = [];

  ListProductResponseModel listProduct = ListProductResponseModel(
    products: [],
    total: 0,
    skip: 0,
    limit: 0,
  );
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadProducts();
  }

  void _loadProducts() {
    setState(() {
      isLoading = true;
    });
    fetchListProduct()
        .then((response) {
          setState(() {
            listProduct = response;
            isLoading = false;
          });
        })
        .catchError((error) {
          setState(() {
            isLoading = false;
          });
          print('Error fetching products: $error');
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("List Product"), centerTitle: true),
      body: Container(
        padding: const EdgeInsets.all(20),
        child:
            isLoading
                ? Center(child: CircularProgressIndicator())
                : Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: listProduct.products.length,
                        itemBuilder: (context, index) {
                          var product = listProduct.products[index];
                          return InkWell(
                            onTap:
                                () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder:
                                        (context) => ViewDetailProduct(
                                          idproduct: product.id,
                                        ),
                                  ),
                                ),
                            child: Card(
                              color: const Color.fromARGB(255, 255, 253, 253),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              elevation: 3,
                              shadowColor: Colors.grey.withValues(alpha: 0.5),
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child:
                                          product.thumbnail
                                                  .toString()
                                                  .startsWith('http')
                                              ? Image.network(
                                                product.thumbnail,
                                                height: 100,
                                                errorBuilder:
                                                    (
                                                      context,
                                                      error,
                                                      stackTrace,
                                                    ) => const Icon(
                                                      Icons.broken_image,
                                                      size: 50,
                                                    ),
                                              )
                                              : const Icon(
                                                Icons.image_not_supported,
                                                size: 50,
                                              ),
                                    ),
                                    Spacer(),
                                    Expanded(
                                      flex: 7,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(product.title),
                                          Text(
                                            '\$${product.price.toStringAsFixed(2)}',
                                          ),
                                          Text('Rating: ${product.rating}'),

                                          const SizedBox(height: 10),

                                          // 3. FIX IMAGE ERROR: Safely load images (assuming your product model has a 'thumbnail' or 'image' property)
                                          // Replace 'product.thumbnail' with whatever your image variable is called.
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
      ),
    );
  }
}
