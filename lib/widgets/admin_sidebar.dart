import 'package:flutter/material.dart';

class AdminSidebar extends StatelessWidget {
  final String active;
  const AdminSidebar({super.key, this.active = 'dashboard'});

  Widget _sideItem(IconData icon, String label, String id, BuildContext context) {
    final selected = active == id;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        dense: true,
        onTap: () {
          switch (id) {
            case 'dashboard':
              Navigator.of(context).pushReplacementNamed('/admin');
              break;
            case 'students':
              Navigator.of(context).pushReplacementNamed('/admin/students');
              break;
            case 'sanctions':
              Navigator.of(context).pushReplacementNamed('/admin/sanctions');
              break;
            case 'service':
              Navigator.of(context).pushReplacementNamed('/admin/service');
              break;
            case 'reports':
              Navigator.of(context).pushReplacementNamed('/admin/reports');
              break;
            case 'concerns':
              Navigator.of(context).pushReplacementNamed('/admin/concerns');
              break;
          }
        },
        leading: Icon(icon, color: selected ? Colors.white : Colors.white70, size: 20),
        title: Text(label, style: TextStyle(color: selected ? Colors.white : Colors.white70)),
        tileColor: selected ? Colors.black26 : Colors.transparent,
        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      color: const Color(0xFF2E1539),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 6),
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(color: Colors.black, shape: BoxShape.circle),
                child: const Center(child: Text('N', style: TextStyle(color: Colors.white))),
              ),
              const SizedBox(width: 10),
              const Text('Admin Panel', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 24),
          _sideItem(Icons.dashboard, 'Dashboard', 'dashboard', context),
          _sideItem(Icons.people, 'Students', 'students', context),
          _sideItem(Icons.gavel, 'Sanctions', 'sanctions', context),
          _sideItem(Icons.access_time, 'Service Hours', 'service', context),
          _sideItem(Icons.bar_chart, 'Reports', 'reports', context),
          _sideItem(Icons.report_problem, 'Concerns', 'concerns', context),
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
