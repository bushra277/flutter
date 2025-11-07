import 'package:flutter/cupertino.dart';
//import 'package:shared_preferences/shared_preferences.dart';
import 'package:task2/models/responses/api_response.dart';
//import 'package:task2/models/responses/category.dart';
import 'package:task2/models/responses/product_by_category_response.dart';
//import 'package:task2/models/responses/user.dart';
//import 'package:task2/services/auth_services.dart';
//import 'package:task2/services/home_services.dart';
import 'package:task2/services/product_services.dart';

class ProductController extends ChangeNotifier {
  ProductServices productServices = ProductServices();
  List<Product> products = [];
  Product? product;

  Future<void> getAllProducts({required String? categoryName}) async {
    ApiResponse<List<Product>>? response =
        await productServices.getAllProducts(categoryName: categoryName);

    if (response.statusCode == 200) {
      setAllProductsList(response.data!);
    }
  }

  Future<void> deleteProduct({required int? productId}) async {
    ApiResponse? response =
        await productServices.deleteProduct(productId: productId);

    deleteProductFromList(productId!);
  }

  Future<void> addProduct({required String? title}) async {
    ApiResponse<Product>? response =
        await productServices.addProduct(title: title);

    if (response.statusCode == 200) {
      addProductToList(response.data!);
    }
  }

  void setAllProductsList(List<Product> products) {
    this.products = products;

    notifyListeners();
  }

  void deleteProductFromList(int productId) {
    products.removeWhere(
      (product) => product.id == productId,
    );

    notifyListeners();
  }

  void addProductToList(Product product) {
    products.add(product);

    notifyListeners();
  }

  Future<void> updateProduct ({required int? productId , required String? title})async{
    ApiResponse<Product>? response = await productServices.updateProduct(productId: productId!, title: title!);

    if(response.statusCode == 200){
      setUpdateProduct(product: response.data!);
    }
  }

  void setUpdateProduct({required Product product}){
    this.product = product;

    notifyListeners();
  }

}
