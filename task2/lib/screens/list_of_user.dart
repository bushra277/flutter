import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:task2/controllers/user_controller.dart';
import 'package:task2/core/constant/app_colors.dart';
import 'package:task2/models/responses/user_response.dart';

class ListOfUser extends StatefulWidget {
  const ListOfUser({super.key});

  @override
  State<ListOfUser> createState() => _ListOfUserState();
}


class _ListOfUserState extends State<ListOfUser> {
  UserController? userController;
  @override
void initState() {
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) {
    userController = Provider.of<UserController>(context, listen: false);
    userController!.getAllUsers();
  });
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        title: Text('Users' , style: TextStyle(color: Colors.white),) , centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Selector<UserController , List <Users>>(
          shouldRebuild: (previous, next) => true,
          selector: ( _, services) => services.users,
          builder: (context, users , child) {
            return ListView.builder(
              itemCount: users.length,
              itemBuilder: (context, index) {
                //final user = users[index];
                return Container(
                  width: MediaQuery.sizeOf(context).width,
                  height: 60,
                  child: Row(
                    children: [
                      CircleAvatar(backgroundImage: NetworkImage(users[index].image!),),
                      SizedBox(width: 8,),
                      Column(children: [
                        Text(users[index].username! , style: TextStyle(fontWeight: FontWeight.bold),),
                        SizedBox(height: 4,),
                        Text(users[index].email! , style: TextStyle(color: Colors.grey),)
                      ],)
                    ],
                  ),
                );
              },);
          },
          ),
      ),
    );
  }
}