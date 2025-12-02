import 'package:demo/provider/roomProvider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RoomDetails extends StatelessWidget {
  const RoomDetails({super.key});

  @override
  Widget build(BuildContext context) {
    final roomProvider = context.watch<RoomProvider>();

    return AlertDialog(
      title: Text("Room ${roomProvider.selectedRoom['id']}"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text("Type :${roomProvider.selectedRoom['type']}"),
          Text("Status :${roomProvider.selectedRoom['status']}"),
          SizedBox(height: 10),
          if (roomProvider.selectedRoom['guests'] != null)
            Column(
              children: roomProvider.selectedRoom['guests']
                  .map<Widget>((g) => Text("${g['name']}---- ${g['phone']}"))
                  .toList(),
            ),
        ],
      ),
      actions: [
        if (roomProvider.selectedRoom['status'] == 'Cleaning')
          ElevatedButton(
            onPressed: () async {
              await context.read<RoomProvider>().markClean(
                roomProvider.selectedRoom['id'],
              );
            },
            child: Text("Cleaning"),
          ),

        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text("Close"),
        ),
      ],
    );
  }
}
