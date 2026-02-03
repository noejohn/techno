import 'package:flutter/material.dart';
import '../widgets/admin_sidebar.dart';

class AdminServiceHours extends StatelessWidget {
  const AdminServiceHours({super.key, this.activeKey = 'service'});

  final String activeKey;

  void _showValidationDialog(BuildContext context, Map<String, String> submission) {
    showDialog<void>(
      context: context,
      barrierColor: const Color.fromARGB(153, 0, 0, 0),
      builder: (context) {
        return Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 980),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text('Validate Submission', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                          SizedBox(height: 4),
                          Text(
                            'Review the details and use the AI tool to check the authenticity of the proof.',
                            style: TextStyle(color: Colors.grey, fontSize: 12),
                          ),
                        ],
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 5,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Submission Details', style: TextStyle(fontWeight: FontWeight.w600)),
                            const SizedBox(height: 12),
                            _detailRow('Student', submission['name'] ?? ''),
                            _detailRow('Date', submission['date'] ?? ''),
                            _detailRow('Hours', submission['hours'] ?? ''),
                            _detailRow('Description', submission['desc'] ?? ''),
                            const SizedBox(height: 10),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?auto=format&fit=crop&w=900&q=60',
                                height: 180,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 18),
                      Expanded(
                        flex: 4,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('AI Verification', style: TextStyle(fontWeight: FontWeight.w600)),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.auto_awesome, size: 18),
                                label: const Text('Verify with AI'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF9C4DFF),
                                  padding: const EdgeInsets.symmetric(vertical: 12),
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFF1F1),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: const Color(0xFFEF4444)),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Row(
                                    children: [
                                      Icon(Icons.warning_amber, color: Color(0xFFEF4444), size: 18),
                                      SizedBox(width: 6),
                                      Text('Image is likely from the internet.', style: TextStyle(fontWeight: FontWeight.w600)),
                                    ],
                                  ),
                                  SizedBox(height: 6),
                                  Text(
                                    'The image depicts a generic scene of rocks and water, completely lacking any context or '
                                    'identifiable elements that would suggest it is a personal photograph documenting '
                                    'community service. It appears to be a widely available nature or stock photograph, '
                                    'not a genuine record of a specific activity.',
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Cancel'),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.close, size: 18),
                        label: const Text('Reject'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFEF4444),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(Icons.check_circle, size: 18),
                        label: const Text('Approve'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF9C4DFF),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text('$label:', style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final submissions = [
      {'name': 'John Doe', 'date': '2023-11-18', 'hours': '3', 'desc': 'Donation sorting at local charity.'},
      {'name': 'Peter Jones', 'date': '2023-11-20', 'hours': '5', 'desc': 'Park cleanup event.'},
    ];

    return Scaffold(
      body: Row(
        children: [
          AdminSidebar(active: activeKey),
          Expanded(
            child: Container(
              color: const Color(0xFFF6F8FA),
              padding: const EdgeInsets.all(18.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 6),
                  const Text('Community Service Validation', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  Card(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    child: Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Pending Submissions', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                          const SizedBox(height: 8),
                          const Text('Review and validate student-submitted community service hours.'),
                          const SizedBox(height: 12),
                          // Table header
                          Container(
                            decoration: BoxDecoration(border: Border(top: BorderSide(color: Colors.grey.shade200))),
                            child: Table(
                              columnWidths: const {
                                0: FlexColumnWidth(2),
                                1: FlexColumnWidth(1),
                                2: FlexColumnWidth(1),
                                3: FlexColumnWidth(4),
                                4: FlexColumnWidth(1),
                              },
                              border: TableBorder.symmetric(outside: BorderSide.none, inside: BorderSide(color: Colors.grey.shade200)),
                              children: [
                                TableRow(
                                  decoration: BoxDecoration(color: Colors.grey[50]),
                                  children: [
                                    Padding(padding: const EdgeInsets.all(12.0), child: Text('Student Name', style: TextStyle(color: Colors.grey[700]))),
                                    Padding(padding: const EdgeInsets.all(12.0), child: Text('Date', style: TextStyle(color: Colors.grey[700]))),
                                    Padding(padding: const EdgeInsets.all(12.0), child: Text('Hours', style: TextStyle(color: Colors.grey[700]))),
                                    Padding(padding: const EdgeInsets.all(12.0), child: Text('Description', style: TextStyle(color: Colors.grey[700]))),
                                    Padding(padding: const EdgeInsets.all(12.0), child: Text('Actions', style: TextStyle(color: Colors.grey[700]))),
                                  ],
                                ),
                                // Data rows
                                for (var s in submissions)
                                  TableRow(
                                    decoration: BoxDecoration(color: Colors.white),
                                    children: [
                                      Padding(padding: const EdgeInsets.all(12.0), child: Text(s['name']!)),
                                      Padding(padding: const EdgeInsets.all(12.0), child: Text(s['date']!)),
                                      Padding(padding: const EdgeInsets.all(12.0), child: Text(s['hours']!)),
                                      Padding(padding: const EdgeInsets.all(12.0), child: Text(s['desc']!)),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Align(
                                          alignment: Alignment.centerRight,
                                          child: ElevatedButton(
                                            onPressed: () {
                                              _showValidationDialog(context, s);
                                            },
                                            style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black, side: BorderSide(color: Colors.grey.shade300)),
                                            child: const Text('Validate'),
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
