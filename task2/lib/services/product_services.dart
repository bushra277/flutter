import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:task2/api/api_client.dart';
import 'package:task2/models/requests/product_requset.dart';
import 'package:task2/models/responses/api_response.dart';
import 'package:task2/models/responses/category.dart';
import 'package:task2/models/responses/product_by_category_response.dart';
import 'package:task2/models/responses/user.dart';

class ProductServices {
  Dio? dio;

  // AuthServices() async {
  //   dio = ApiClient.getDio();
  // }

  Future<ApiResponse<List<Product>>> getAllProducts(
      {String? categoryName}) async {
    dio = await ApiClient.getDio();

    try {
      final response = await dio!.get("/products/category/$categoryName");

      if (response.statusCode == 200) {
        ProductByCategoryResponse productByCategoryResponse =
            ProductByCategoryResponse.fromJson(response.data);

        return ApiResponse(
            data: productByCategoryResponse.products,
            statusCode: response.statusCode,
            message: response.statusMessage);
      } else {
        return ApiResponse(
            statusCode: response.statusCode, message: response.statusMessage);
      }
    } catch (e) {
      print("**/** ${e}");
      if (e is DioException) {
        return ApiResponse(
            statusCode: e.response!.statusCode,
            message: e.response!.data['message']);
      }

      return ApiResponse(statusCode: 0, message: "Something went wrong");
    }
  }

  Future<ApiResponse> deleteProduct({int? productId}) async {
    dio = await ApiClient.getDio();

    try {
      final response = await dio!.delete("/products/$productId");

      if (response.statusCode == 200) {
        return ApiResponse(
            statusCode: response.statusCode, message: response.statusMessage);
      } else {
        return ApiResponse(
            statusCode: response.statusCode, message: response.statusMessage);
      }
    } catch (e) {
      if (e is DioException) {
        return ApiResponse(
            statusCode: e.response!.statusCode,
            message: e.response!.data['message']);
      }

      return ApiResponse(statusCode: 0, message: "Something went wrong");
    }
  }

  Future<ApiResponse<Product>> addProduct({String? title}) async {
    dio = await ApiClient.getDio();

    try {
      final addProductRequestJson = jsonEncode({
        "title" : title
      });

      final response = await dio!.post("/products/add",data: addProductRequestJson);

      print("//// ${response}");

      if (response.statusCode == 201) {
        print("////");

        Product addedProduct = Product.fromJson(response.data);

        print("////");

        return ApiResponse(
            data: addedProduct,
            statusCode: response.statusCode,
            message: response.statusMessage);
      } else {
        return ApiResponse(
            statusCode: response.statusCode, message: response.statusMessage);
      }
    } catch (e) {
      print("//// ${e}");

      if (e is DioException) {
        return ApiResponse(
            statusCode: e.response!.statusCode,
            message: e.response!.data['message']);
      }

      return ApiResponse(statusCode: 0, message: "Something went wrong");
    }
  }

  Future<ApiResponse<Product>> updateProduct({required int productId , required String title})async{
    dio = await ApiClient.getDio();
    try{
      ProductRequset productRequset = ProductRequset(title: title);
      final response = await dio!.put('/products/$productId' , data: productRequset.toJson());
      
      if(response.statusCode == 200){
        Product updatedProduct = Product.fromJson(response.data);
        return ApiResponse(
          data: updatedProduct,
          statusCode: response.statusCode,
          message: response.statusMessage
        );
      }else{
      return ApiResponse(
        statusCode: response.statusCode,
        message: response.statusMessage
      );
      }
    }catch (e){
      if (e is DioException) {
        return ApiResponse(
            statusCode: e.response!.statusCode,
            message: e.response!.data['message']);
      }

      return ApiResponse(statusCode: 0, message: "Something went wrong");
    }
    }

  }

