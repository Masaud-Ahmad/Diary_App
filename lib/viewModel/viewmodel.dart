import 'package:diaryapp/Model/model.dart';
import 'package:diaryapp/service/sharepreferences.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Viewmodel extends ChangeNotifier {
  String? _name;
  String? _email;
  bool? _rememberMe;

  String? get name => _name;
  String? get email => _email;
  bool? get rememberMe => _rememberMe;

  Sharepreference shareHelper = Sharepreference();
  //Store User Data by share helper class
  void storuser(Model model) async {
    await shareHelper.storeUserData(
      model.name!,
      model.email!,
      model.rememberMe!,
    );

    notifyListeners();
  }

  //Get user Data By shareHelper object

  Future<void> loadUserData() async {
    _name = await shareHelper.getUserDataName();
    _email = await shareHelper.getUserDataEmail();
    _rememberMe = await shareHelper.getUserDataRememberMe();
    notifyListeners();
  }

  //remove userData
  Future<void> removeData() async {
    print("remove method");
    print("Before removed userData");
    await shareHelper.removeUserData(); // clears storage
    print("removed userData");

    print("Before removed userList");
    await shareHelper.deleteUserListData();
    print("remove userList");
    _name = null; // clears in-memory values
    _email = null;
    _rememberMe = false;
    _data.clear();
    notifyListeners(); // refreshes widgets
  }

  //add Data inside list
  final List<ListClass> _data = [];

  List<ListClass> get data => _data;

  void added(String note, String aN) {
    String cD = DateFormat(
      'yyyy-MM-dd HH:mm',
    ).format(DateTime.now()); // ✅ current time
    _data.add(ListClass(note: note, authorName: aN, currentDate: cD));
    storelist();
    notifyListeners();
  }

  void storelist() async {
    await shareHelper.storeUserListData(_data);
  }

  void loadList() async {
    final loadData = await shareHelper.loadUserListData();
    _data.clear();
    if (loadData.isNotEmpty) {
      _data.addAll(loadData);
      notifyListeners();
    }
  }

  void updateList(int index, String note, String author) {
    String cD = DateFormat(
      'yyyy-MM-dd HH:mm',
    ).format(DateTime.now()); // ✅ update time
    _data[index] = ListClass(note: note, authorName: author, currentDate: cD);
    shareHelper.storeUserListData(_data);
    notifyListeners();
  }

  void deleteList(int index) {
    _data.removeAt(index);
    shareHelper.storeUserListData(_data);
    notifyListeners();
  }
}
