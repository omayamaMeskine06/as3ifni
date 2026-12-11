
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:as3ifni/features/contacts/data/models/contact.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

class ContactFormDialog extends StatefulWidget {
  final Contact? contact;

  const ContactFormDialog({
    super.key,
    this.contact,
  });

  @override
  State<ContactFormDialog> createState() => _ContactFormDialogState();
}

class _ContactFormDialogState extends State<ContactFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _phoneController;

  static const Color _pink = Color(0xFFEF3340);
  static const Color _navy = Color(0xFF172B4D);
  static const Color _muted = Color(0xFF8490A3);

  bool get _isPhoneComplete => _phoneController.text.length == 9;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(
      text: widget.contact?.name ?? '',
    );

    _phoneController = TextEditingController(
      text: widget.contact?.phone.replaceFirst('+213', '') ?? '',
    );

    _phoneController.addListener(_onPhoneChanged);
  }

  void _onPhoneChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _phoneController.removeListener(_onPhoneChanged);
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final contact = Contact(
      name: _nameController.text.trim(),
      phone: '+213${_phoneController.text}',
    );

    Navigator.pop(context, contact);
  }

  InputDecoration _fieldDecoration({
    required String hint,
    Widget? prefix,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: GoogleFonts.plusJakartaSans(
        fontSize: 12,
        color: const Color(0xFFA3AAB8),
      ),
      prefix: prefix,
      filled: true,
      fillColor: const Color(0xFFF8F9FC),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 14,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0xFFE8EAF0)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(
          color: Color(0xFF249E9A),
          width: 1.3,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _pink),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _pink),
      ),
      errorStyle: GoogleFonts.plusJakartaSans(fontSize: 10),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isEditing = widget.contact != null;

    return Dialog(
      backgroundColor: Colors.white,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE4F4F2),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Icon(
                    Icons.people_outline,
                    size: 29,
                    color: Color(0xFF249E9A),
                  ),
                ),

                const SizedBox(height: 16),

                // Title
                Text(
                  isEditing
                      ? l10n.contacts_edit_title
                      : l10n.contacts_add_title,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: _navy,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  isEditing
                      ? l10n.contacts_update_description
                      : l10n.contacts_add_description,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    color: _muted,
                  ),
                ),

                const SizedBox(height: 24),

                // Name label
                _fieldLabel(l10n.contacts_full_name),
                const SizedBox(height: 7),

                TextFormField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    color: _navy,
                  ),
                  decoration: _fieldDecoration(
                    hint: l10n.contacts_enter_full_name,
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return l10n.contacts_name_required;
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 17),

                // Phone label
                _fieldLabel(l10n.contacts_phone_number),
                const SizedBox(height: 7),

                TextFormField(
                  controller: _phoneController,
                  keyboardType: TextInputType.number,
                  maxLength: 9,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(9),
                  ],
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 12,
                    color: _navy,
                  ),
                  decoration: _fieldDecoration(
                    hint: l10n.contacts_enter_phone,
                    prefix: Padding(
                      padding: const EdgeInsets.only(right: 9),
                      child: Text(
                        '+213',
                        style: GoogleFonts.plusJakartaSans(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: _navy,
                        ),
                      ),
                    ),
                  ).copyWith(counterText: ''),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return l10n.contacts_phone_required;
                    }

                    if (!RegExp(r'^[567][0-9]{8}$').hasMatch(value)) {
                      return l10n.contacts_phone_invalid;
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 23),

                // Save button
                SizedBox(
                  width: double.infinity,
                  height: 44,
                  child: ElevatedButton(
                    onPressed: _isPhoneComplete ? _submit : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          _isPhoneComplete ? _pink : const Color(0xFFD8DCE4),
                      disabledBackgroundColor: const Color(0xFFD8DCE4),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child: Text(
                      isEditing
                          ? l10n.contacts_save_changes
                          : l10n.contacts_save_contact,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 9),

                // Cancel button
                SizedBox(
                  width: double.infinity,
                  height: 42,
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: _muted,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: const BorderSide(
                          color: Color(0xFFE8EAF0),
                        ),
                      ),
                    ),
                    child: Text(
                      l10n.contacts_cancel,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _fieldLabel(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        text,
        style: GoogleFonts.plusJakartaSans(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: _navy,
        ),
      ),
    );
  }
}
