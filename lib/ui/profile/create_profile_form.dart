import 'package:flutter/material.dart';

import '../../model/user.dart';
import '../../services/profile_service.dart';

class CreateProfileForm extends StatefulWidget {
  const CreateProfileForm({super.key});

  @override
  State<CreateProfileForm> createState() => _CreateProfileFormState();
}

class _CreateProfileFormState extends State<CreateProfileForm> {
  final _formKey = GlobalKey<FormState>();
  final ProfileService _profileService = ProfileService();
  String userName = '';
  String roomNumber = '';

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
    if (!_formKey.currentState!.validate()) return;

    
      final newUser = _profileService.createProfile(
        userName,
        roomNumber: roomNumber,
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
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Create a new profile',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                style: const TextStyle(color: Colors.black),
                decoration: const InputDecoration(
                  labelText: 'Full Name',
                  labelStyle: TextStyle(color: Colors.black),
                ),

                onChanged: onNameChanged,
              ),

              const SizedBox(height: 10),

              TextFormField(
                style: const TextStyle(color: Colors.black),
                decoration: const InputDecoration(
                  labelText: 'Room ID',
                  labelStyle: TextStyle(color: Colors.black),
                ),
                autovalidateMode: AutovalidateMode.onUserInteraction,
                validator: (value) {
                  final roomId = value?.trim() ?? '';
              
                  if (!_profileService.isRoomNumberAvailable(roomId)) {
                    return 'This room ID is already in use.';
                  }
                  return null;
                },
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
      ),
    );
  }
}
