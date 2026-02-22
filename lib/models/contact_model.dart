const String tblContact = 'tbl_contact';
const String tblContactColId = 'id';
const String tblContactColName = 'name';
const String tblContactColMobile = 'mobile';
const String tblContactColFavorite = 'favorite';

class ContactModel {
  int? id;
  String name;
  String mobile;
  bool favorite;

  ContactModel({
    this.id,
    required this.name,
    required this.mobile,
    this.favorite = false,
  });

  factory ContactModel.fromMap(Map<String, dynamic> map) => ContactModel(
        id: map[tblContactColId],
        name: map[tblContactColName],
        mobile: map[tblContactColMobile],
        favorite: map[tblContactColFavorite] == 1 ? true : false,
      );

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      tblContactColName: name,
      tblContactColMobile: mobile,
      tblContactColFavorite: favorite ? 1 : 0,
    };
    if (id != null) {
      map[tblContactColId] = id;
    }
    return map;
  }
}
