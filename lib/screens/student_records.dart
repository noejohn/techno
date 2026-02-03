import 'package:flutter/material.dart';
import '../widgets/student_sidebar.dart';

class StudentRecords extends StatelessWidget {
  const StudentRecords({super.key});

  static const Color _pageBg = Color(0xFFF6F8FA);
  static const Color _cardBorder = Color(0xFFD6D9E0);
  static const Color _brand = Color(0xFF9C4DFF);

  @override
  Widget build(BuildContext context) {
    final sanctionRows = [
      const _SanctionHistoryRow(
        violation: 'Vandalism',
        dateIssued: '2023-10-26',
        hoursRequired: '10',
        status: 'Active',
        statusColor: Color(0xFFE23B3B),
      ),
      const _SanctionHistoryRow(
        violation: 'Disrespect to faculty',
        dateIssued: '2023-09-15',
        hoursRequired: '2',
        status: 'Completed',
        statusColor: _brand,
      ),
    ];

    final serviceRows = [
      const _ServiceHistoryRow(
        dateCompleted: '2023-11-12',
        hours: '2',
        description: 'Library volunteering',
      ),
      const _ServiceHistoryRow(
        dateCompleted: '2023-11-05',
        hours: '2',
        description: 'Campus cleanup drive',
      ),
    ];

    return Scaffold(
      body: Row(
        children: [
          const StudentSidebar(active: 'records'),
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
                        OutlinedButton.icon(
                          onPressed: () {},
                          icon: const Icon(Icons.print, size: 16),
                          label: const Text('Print Records'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                            foregroundColor: Colors.black87,
                            side: BorderSide(color: _cardBorder),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const Text('My Records', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(
                      'A permanent, read-only log of your sanction and service history.',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 16),
                    _sanctionHistoryCard(sanctionRows),
                    const SizedBox(height: 16),
                    _communityHistoryCard(serviceRows),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sanctionHistoryCard(List<_SanctionHistoryRow> rows) {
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
            const Text('Sanction History', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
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
                        Expanded(flex: 3, child: Text('Date Issued', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
                        Expanded(flex: 3, child: Text('Hours Required', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
                        Expanded(
                          flex: 2,
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: Text('Status', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  for (final row in rows) _SanctionHistoryRowWidget(data: row),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _communityHistoryCard(List<_ServiceHistoryRow> rows) {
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
            const Text('Community Service History', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 4),
            Text('Only approved hours are shown here.', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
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
                        Expanded(flex: 3, child: Text('Date Completed', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
                        Expanded(flex: 2, child: Text('Hours', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
                        Expanded(flex: 5, child: Text('Description', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  for (final row in rows) _ServiceHistoryRowWidget(data: row),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SanctionHistoryRow {
  final String violation;
  final String dateIssued;
  final String hoursRequired;
  final String status;
  final Color statusColor;

  const _SanctionHistoryRow({
    required this.violation,
    required this.dateIssued,
    required this.hoursRequired,
    required this.status,
    required this.statusColor,
  });
}

class _SanctionHistoryRowWidget extends StatelessWidget {
  final _SanctionHistoryRow data;
  const _SanctionHistoryRowWidget({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          Expanded(flex: 4, child: Text(data.violation, style: const TextStyle(fontSize: 12))),
          Expanded(flex: 3, child: Text(data.dateIssued, style: const TextStyle(fontSize: 12))),
          Expanded(flex: 3, child: Text(data.hoursRequired, style: const TextStyle(fontSize: 12))),
          Expanded(
            flex: 2,
            child: Align(
              alignment: Alignment.centerRight,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: data.statusColor,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  data.status,
                  style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiceHistoryRow {
  final String dateCompleted;
  final String hours;
  final String description;

  const _ServiceHistoryRow({
    required this.dateCompleted,
    required this.hours,
    required this.description,
  });
}

class _ServiceHistoryRowWidget extends StatelessWidget {
  final _ServiceHistoryRow data;
  const _ServiceHistoryRowWidget({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: Row(
        children: [
          Expanded(flex: 3, child: Text(data.dateCompleted, style: const TextStyle(fontSize: 12))),
          Expanded(flex: 2, child: Text(data.hours, style: const TextStyle(fontSize: 12))),
          Expanded(flex: 5, child: Text(data.description, style: const TextStyle(fontSize: 12))),
        ],
      ),
    );
  }
}
