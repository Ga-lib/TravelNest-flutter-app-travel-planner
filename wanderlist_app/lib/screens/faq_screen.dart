import 'package:flutter/material.dart';

class FaqItem {
  final String question;
  final String answer;

  const FaqItem(this.question, this.answer);
}

const List<FaqItem> faqItems = [
  FaqItem(
    'How do I save a place?',
    'Open a place from the home screen and tap "SAVE PLACE" '
        'or the heart icon. It then appears in Saved Places.',
  ),
  FaqItem(
    'Where can I see my saved places?',
    'Tap "Saved Places" in the bottom bar of the home screen. '
        'From there you can open a place again or remove it.',
  ),
  FaqItem(
    'How do I find a place?',
    'Type in the search bar on the home screen. '
        'TravelNest searches place names and descriptions.',
  ),
  FaqItem(
    'Can I change my name?',
    'Yes. Go to Profile > Settings and edit your display name.',
  ),
  FaqItem(
    'Is my data stored online?',
    'No. Accounts and saved places are kept on this device '
        'only while the app is open.',
  ),
  FaqItem(
    'Is there a demo account?',
    'Yes. Sign in with username "demo" and password "travel123".',
  ),
];

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'FAQ',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: faqItems.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = faqItems[index];
          return Container(
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5E9),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Theme(
              data: Theme.of(context)
                  .copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                leading: const Icon(Icons.help_outline,
                    color: Color(0xFF388E3C)),
                title: Text(
                  item.question,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                childrenPadding:
                    const EdgeInsets.fromLTRB(16, 0, 16, 16),
                expandedCrossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.answer,
                      style: const TextStyle(color: Colors.black87)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
