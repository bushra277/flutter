import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:provider/provider.dart';
import 'package:task2/controllers/home_controller.dart';
import 'package:task2/controllers/products_controller.dart';
import 'package:task2/core/constant/app_colors.dart';
import 'package:task2/models/responses/product_by_category_response.dart';
import 'package:task2/models/responses/category.dart';
import 'package:task2/models/responses/product_by_category_response.dart';
import 'package:task2/widgets/drawer_widget.dart';

class ProductsScreen extends StatefulWidget {
  final String? categoryName;

  const ProductsScreen({super.key, this.categoryName});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  ProductController? productController;

  @override
  void initState() {
    super.initState();
    productController = Provider.of<ProductController>(context, listen: false);

    productController!.getAllProducts(categoryName: widget.categoryName);
  }

  @override
  Widget build(BuildContext context) {
    // بيانات المستخدم (مؤقتاً ثابتة)
    //final String userName = "محمد أحمد";
    //final String userPhone = "0791234567";

    //final List<String> adImages = [
      //'https://picsum.photos/400/200?1',
      //'https://picsum.photos/400/200?2',
      //'https://picsum.photos/400/200?3',
    //];


    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F6FA),
        appBar: AppBar(
          title: Text(
            "Home",
            style: TextStyle(color: AppColors.titleAppBarColor),
          ),
          centerTitle: true,
          elevation: 2,
          backgroundColor: AppColors.primaryColor,
        ),
        drawer: DrawerWidget(),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Selector<ProductController, List<Product>>(
                    shouldRebuild: (previous, next) => true,
                    selector: (_, service) => service.products,
                    builder: (context, products, child) {
                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 12,
                          crossAxisSpacing: 12,
                          childAspectRatio: 1.2,
                        ),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          final product = products[index];
                          return InkWell(
                            onTap: () {},
                            child: Card(
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16)),
                              elevation: 3,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  InkWell(
                                      onTap: () {
                                        showAboutDialog(context: context);
                                      },
                                      child: Icon(
                                        Icons.edit,
                                        color: Colors.blue,
                                        size: 30,
                                      )),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  InkWell(
                                      onTap: () {
                                        productController!.deleteProduct(
                                            productId: productController!.product!.id);
                                      },
                                      child: Icon(
                                        Icons.delete,
                                        color: Colors.red,
                                        size: 30,
                                      )),
                                  SizedBox(
                                    height: 10,
                                  ),
                                  Text(
                                    product.title!,
                                    style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    }),
                const SizedBox(height: 30),
                IconButton(onPressed: (){
                  showAddDialog();
                }, icon: Icon(Icons.add))
              ],
            ),
          ),
        ),
      ),
    );
  }
  void showUpdateDialog(BuildContext context){
    final TextEditingController titleController = TextEditingController();
    showDialog(context: context, builder: (context){
      return AlertDialog(
        content: TextField(
          controller: titleController,
          decoration: InputDecoration(
            labelText: 'Enter new title',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.title)
          ),
        ),
        actions: [
          TextButton(onPressed: (){Navigator.pop(context);}, child: Text('Cancel')),
          ElevatedButton(onPressed: () async{
            final newTitle = titleController.text.trim();
            if(newTitle.isNotEmpty){
              await productController!.updateProduct(productId: productController!.product!.id!, title: newTitle);
            }
            Navigator.pop(context);
          }, 
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
            shape: RoundedRectangleBorder()
          )
          ,child: Text('Save' , style: TextStyle(color: Colors.white),))
        ],
      );
    });
  }
  void showAddDialog(){
    final TextEditingController itemController = TextEditingController();
    showDialog(context: context, builder: (context){
      return AlertDialog(
        content: TextField(
          controller: itemController,
          decoration: InputDecoration(
            labelText: 'Enter title',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.title)
          ),
        ),
        actions: [
          TextButton(onPressed: (){Navigator.pop(context);}, child: Text('Cancel')),
          ElevatedButton(onPressed: (){
            final newProduct = itemController.text.trim();
            if(newProduct.isNotEmpty){
              productController!.addProduct(title: newProduct);
            }
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryColor,
            shape: RoundedRectangleBorder()
          )
          , child: Text('Save' , style: TextStyle(color: Colors.white),))
        ],
      );
    }
    );
}
}
