class Model {
  String? name;
  String? email;
  bool? rememberMe;

  Model({required this.name, required this.email, required this.rememberMe});
}

class ListClass {
  String note;
  String authorName;
  String currentDate; // already here ✅

  ListClass({
    required this.note,
    required this.currentDate,
    required this.authorName,
  });

  Map<String, dynamic> toJson() {
    return {
      'note': note,
      'authorName': authorName,
      'currentDate': currentDate, // ✅ must save it
    };
  }

  factory ListClass.fromJson(Map<String, dynamic> json) {
    return ListClass(
      note: json['note'],
      authorName: json['authorName'],
      currentDate: json['currentDate'] ?? " ",
    );
  }
}
