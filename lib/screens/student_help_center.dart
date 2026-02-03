import 'package:flutter/material.dart';
import '../widgets/student_sidebar.dart';

class StudentHelpCenter extends StatelessWidget {
  const StudentHelpCenter({super.key});

  static const Color _pageBg = Color(0xFFF6F8FA);
  static const Color _cardBorder = Color(0xFFD6D9E0);
  static const Color _brand = Color(0xFF9C4DFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          const StudentSidebar(active: 'help'),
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
                    const SizedBox(height: 16),
                    const Text('Help Center & Support', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(
                      'Report an issue or ask a question about your sanctions.',
                      style: TextStyle(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 24),
                    Align(
                      alignment: Alignment.topCenter,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 620),
                        child: Card(
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                            side: BorderSide(color: _cardBorder),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: const [
                                    Icon(Icons.support_agent, size: 20),
                                    SizedBox(width: 8),
                                    Text('Submit a Concern', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Use this form to report any discrepancies or issues with your account or sanctions.',
                                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                                ),
                                const SizedBox(height: 18),
                                const Text('Subject of Concern', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 6),
                                DropdownButtonFormField<String>(
                                  decoration: _fieldDecoration(),
                                  hint: const Text('Select a reason...'),
                                  items: const [
                                    DropdownMenuItem(value: 'service_hours', child: Text('Service hours issue')),
                                    DropdownMenuItem(value: 'sanction_dispute', child: Text('Sanction dispute')),
                                    DropdownMenuItem(value: 'account', child: Text('Account access')),
                                    DropdownMenuItem(value: 'other', child: Text('Other')),
                                  ],
                                  onChanged: (_) {},
                                ),
                                const SizedBox(height: 16),
                                const Text('Detailed Description', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                                const SizedBox(height: 6),
                                TextFormField(
                                  maxLines: 5,
                                  decoration: _fieldDecoration(
                                    hintText:
                                        'Please provide as much detail as possible, including dates, sanction names, or any other relevant information.',
                                  ),
                                ),
                                const SizedBox(height: 16),
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton.icon(
                                    onPressed: () {},
                                    icon: const Icon(Icons.send, size: 18),
                                    label: const Text('Submit Concern'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: _brand,
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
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

  static InputDecoration _fieldDecoration({String? hintText}) {
    return InputDecoration(
      hintText: hintText,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: _cardBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: _brand),
      ),
    );
  }
}
