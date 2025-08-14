

import 'package:flutter_batch_twelve_api/model/user_model.dart';
import 'package:flutter_batch_twelve_api/services/api_services.dart';
import 'package:get/get.dart';

class UserListController extends GetxController{


  var userList=<UserListModel>[].obs;

  var isLoading=false.obs;

  ApiServices apiServices=ApiServices();

  Future<void>fetchUserList()async{
    isLoading.value=true;

    final fetchdata=await apiServices.getUserList();

    if(fetchdata!=null){
      userList.value=fetchdata;
      isLoading.value=false;
    }


  }

  @override
  void onInit() {

    super.onInit();
    fetchUserList();
  }
}