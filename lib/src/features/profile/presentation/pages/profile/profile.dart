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
            label: const Text(
              'data',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            icon: const Icon(
              CupertinoIcons.back,
              color: Colors.black,
            ),
          )),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            height: 20,
          ),
          const Padding(
            padding: EdgeInsets.only(left: 16),
            child: Text(
              'Профиль',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(
            height: 30,
          ),
          Container(
            color: Colors.grey.shade200,
            height: 195,
            width: MediaQuery.of(context).size.width,
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    CupertinoIcons.profile_circled,
                    color: Colors.black,
                    size: 120,
                  ),
                  Text(
                    'Изменить',
                    style: TextStyle(fontSize: 11),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Column(
              children: [
                _buildTableRow('Ваше имя', 'Имя Фамилия'),
                _buildTableRow('Телефон', '+375 (00) 000-00-00'),
                _buildTableRow('Почта', 'tyiu@yte.ru'),
              ],
            ),
          )
        ],
      ),
    );
  }

  Row _buildTableRow(String label, String value) {
    return Row(
      children: [
        const SizedBox(height: 30),
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: const TextStyle(fontSize: 14),
          ),
        ),
        const SizedBox(width: 30),
        Text(
          value,
          style: const TextStyle(fontSize: 14),
        ),
      ],
    );
  }
}
