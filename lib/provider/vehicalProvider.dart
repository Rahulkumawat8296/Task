import 'package:flutter/cupertino.dart';

class VehicalProvider extends ChangeNotifier {
  List vehicles = [
    {"id": "VH01", "driver": "Amit", "status": "Running", "speed": 40},
    {"id": "VH02", "driver": "Ravi", "status": "Idle", "speed": 0},
  ];
VehicalProvider(){
  liveUpdate();
}
  void liveUpdate() {
    Future.delayed(Duration(seconds: 3), () {
      vehicles[0]['speed'] = 45;
      notifyListeners();
    });
  }
}
