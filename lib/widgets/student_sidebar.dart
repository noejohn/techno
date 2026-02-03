import 'package:flutter/material.dart';

class StudentSidebar extends StatelessWidget {
  final String active;
  const StudentSidebar({super.key, this.active = 'dashboard'});

  Widget _sideItem(IconData icon, String label, String id, BuildContext context) {
    final selected = active == id;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        dense: true,
        onTap: () {
          switch (id) {
            case 'dashboard':
              Navigator.of(context).pushReplacementNamed('/student');
              break;
            case 'sanctions':
              Navigator.of(context).pushReplacementNamed('/student/sanctions');
              break;
            case 'hours':
              Navigator.of(context).pushReplacementNamed('/student/service-hours');
              break;
            case 'records':
              Navigator.of(context).pushReplacementNamed('/student/records');
              break;
            case 'help':
              Navigator.of(context).pushReplacementNamed('/student/help-center');
              break;
          }
        },
        leading: Icon(icon, color: selected ? Colors.white : Colors.white70, size: 20),
        title: Text(label, style: TextStyle(color: selected ? Colors.white : Colors.white70)),
        tileColor: selected ? Colors.white.withOpacity(0.12) : Colors.transparent,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      color: const Color(0xFF2A1A36),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.person_outline, color: Colors.white),
              const SizedBox(width: 10),
              const Text('Student Portal', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 24),
          _sideItem(Icons.dashboard, 'Dashboard', 'dashboard', context),
          _sideItem(Icons.gavel, 'My Sanctions', 'sanctions', context),
          _sideItem(Icons.access_time, 'My Service Hours', 'hours', context),
          _sideItem(Icons.history, 'My Records', 'records', context),
          _sideItem(Icons.help_outline, 'Help Center', 'help', context),
          const Spacer(),
          GestureDetector(
            onTap: () => Navigator.of(context).pushReplacementNamed('/login'),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Text('Logout', style: TextStyle(color: Colors.white70)),
            ),
          ),
        ],
      ),
    );
  }
}
