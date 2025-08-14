import 'package:flutter/material.dart';
import 'package:flutter_batch_twelve_api/controller/user_controller.dart';
import 'package:get/get.dart';

class UserListScreen extends GetView<UserListController> {
  const UserListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => UserListController());
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: Text(
          "Users",
          style: TextStyle(fontSize: 20, color: Colors.white),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        } else {
          return ListView.builder(
            shrinkWrap: true,
            primary: false,
            itemCount: controller.userList.length,
            itemBuilder: (_, index) {
              final user = controller.userList[index];
              return Card(
                elevation: 6,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: ListTile(
                    title: Text(
                      "${user.title}",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text("${user.body}"),
                  ),
                ),
              );
            },
          );
        }
      }),
    );
  }
}
