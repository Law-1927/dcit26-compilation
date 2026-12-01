import 'package:flutter/material.dart';

class SampleModal extends StatelessWidget {
  const SampleModal({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'assets/images/sample_modal_image.png',
                height: 170,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 12),
            ConstrainedBox(
              constraints: const BoxConstraints(maxHeight: 220),
              child: const SingleChildScrollView(
                child: Text(
                  'Flutter makes it possible to build beautiful, natively compiled applications for mobile, web, and desktop from a single codebase.\n\n'
                  'This bounded scrollable area contains a long description so it can fit on a small phone screen. Scroll through the text, then use the close button below.\n\n'
                  'Widgets are composed together to create layouts. Stateful widgets hold changing data, while stateless widgets display information that does not change.\n\n'
                  'Dialogs provide focused information and actions without navigating to a new page.',
                  style: TextStyle(height: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('CLOSE'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
