import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          leadingWidth: 100,
          leading: TextButton.icon(
            onPressed: () {
              Navigator.pop(context);
            },
            label: const Text('data'),
            icon: Icon(CupertinoIcons.back),
          )
          // title: const Text(
          //   'Назад',
          // ),
          ),
      body: const Center(
          child: Text(
        'DATA',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      )),
    );
  }
}
