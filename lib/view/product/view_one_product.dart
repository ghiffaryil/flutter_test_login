import 'package:flutter/material.dart';
import 'package:test_login/datasource/product/get_one_product.dart';
import 'package:test_login/model/product/one_product_res_model.dart';

class ViewDetailProduct extends StatefulWidget {
  final int idproduct;
  const ViewDetailProduct({super.key, required this.idproduct});

  @override
  State<ViewDetailProduct> createState() => _ViewDetailProductState();
}

class _ViewDetailProductState extends State<ViewDetailProduct> {
  OneProductResponseModel product = OneProductResponseModel(
    id: 0,
    title: '',
    description: '',
    price: 0,
    discountPercentage: 0.0,
    rating: 0.0,
    stock: 0,
    brand: '',
    category: '',
    thumbnail: '',
    images: [],
    tags: [],
    sku: '',
    weight: 0,
    dimensions: Dimensions(width: 0, height: 0, depth: 0),
    warrantyInformation: '',
    shippingInformation: '',
    availabilityStatus: '',
    reviews: [],
    returnPolicy: '',
    minimumOrderQuantity: 0,
    meta: Meta(
      createdAt: DateTime.now(),
      updatedAt: DateTime.now(),
      barcode: '',
      qrCode: '',
    ),
  );

  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    viewProductDetail();
  }

  void viewProductDetail() {
    setState(() {
      isLoading = true;
    });
    fetchGetOneProduct(widget.idproduct)
        .then((response) {
          setState(() {
            product = response;
            isLoading = false;
          });
        })
        .catchError((error) {
          setState(() {
            isLoading = false;
          });
          print('Error fetching product detail: $error');
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detail Product')),
      body: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(30),
        child:
            isLoading
                ? const Center(child: CircularProgressIndicator())
                : Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 6,
                          child:
                              product.thumbnail.toString().startsWith('http')
                                  ? Image.network(
                                    product.thumbnail,
                                    height: 90,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            const Icon(
                                              Icons.broken_image,
                                              size: 50,
                                            ),
                                  )
                                  : const Icon(
                                    Icons.image_not_supported,
                                    size: 50,
                                  ),
                        ),
                        Expanded(
                          flex: 7,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(product.title),
                              Text(product.sku),
                              SizedBox(height: 5),
                              Text('\$${product.price.toStringAsFixed(2)}'),
                              Text('Rating: ${product.rating}'),
                            ],
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 40),
                    Text('${product.brand} - ${product.category}'),
                    const SizedBox(height: 20),
                    Text(product.description),

                    const SizedBox(height: 20),
                    Text(product.meta.barcode),
                    Text(product.availabilityStatus),

                    const SizedBox(height: 20),
                    Table(
                      columnWidths: const {
                        0: FlexColumnWidth(4),
                        1: FlexColumnWidth(6),
                      },
                      children: [
                        TableRow(
                          children: [
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 4),
                              child: Text(
                                'Warranty',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Text(product.warrantyInformation),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 4),
                              child: Text(
                                'Shipping',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Text(product.shippingInformation),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 4),
                              child: Text(
                                'Return Policy',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Text(product.returnPolicy),
                            ),
                          ],
                        ),
                        TableRow(
                          children: [
                            const Padding(
                              padding: EdgeInsets.symmetric(vertical: 4),
                              child: Text(
                                'Min. Order',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              child: Text(
                                '${product.minimumOrderQuantity} units',
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),
                  ],
                ),
      ),
    );
  }
}
