import 'package:dio/dio.dart';
import 'package:task2/api/api_client.dart';
import 'package:task2/models/responses/api_response.dart';
import 'package:task2/models/responses/user_response.dart';

class UserServices {
  Dio? dio;

  Future<ApiResponse<List<Users>>> getAllUser()async{
    dio = await ApiClient.getDio();
    try{
      final response = await dio!.get("/users");
      print('📦 Response Data: ${response.data}');
      print('📦 Status Code: ${response.statusCode}');

  UserResponse userResponse = UserResponse.fromJson(response.data);
  print('✅ Users length: ${userResponse.users?.length}');

  return ApiResponse(
    data: userResponse.users ?? [],
    statusCode: response.statusCode,
    message: response.statusMessage,
  );
      //}else{
        //return ApiResponse(
          //statusCode: response.statusCode,
          //message: response.statusMessage
       // );
 } catch (e) {
  if (e is DioException) {
    return ApiResponse(
      statusCode: e.response?.statusCode ?? 0,
      message: e.response?.data?['message'] ?? e.message,
    );
  }
  print('❌ Error: $e');
  return ApiResponse(statusCode: 0, message: "Something went wrong");
}

  }
}