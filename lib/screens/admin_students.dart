import 'package:flutter/material.dart';
import '../widgets/admin_sidebar.dart';

class AdminStudents extends StatelessWidget {
  const AdminStudents({super.key});

  // Sidebar is provided by AdminSidebar widget.

  Widget _studentRow(BuildContext context, String id, String name, String dept, String status) {
    return Container(
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: Colors.grey.shade200))),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
      child: Row(
        children: [
          SizedBox(width: 80, child: Text(id)),
          Expanded(child: Text(name)),
          Expanded(child: Text(dept)),
          SizedBox(width: 140, child: Text(status)),
          SizedBox(
            width: 180,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton.icon(
                          onPressed: () {
                    Navigator.of(context).pushNamed('/admin/students/view');
                  },
                  icon: const Icon(Icons.remove_red_eye, size: 18),
                  label: const Text('View'),
                ),
                const SizedBox(width: 8),
                OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.add, size: 18), label: const Text('Add Sanction')),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final students = [
      ['S001', 'John Doe', 'College of Engineering and Information Technology', 'With Sanction'],
      ['S002', 'Jane Smith', 'College of Arts and Sciences', 'Cleared'],
      ['S003', 'Peter Jones', 'College of Engineering and Information Technology', 'With Sanction'],
      ['S004', 'Mary Johnson', 'College of Business and Accountancy', 'Cleared'],
    ];

    return Scaffold(
      body: Row(
        children: [
          const AdminSidebar(active: 'students'),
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
                        Row(
                          children: [
                            SizedBox(
                              width: 280,
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: 'Search by name or ID...',
                                  fillColor: Colors.white,
                                  filled: true,
                                  prefixIcon: const Icon(Icons.search),
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), border: Border.all(color: const Color(0xFF9C4DFF))),
                              child: DropdownButton<String>(
                                value: 'All Departments',
                                underline: const SizedBox.shrink(),
                                items: const [
                                  DropdownMenuItem(value: 'All Departments', child: Text('All Departments')),
                                ],
                                onChanged: (_) {},
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    const Text('Student Management', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Card(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      child: Column(
                        children: [
                          // header row
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                            child: Row(
                              children: const [
                                SizedBox(width: 80, child: Text('Student ID')),
                                Expanded(child: Text('Name')),
                                Expanded(child: Text('Department')),
                                SizedBox(width: 140, child: Text('Status')),
                                SizedBox(width: 180, child: Text('Actions')),
                              ],
                            ),
                          ),
                          const Divider(height: 1),
                          // rows
                          ...students.map((s) => _studentRow(context, s[0], s[1], s[2], s[3])),
                        ],
                      ),
                    ),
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
