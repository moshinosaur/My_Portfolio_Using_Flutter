import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ContactForm extends StatefulWidget {
  const ContactForm({super.key});

  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  // Your receiving Gmail
  static const String _endpoint =
      'https://formsubmit.co/ajax/khemrakcc@gmail.com';

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _messageController = TextEditingController();

  bool _sending = false;

  @override
  void dispose() {
    _emailController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  // SEND MESSAGE
  Future<void> _send() async {
    if (_sending) return;

    if (!_formKey.currentState!.validate()) return;

    setState(() => _sending = true);

    try {
      final response = await http
          .post(
        Uri.parse(_endpoint),
        // Form URL encoded request
        headers: {
          'Accept': 'application/json',
        },
        // FormSubmit data
        body: {
          '_subject': 'New message from my portfolio',
          '_replyto': _emailController.text.trim(),
          'email': _emailController.text.trim(),
          'message': _messageController.text.trim(),
        },
      )
          .timeout(const Duration(seconds: 40));

      debugPrint('========== FORM SUBMIT ==========');
      debugPrint('Status: ${response.statusCode}');
      debugPrint('Response: ${response.body}');

      // Decode server response
      final dynamic data = jsonDecode(response.body);

      if (response.statusCode >= 200 &&
          response.statusCode < 300 &&
          data is Map &&
          data['success'].toString() == 'true') {
        // Clear fields
        _emailController.clear();
        _messageController.clear();

        _showSnack('Message sent successfully!', Colors.green);
      } else {
        _showSnack(
          data is Map
              ? data['message']?.toString() ?? 'Failed to send message.'
              : 'Invalid server response.',
          Colors.red,
        );
      }
    } on TimeoutException {
      debugPrint('ERROR: Request timeout');
      _showSnack('Server timeout. Please try again.', Colors.red);
    } on http.ClientException catch (e) {
      debugPrint('NETWORK / CORS ERROR: $e');
      _showSnack('Network or browser security error.', Colors.red);
    } on FormatException catch (e) {
      debugPrint('JSON ERROR: $e');
      _showSnack('Invalid response from server.', Colors.red);
    } catch (e) {
      debugPrint('UNKNOWN ERROR: $e');
      _showSnack('Something went wrong. Please try again.', Colors.red);
    } finally {
      if (mounted) {
        setState(() => _sending = false);
      }
    }
  }

  // SNACKBAR
  void _showSnack(String message, Color color) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 4),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // EMAIL LABEL
              buildLabel('Your Email'),

              // EMAIL FIELD
              TextFormField(
                controller: _emailController,
                enabled: !_sending,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                decoration: buildDecoration(hint: 'Enter your email address'),
                validator: (value) {
                  final email = value?.trim() ?? '';

                  if (email.isEmpty) {
                    return 'Please enter your email';
                  }

                  final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

                  if (!emailRegex.hasMatch(email)) {
                    return 'Please enter a valid email';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 20),

              // MESSAGE LABEL
              buildLabel('Message'),

              // MESSAGE FIELD
              TextFormField(
                controller: _messageController,
                enabled: !_sending,
                minLines: 6,
                maxLines: 6,
                decoration: buildDecoration(hint: 'Write your message here...'),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please write a message';
                  }

                  if (value.trim().length < 5) {
                    return 'Message must be at least 5 characters';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 24),

              // SEND BUTTON
              buildButton(),
            ],
          ),
        ),
      ),
    );
  }

  // LABEL
  Widget buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Color(0xFF131A2E),
        ),
      ),
    );
  }

  // INPUT DECORATION
  InputDecoration buildDecoration({required String hint}) {
    OutlineInputBorder border(Color color) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide(color: color, width: 1.5),
      );
    }

    return InputDecoration(
      hintText: hint,
      contentPadding: const EdgeInsets.all(16),
      filled: true,
      fillColor: Colors.white,
      enabledBorder: border(const Color(0xFFE2E5EA)),
      focusedBorder: border(const Color(0xFF2563EB)),
      errorBorder: border(Colors.red),
      focusedErrorBorder: border(Colors.red),
    );
  }

  // SEND BUTTON
  Widget buildButton() {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: FilledButton(
        onPressed: _sending ? null : _send,
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF2563EB),
          disabledBackgroundColor: const Color(0xFF93B4F5),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: _sending
            ? const SizedBox(
          width: 22,
          height: 22,
          child: CircularProgressIndicator(
            strokeWidth: 2.5,
            color: Colors.white,
          ),
        )
            : const Text(
          'Send Message',
          style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}