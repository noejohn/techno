import 'package:flutter/material.dart';
import '../widgets/admin_sidebar.dart';

class AdminConcerns extends StatelessWidget {
  const AdminConcerns({super.key});

  @override
  Widget build(BuildContext context) {
    final concerns = [
      {
        'name': 'John Doe',
        'subject': 'Duplicate Sanction',
        'date': '2023-11-21',
        'status': 'New',
      },
      {
        'name': 'Jane Smith',
        'subject': 'Incorrect Hours',
        'date': '2023-11-20',
        'status': 'In Progress',
      },
      {
        'name': 'Peter Jones',
        'subject': 'Other',
        'date': '2023-11-19',
        'status': 'Resolved',
      },
    ];

    Color _statusColor(String status) {
      switch (status) {
        case 'New':
          return const Color(0xFFE53935);
        case 'In Progress':
          return const Color(0xFF9E9E9E);
        case 'Resolved':
          return const Color(0xFF8D4CF6);
        default:
          return const Color(0xFF9E9E9E);
      }
    }

    return Scaffold(
      body: Row(
        children: [
          const AdminSidebar(active: 'concerns'),
          Expanded(
            child: Container(
              color: const Color(0xFFF6F8FA),
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 6),
                  const Text('Student Concerns', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Inbox', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                          const SizedBox(height: 6),
                          const Text('Review and address concerns submitted by students.'),
                          const SizedBox(height: 12),
                          Container(
                            decoration: BoxDecoration(border: Border(top: BorderSide(color: Colors.grey.shade200))),
                            child: Table(
                              columnWidths: const {
                                0: FlexColumnWidth(2),
                                1: FlexColumnWidth(2),
                                2: FlexColumnWidth(2),
                                3: FlexColumnWidth(1),
                                4: FlexColumnWidth(1),
                              },
                              border: TableBorder.symmetric(outside: BorderSide.none, inside: BorderSide(color: Colors.grey.shade200)),
                              children: [
                                TableRow(
                                  decoration: BoxDecoration(color: Colors.grey[50]),
                                  children: [
                                    Padding(padding: const EdgeInsets.all(12.0), child: Text('Student Name', style: TextStyle(color: Colors.grey[700]))),
                                    Padding(padding: const EdgeInsets.all(12.0), child: Text('Subject', style: TextStyle(color: Colors.grey[700]))),
                                    Padding(padding: const EdgeInsets.all(12.0), child: Text('Date Submitted', style: TextStyle(color: Colors.grey[700]))),
                                    Padding(padding: const EdgeInsets.all(12.0), child: Text('Status', style: TextStyle(color: Colors.grey[700]))),
                                    Padding(padding: const EdgeInsets.all(12.0), child: Text('Actions', style: TextStyle(color: Colors.grey[700]))),
                                  ],
                                ),
                                for (final c in concerns)
                                  TableRow(
                                    decoration: const BoxDecoration(color: Colors.white),
                                    children: [
                                      Padding(padding: const EdgeInsets.all(12.0), child: Text(c['name']!)),
                                      Padding(padding: const EdgeInsets.all(12.0), child: Text(c['subject']!)),
                                      Padding(padding: const EdgeInsets.all(12.0), child: Text(c['date']!)),
                                      Padding(
                                        padding: const EdgeInsets.all(10.0),
                                        child: Align(
                                          alignment: Alignment.centerLeft,
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: _statusColor(c['status']!).withOpacity(0.15),
                                              borderRadius: BorderRadius.circular(999),
                                            ),
                                            child: Text(
                                              c['status']!,
                                              style: TextStyle(color: _statusColor(c['status']!), fontWeight: FontWeight.w600, fontSize: 12),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Align(
                                          alignment: Alignment.centerRight,
                                          child: OutlinedButton.icon(
                                            onPressed: () {},
                                            icon: const Icon(Icons.visibility),
                                            label: const Text('View'),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
