import 'package:flutter/cupertino.dart';

class RoomProvider extends ChangeNotifier {
  List room = [
    {"id": 101, "type": "Deluxe", "status": "Available"},
    {"id": 102, "type": "Suite", "status": "Occupied"},
    {"id": 103, "type": "Standard", "status": "Cleaning"},
  ];

  Map selectedRoom = {};
  Future fetchRoomDetails(int id,) async {
    if (id == 102) {
      selectedRoom = {
        "id": 102,
        "type": "Suite",
        "status": "Occupied",
        "guests": [
          {"name": "Rahul", "phone": "9999988888"},
          {"name": "Pooja", "phone": "9998877777"},
        ],
      };
    } else {
      selectedRoom = room.firstWhere((e) => e['id'] == id);
    }
    notifyListeners();
  }

  Future markClean(int id) async {
    int index = room.indexWhere((test) => test['id'] == id);
    room[index]['status'] = 'Available';
    notifyListeners();
  }
}
