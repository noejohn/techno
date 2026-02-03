import 'package:flutter/material.dart';
import '../widgets/admin_sidebar.dart';

class AdminStudentView extends StatelessWidget {
  const AdminStudentView({super.key});

  static const Color _pageBg = Color(0xFFF6F8FA);
  static const Color _cardBorder = Color(0xFFD6D9E0);

  @override
  Widget build(BuildContext context) {
    final sanctions = [
      const _SanctionRow(
        violation: 'Vandalism',
        requiredHours: '10',
        completedHours: '4',
        status: 'Active',
        dateIssued: '2024-03-01',
        dueDate: '2024-05-01',
      ),
      const _SanctionRow(
        violation: 'Late submission of project',
        requiredHours: '2',
        completedHours: '2',
        status: 'Completed',
        dateIssued: '2023-09-15',
        dueDate: '2023-09-30',
      ),
    ];

    return Scaffold(
      body: Row(
        children: [
          const AdminSidebar(active: 'students'),
          Expanded(
            child: Container(
              color: _pageBg,
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 18.0, vertical: 14.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: const [
                            Icon(Icons.menu),
                            SizedBox(width: 8),
                            Text('Sanction', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                          ],
                        ),
                        const SizedBox.shrink(),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        OutlinedButton.icon(
                          onPressed: () => Navigator.of(context).pushReplacementNamed('/admin/students'),
                          icon: const Icon(Icons.arrow_back, size: 18),
                          label: const Text('Back to Students'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                            foregroundColor: Colors.black87,
                            side: BorderSide(color: _cardBorder),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.notifications, size: 18),
                          label: const Text('1 Overdue Sanction'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFEF4444),
                            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _studentInfoCard(),
                    const SizedBox(height: 16),
                    _sanctionsCard(sanctions),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _studentInfoCard() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: _cardBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('John Doe', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text('Student ID: S001', style: TextStyle(color: Colors.grey[600])),
            const SizedBox(height: 16),
            const Text('Email: ', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 2),
            const Text('john.doe@school.edu'),
            const SizedBox(height: 6),
            const Text('Department: ', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 2),
            const Text('College of Engineering and Information Technology'),
            const SizedBox(height: 6),
            const Text('Sanction Status: ', style: TextStyle(fontWeight: FontWeight.w600)),
            const SizedBox(height: 2),
            const Text('With Sanction'),
          ],
        ),
      ),
    );
  }

  Widget _sanctionsCard(List<_SanctionRow> rows) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: _cardBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Sanctions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text(
              'All sanctions assigned to this student. Click the trash icon to remove a sanction.',
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: _cardBorder),
                borderRadius: BorderRadius.circular(8),
                color: Colors.white,
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    child: Row(
                      children: const [
                        Expanded(flex: 4, child: Text('Violation', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
                        Expanded(flex: 2, child: Text('Required Hours', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
                        Expanded(flex: 2, child: Text('Completed Hours', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
                        Expanded(flex: 2, child: Text('Status', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
                        Expanded(flex: 2, child: Text('Date Issued', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
                        Expanded(flex: 2, child: Text('Due Date', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
                        Expanded(
                          flex: 1,
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Text('Actions', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  for (final row in rows) _SanctionRowWidget(data: row),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SanctionRow {
  final String violation;
  final String requiredHours;
  final String completedHours;
  final String status;
  final String dateIssued;
  final String dueDate;

  const _SanctionRow({
    required this.violation,
    required this.requiredHours,
    required this.completedHours,
    required this.status,
    required this.dateIssued,
    required this.dueDate,
  });
}

class _SanctionRowWidget extends StatelessWidget {
  final _SanctionRow data;
  const _SanctionRowWidget({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          Expanded(flex: 4, child: Text(data.violation, style: const TextStyle(fontSize: 12))),
          Expanded(flex: 2, child: Text(data.requiredHours, style: const TextStyle(fontSize: 12))),
          Expanded(flex: 2, child: Text(data.completedHours, style: const TextStyle(fontSize: 12))),
          Expanded(flex: 2, child: Text(data.status, style: const TextStyle(fontSize: 12))),
          Expanded(flex: 2, child: Text(data.dateIssued, style: const TextStyle(fontSize: 12))),
          Expanded(flex: 2, child: Text(data.dueDate, style: const TextStyle(fontSize: 12))),
          Expanded(
            flex: 1,
            child: Align(
              alignment: Alignment.centerRight,
              child: IconButton(
                onPressed: () {},
                icon: const Icon(Icons.delete_outline, color: Color(0xFFEF4444)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
