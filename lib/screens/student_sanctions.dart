import 'package:flutter/material.dart';
import '../widgets/student_sidebar.dart';

class StudentSanctions extends StatelessWidget {
  const StudentSanctions({super.key});

  @override
  Widget build(BuildContext context) {
    final sanctions = [
      const _SanctionCardData(
        title: 'Vandalism',
        issuedDate: '2023-10-26',
        statusLabel: 'Active',
        statusColor: Color(0xFFE23B3B),
        progressValue: 0.4,
        progressLabel: '4 / 10 hrs',
        progressColor: Color(0xFF9C4DFF),
      ),
      const _SanctionCardData(
        title: 'Disrespect to faculty',
        issuedDate: '2023-09-15',
        statusLabel: 'Completed',
        statusColor: Color(0xFF8B5CF6),
        progressValue: 1.0,
        progressLabel: '2 / 2 hrs',
        progressColor: Color(0xFF9C4DFF),
      ),
    ];

    return Scaffold(
      body: Row(
        children: [
          const StudentSidebar(active: 'sanctions'),
          Expanded(
            child: Container(
              color: const Color(0xFFF6F8FA),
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
                    const SizedBox(height: 16),
                    const Text('My Sanctions', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 6),
                    Text(
                      'A detailed list of all sanctions assigned to you.',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 18),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final cardWidth = constraints.maxWidth >= 980 ? (constraints.maxWidth - 18) / 2 : constraints.maxWidth;
                        return Wrap(
                          spacing: 18,
                          runSpacing: 18,
                          children: [
                            for (final sanction in sanctions)
                              SizedBox(
                                width: cardWidth,
                                child: _SanctionCard(data: sanction),
                              ),
                          ],
                        );
                      },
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

class _SanctionCardData {
  final String title;
  final String issuedDate;
  final String statusLabel;
  final Color statusColor;
  final double progressValue;
  final String progressLabel;
  final Color progressColor;

  const _SanctionCardData({
    required this.title,
    required this.issuedDate,
    required this.statusLabel,
    required this.statusColor,
    required this.progressValue,
    required this.progressLabel,
    required this.progressColor,
  });
}

class _SanctionCard extends StatelessWidget {
  final _SanctionCardData data;
  const _SanctionCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.grey.shade300),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    data.title,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: data.statusColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    data.statusLabel,
                    style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              'Issued: ${data.issuedDate}',
              style: TextStyle(color: Colors.grey[600], fontSize: 12),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Service Hours Progress', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                Text(
                  data.progressLabel,
                  style: TextStyle(color: Colors.grey[700], fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: data.progressValue.clamp(0, 1),
                backgroundColor: const Color(0xFFE9ECF1),
                minHeight: 10,
                valueColor: AlwaysStoppedAnimation<Color>(data.progressColor),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
