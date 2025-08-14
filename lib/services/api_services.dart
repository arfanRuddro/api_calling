import 'package:flutter_batch_twelve_api/core/constance.dart';
import 'package:flutter_batch_twelve_api/model/user_model.dart';
import 'package:http/http.dart' as http;

class ApiServices {
  Future<List<UserListModel>?> getUserList() async {
    try {
      var response = await http.get(
        Uri.parse("${APIBASEURL}/posts"),
        headers: {"Content-Type": "application/json"},
      );

      if (response.statusCode == 200) {
        return userListModelFromJson(response.body);
      } else {
        return null;
      }
    } catch (e) {
      print("${e.toString()}");
    }
  }
}
