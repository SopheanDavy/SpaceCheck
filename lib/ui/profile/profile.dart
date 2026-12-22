import 'package:flutter/material.dart';
import '../../model/user.dart';
import '../../services/profile_service.dart';
import 'create_profile_form.dart';

class SelectUserScreen extends StatefulWidget {
  const SelectUserScreen({super.key});

  @override
  State<SelectUserScreen> createState() => _SelectUserScreenState();
}

class _SelectUserScreenState extends State<SelectUserScreen> {
  final ProfileService _profileService = ProfileService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 109, 141, 185),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color.fromARGB(255, 102, 156, 233),
        title: const Row(
          children: [
            Icon(Icons.home, color: Colors.white),
            SizedBox(width: 10),
            Text(
              'SpaceCheck',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 750),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 8,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(                 
                  'Let choose your profile',
                  style: TextStyle(
                    fontSize: 28,
                    
                    color: Color.fromARGB(255, 248, 249, 250),
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Choose your account',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 30),

                Expanded(
                  child: ListView.builder(
                          itemCount: _profileService.users.length,
                          itemBuilder: (context, index) {
                            final user = _profileService.users[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: _buildUserCard(user),
                            );
                          },
                        ),
                ),
                const SizedBox(height: 35),

                Center(
                  child: Column(
                    children: [
                      const Text(
                        'New user',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),

                      OutlinedButton.icon(
                        onPressed: _showAddUserDialog,
                        
                        label: const Text(
                          'Let create new profile',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                          side: const BorderSide(
                            color: Colors.white,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildUserCard(User user) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 6,
        ),
      
        title: Text(
          user.name,
          style: const TextStyle(
            fontSize: 16,
            color: Color(0xFF1E293B),
          ),
        ),
        subtitle: Text(
          user.roomNumber,
          style: const TextStyle(
            fontSize: 13,
            color: Color(0xFF64748B),
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios_rounded,
          size: 18,
          color: Color(0xFF94A3B8),
        ),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Logged in as ${user.name} (${user.roomNumber})',
              ),
            ),
          );
        },
      ),
    );
  }

  
void _showAddUserDialog() async {
  final User? newUser = await showModalBottomSheet<User>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => const CreateProfileForm(),
  );

  if (newUser == null) return;

  setState(() {
    _profileService.createProfile(
      newUser.name,
      roomNumber: newUser.roomNumber,
    );
  });
}

}
