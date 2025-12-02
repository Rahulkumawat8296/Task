import 'package:demo/screens/room_details.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/roomProvider.dart';
import '../provider/vehicalProvider.dart';

class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({super.key});

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen> {
  @override
  Widget build(BuildContext context) {
    final roomProvider = context.watch<RoomProvider>();
    final vehicalProvider = context.watch<VehicalProvider>();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red.shade900,
        title: Text(
          "DashBoard",
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 22),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Card(
              margin: EdgeInsets.all(12),
              child: Column(
                children: [
                  Text(
                    "HOTEL ROOMS",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),

                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: roomProvider.room.length,
                    itemBuilder: (context, index) {
                      final r = roomProvider.room[index];
                      return ListTile(
                        title: Text("Room ${r['id']}"),
                        subtitle: Text("Status ${r['status']}"),
                        onTap: () async {
                          await context.read<RoomProvider>().fetchRoomDetails(
                            r['id'],
                          );
                          showDialog(
                            context: context,
                            builder: (_) => RoomDetails(),
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: 13),

            Card(
              margin: EdgeInsets.all(12),
              child: Column(
                children: [
                  Text(
                    "FLEET VEHICLES",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),

                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: vehicalProvider.vehicles.length,
                    itemBuilder: (context, index) {
                      final v = vehicalProvider.vehicles[index];
                      return ListTile(
                        title: Text("Vehicle ${v['id']}"),
                        subtitle: Text("Speed ${v['speed']}"),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
