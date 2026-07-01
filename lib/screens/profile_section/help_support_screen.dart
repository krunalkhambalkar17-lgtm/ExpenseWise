import 'package:flutter/material.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.black,
            size: 18,
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Help & Support",
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      body: Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.08),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [

            _menuTile(
              icon: Icons.help_outline,
              title: "FAQ",
              subtitle: "Find answers to common questions",
            ),

            _divider(),

            _menuTile(
              icon: Icons.support_agent,
              title: "Contact Support",
              subtitle: "Get help from our support team",
            ),

            _divider(),

            _menuTile(
              icon: Icons.shield_outlined,
              title: "Privacy Policy",
              subtitle: "Read our privacy policy",
            ),

            _divider(),

            _menuTile(
              icon: Icons.description_outlined,
              title: "Terms & Conditions",
              subtitle: "Read our terms and conditions",
            ),

            _divider(),

            _menuTile(
              icon: Icons.star_border,
              title: "Rate App",
              subtitle: "Rate us on Play Store",
            ),

            _divider(),

            _menuTile(
              icon: Icons.info_outline,
              title: "App Version",
              value: "1.0.0",
              showArrow: false,
            ),
          ],
        ),
      ),
    );
  }

  Widget _divider() {
    return Divider(
      height: 1,
      color: Colors.grey.shade200,
    );
  }

  Widget _menuTile({
    required IconData icon,
    required String title,
    String? subtitle,
    String? value,
    bool showArrow = true,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 6,
      ),

      leading: Icon(
        icon,
        color: const Color(0xFF334155),
      ),

      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 15,
        ),
      ),

      subtitle: subtitle != null
          ? Text(
        subtitle,
        style: TextStyle(
          color: Colors.grey.shade600,
          fontSize: 13,
        ),
      )
          : null,

      trailing: value != null
          ? Text(
        value,
        style: TextStyle(
          color: Colors.grey.shade600,
          fontSize: 14,
        ),
      )
          : showArrow
          ? const Icon(
        Icons.arrow_forward_ios,
        size: 15,
        color: Colors.grey,
      )
          : null,

      onTap: () {},
    );
  }
}