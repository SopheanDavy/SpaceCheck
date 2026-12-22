import 'package:flutter/material.dart';

import '../../model/user.dart';

class CreateProfileForm extends StatefulWidget {
  const CreateProfileForm({super.key});

  @override
  State<CreateProfileForm> createState() => _CreateProfileFormState();
}

class _CreateProfileFormState extends State<CreateProfileForm> {
  String userName = '';
  String roomNumber = '';
  String userId = '';

  void onNameChanged(String value) {
    setState(() {
      userName = value;
    });
  }

  void onRoomChanged(String value) {
    setState(() {
      roomNumber = value;
    });
  }

  bool get isFormValid =>
      userName.trim().isNotEmpty && roomNumber.trim().isNotEmpty;

  void onCreate() {
    final newUser = User(
      id: userId.toString(),
      name: userName.trim(),
      roomNumber: roomNumber.trim(),
    );

    Navigator.pop<User>(context, newUser);
  }

  void onCancel() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.95,
      decoration: const BoxDecoration(
        color: Color.fromARGB(255, 255, 255, 255),
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Create a new profile',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 0, 0, 0),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
              decoration: const InputDecoration(
                labelText: 'Full Name',
                labelStyle: TextStyle(color: Color.fromARGB(179, 0, 0, 0)),
              ),
              onChanged: onNameChanged,
            ),

            const SizedBox(height: 10),

            TextField(
              style: const TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
              decoration: const InputDecoration(
                labelText: 'Room Number',
                labelStyle: TextStyle(color: Color.fromARGB(179, 0, 0, 0)),
              ),
              onChanged: onRoomChanged,
            ),

            const Spacer(),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(onPressed: onCancel, child: const Text('Cancel')),

                const SizedBox(width: 10),

                ElevatedButton(
                  onPressed: isFormValid ? onCreate : null,
                  child: const Text('Create'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
