import 'dart:convert';

import 'package:diaryapp/Model/model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Sharepreference {
  //Store User Data
  Future<void> storeUserData(String name, String email, bool rememberme) async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    sp.setString('name', name);
    sp.setString('email', email);
    sp.setBool('rememberMe', rememberme);
  }

  //Get User Data

  Future<String?> getUserDataName() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    return sp.getString("name");
  }

  Future<String?> getUserDataEmail() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    return sp.getString("email");
  }

  Future<bool> getUserDataRememberMe() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    return sp.getBool('rememberMe') ?? false;
  }

  //remove user
  Future<void> removeUserData() async {
    SharedPreferences sp = await SharedPreferences.getInstance();

    print("${sp.remove('name')}");
    sp.remove('name');

    print("${sp.remove('email')}");
    sp.remove('email');

    print("${sp.remove('rememberMe')}");
    sp.remove('rememberMe');
  }

  // store user List Data

  Future<void> storeUserListData(List<ListClass> list) async {
    SharedPreferences sp = await SharedPreferences.getInstance();

    List<String> json = list.map((item) => jsonEncode(item.toJson())).toList();

    await sp.setStringList('listData', json); // saves with currentDate ✅
  }

  //Load User List Data
  Future<List<ListClass>> loadUserListData() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    List<String>? jString = sp.getStringList('listData');

    if (jString != null && jString.isNotEmpty) {
      return jString
          .map((jsonItem) => ListClass.fromJson(jsonDecode(jsonItem)))
          .toList();
    } else {
      return [];
    }
  }

  // Delete List of User

  Future<void> deleteUserListData() async {
    SharedPreferences sp = await SharedPreferences.getInstance();
    print("remove userList");
    sp.remove('listData');
    print("after remover userlit");
  }
}
