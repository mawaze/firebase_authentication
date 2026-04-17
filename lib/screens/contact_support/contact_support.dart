import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../auth/topBarMsg/top_bar_msg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class ContactSupport extends StatefulWidget {
  const ContactSupport({super.key});

  @override
  State<ContactSupport> createState() => _ContactSupportState();
}

class _ContactSupportState extends State<ContactSupport> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: _buildContactCard(),
        ),
      ),
    );
  }

  Widget _buildContactCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          // Gradient Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
              gradient: LinearGradient(
                colors: [Colors.deepOrange, Colors.blue],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.chat_bubble_outline, color: Colors.white, size: 18),
                SizedBox(width: 8),
                Text(
                  'CONTACT INFORMATION',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),

          // Contact Options
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                // WhatsApp
                _buildContactOption(
                  icon: FontAwesomeIcons.whatsapp,
                  label: 'WhatsApp',
                  iconColor: Colors.white,
                  iconBgColor: Colors.green,
                  cardBgColor: const Color(0xFFD6F5E3),
                  onTap: () async {
                    final Uri url = Uri.parse(
                      'https://api.whatsapp.com/send/?phone=923192516217&text&type=phone_number&app_absent=0',
                    );
                    if (await canLaunchUrl(url)) {
                      await launchUrl(url, mode: LaunchMode.externalApplication);
                    } else {
                      TopMessage.show(
                        context,
                        'WhatsApp is not installed',
                        backgroundColor: Colors.red,
                        icon: Icons.error_outline,
                        iconColor: Colors.white,
                      );
                    }
                  },
                ),

                // Email
                _buildContactOption(
                  icon: Icons.email_outlined,
                  label: 'Email',
                  iconColor: Colors.white,
                  iconBgColor: const Color(0xFF3D4A5C),
                  cardBgColor: const Color(0xFFEEEEEE),
                  onTap: () async{
                    final Uri url = Uri.parse('mailto:support@loomaze.com?subject=Support Request&body=Hello Support Team,',
                    );
                    if (await canLaunchUrl(url)){
                      await launchUrl(url,mode: LaunchMode.externalApplication);
                    }
                    else{
                      TopMessage.show(context, 'No email app found',
                      backgroundColor: Colors.red,
                      icon: Icons.error_outline,
                      iconColor: Colors.white,
                      );
                    }
                  },
                ),

                // Phone
                _buildContactOption(
                  icon: Icons.phone,
                  label: 'Phone',
                  iconColor: Colors.white,
                  iconBgColor: const Color(0xFF3D4A5C),
                  cardBgColor: const Color(0xFFEEEEEE),
                  onTap: () async{
                    final Uri url = Uri.parse('tel:+923192516217',
                    );
                    if (await canLaunchUrl(url)){
                      await launchUrl(url,mode: LaunchMode.externalApplication);
                    }
                    else{
                      TopMessage.show(context, 'Could not open dialer',
                        backgroundColor: Colors.red,
                        icon: Icons.error_outline,
                        iconColor: Colors.white,
                      );
                    }
                  },
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactOption({
    required IconData icon,
    required String label,
    required Color iconColor,
    required Color iconBgColor,
    required Color cardBgColor,
    required Function() onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 85,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: cardBgColor,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: iconBgColor,
              child: Icon(icon, color: iconColor, size: 26),
            ),
            const SizedBox(height: 10),
            Text(
              label,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}