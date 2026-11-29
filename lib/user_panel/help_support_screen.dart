import 'package:flutter/material.dart';
import 'package:stylio_salon_booking/resources/textplaceholder.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          helpAndSupportOption,
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Contact Channels Card Header
              const Text(
                'Contact Customer Support',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _buildContactCard(
                      context,
                      icon: Icons.phone_in_talk_rounded,
                      title: 'Call Us',
                      subtitle: '+91 9876543210',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Calling Support +91 9876543210...')),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildContactCard(
                      context,
                      icon: Icons.email_outlined,
                      title: 'Email Us',
                      subtitle: 'support@gmail.com',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Opening Email Support...')),
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _buildContactCard(
                      context,
                      icon: Icons.chat_outlined,
                      title: 'WhatsApp',
                      subtitle: 'Direct Chat',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Opening WhatsApp Chat...')),
                        );
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // FAQ Section
              const Text(
                'Frequently Asked Questions (FAQ)',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              const SizedBox(height: 12),

              _buildFaqTile(
                question: 'How do I cancel my salon booking?',
                answer:
                    'Go to My Bookings from the profile menu, locate your upcoming appointment, and tap "Cancel Booking".',
              ),
              const Divider(height: 20),

              _buildFaqTile(
                question: 'How do I pay for my appointment?',
                answer:
                    'Payment is made directly at the salon via Cash upon your visit.',
              ),
              const Divider(height: 20),

              _buildFaqTile(
                question: 'What if a time slot is marked FULL?',
                answer:
                    'Full time slots indicate that all stylists are occupied. Please select another time or date.',
              ),
              const Divider(height: 20),

              _buildFaqTile(
                question: 'How can I submit a review for a salon?',
                answer:
                    'Open the salon details page, navigate to the "Reviews" tab, and tap "Gives Reviews".',
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF9EE),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFE5C07B)),
        ),
        child: Column(
          children: [
            Icon(icon, size: 24, color: const Color(0xFFB88E3E)),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 9,
                color: Colors.black54,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFaqTile({required String question, required String answer}) {
    return ExpansionTile(
      tilePadding: EdgeInsets.zero,
      title: Text(
        question,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.black,
        ),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Text(
            answer,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black87,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
