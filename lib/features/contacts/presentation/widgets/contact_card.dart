
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:as3ifni/features/contacts/data/models/contact.dart';

class ContactCard extends StatelessWidget {
  final Contact contact;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ContactCard({
    super.key,
    required this.contact,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: const Color(0xFFE9EDF3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          // Contact icon
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFFE4F4F2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.person_outline,
              color: Color(0xFF249E9A),
              size: 21,
            ),
          ),

          const SizedBox(width: 9),

          // Contact information
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  contact.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF172B4D),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  contact.phone,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 9,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF718096),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // Edit button
          _ContactActionButton(
            icon: Icons.edit_outlined,
            color: const Color(0xFF26364D),
            onPressed: onEdit,
          ),

          const SizedBox(width: 8),

          // Delete button
          _ContactActionButton(
            icon: Icons.delete_outline,
            color: const Color(0xFFEF3340),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}

class _ContactActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onPressed;

  const _ContactActionButton({
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 29,
      height: 29,
      child: Material(
        color: const Color(0xFFF1F3F8),
        borderRadius: BorderRadius.circular(9),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(9),
          child: Icon(
            icon,
            size: 17,
            color: color,
          ),
        ),
      ),
    );
  }
}
