import 'package:flutter/material.dart';
import '../widgets/admin_sidebar.dart';

class AdminPanel extends StatelessWidget {
  const AdminPanel({super.key});

  Widget _statCard(String title, String value, String subtitle) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: TextStyle(color: Colors.grey[700])),
            const SizedBox(height: 8),
            Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 6),
            Text(subtitle, style: TextStyle(color: Colors.grey[500], fontSize: 12)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const AdminSidebar(active: 'dashboard'),
          Expanded(
            child: Container(
              color: const Color(0xFFF6F8FA),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.menu),
                            const SizedBox(width: 8),
                            const Text('Sanction', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                          ],
                        ),
                        Container(),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text('Dashboard', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(child: _statCard('Total Students', '125', '+5 from last month')),
                        const SizedBox(width: 12),
                        Expanded(child: _statCard('Students with Active Sanctions', '12', '+2 since last week')),
                        const SizedBox(width: 12),
                        Expanded(child: _statCard('Completed Sanctions', '54', 'This academic year')),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Card(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Recent Activity', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                            const SizedBox(height: 8),
                            Text('No recent activity to display.', style: TextStyle(color: Colors.grey[600])),
                          ],
                        ),
                      ),
                    ),
                    // Rest of page
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
