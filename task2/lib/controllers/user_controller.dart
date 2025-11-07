import 'package:flutter/cupertino.dart';
import 'package:task2/models/responses/api_response.dart';
import 'package:task2/models/responses/user_response.dart';
import 'package:task2/services/user_services.dart';

class UserController extends ChangeNotifier{
  UserServices userServices = UserServices();
  List<Users> users=[];

  Future<void> getAllUsers() async{
    ApiResponse<List<Users>>? response = await userServices.getAllUser();

    if(response.statusCode == 200){
      setAllUsers(response.data!);
    }else{
       print('⚠️ Failed to load users: ${response.message}');
    }
  }

  void setAllUsers( List<Users> users){
    this.users = users;
    
    notifyListeners();
  }
}