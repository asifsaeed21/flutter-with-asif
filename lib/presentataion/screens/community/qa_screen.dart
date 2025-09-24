import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_with_asif/core/constants/contact_constants.dart';

class QAScreen extends StatefulWidget {
  const QAScreen({super.key});

  @override
  State<QAScreen> createState() => _QAScreenState();
}

class _QAScreenState extends State<QAScreen> {
  final TextEditingController _questionController = TextEditingController();
  bool _sending = false;

  @override
  void dispose() {
    _questionController.dispose();
    super.dispose();
  }

  Future<void> _sendToWhatsApp() async {
    final String text = _questionController.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please type your question first.')),
      );
      return;
    }
    setState(() => _sending = true);
    final String message = 'Community App Q&A:\n\n$text';
    final Uri uri = ContactConstants.buildWhatsAppUri(message);
    try {
      final bool launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
      if (!launched) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open WhatsApp.')),
        );
      }
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to launch WhatsApp.')),
      );
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ask a Question'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header section
            _buildHeader(textTheme, color)
                .animate()
                .fadeIn(duration: 600.ms, curve: Curves.easeOut)
                .moveY(begin: 30, end: 0, curve: Curves.easeOutCubic)
                .scale(begin: const Offset(0.95, 0.95), end: const Offset(1.0, 1.0), curve: Curves.easeOutBack),
            
            const SizedBox(height: 24),
            
            // Question input section
            _buildQuestionInput(textTheme, color)
                .animate(delay: 200.ms)
                .fadeIn(duration: 500.ms)
                .moveY(begin: 20, end: 0, curve: Curves.easeOutCubic)
                .slideX(begin: -0.1, end: 0, curve: Curves.easeOut),
            
            const SizedBox(height: 24),
            
            // Send button section
            _buildSendButton(textTheme, color)
                .animate(delay: 300.ms)
                .fadeIn(duration: 500.ms)
                .moveY(begin: 20, end: 0, curve: Curves.easeOutCubic)
                .slideX(begin: 0.1, end: 0, curve: Curves.easeOut),
            
            const SizedBox(height: 16),
            
            // Info text
            _buildInfoText(textTheme, color)
                .animate(delay: 400.ms)
                .fadeIn(duration: 400.ms)
                .moveY(begin: 15, end: 0, curve: Curves.easeOut),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(TextTheme textTheme, ColorScheme color) {
    return Hero(
      tag: 'qa_activity_0',
      child: Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.primary.withOpacity(0.1),
            color.primaryContainer.withOpacity(0.05),
          ],
        ),
        border: Border.all(color: color.primary.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  color.primary.withOpacity(0.2),
                  color.primary.withOpacity(0.3),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.help_outline_rounded,
              color: color.primary,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ask Your Question',
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: color.onSurface,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Get help from our community experts',
                  style: textTheme.bodyMedium?.copyWith(
                    color: color.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
    );
  }

  Widget _buildQuestionInput(TextTheme textTheme, ColorScheme color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'What would you like to know?',
          style: textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            color: color.onSurface,
          ),
        ),
        const SizedBox(height: 12),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: color.shadow.withOpacity(0.08),
                blurRadius: 15,
                offset: const Offset(0, 4),
                spreadRadius: 0,
              ),
            ],
          ),
          child: TextField(
            controller: _questionController,
            maxLines: 6,
            style: textTheme.bodyLarge,
            decoration: InputDecoration(
              hintText: 'Type your question here...',
              hintStyle: textTheme.bodyLarge?.copyWith(
                color: color.onSurfaceVariant.withOpacity(0.6),
              ),
              filled: true,
              fillColor: color.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: color.outline.withOpacity(0.2)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: color.outline.withOpacity(0.2)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: color.primary, width: 2),
              ),
              contentPadding: const EdgeInsets.all(20),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSendButton(TextTheme textTheme, ColorScheme color) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: color.primary.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 6),
            spreadRadius: 0,
          ),
        ],
      ),
      child: ElevatedButton.icon(
        onPressed: _sending ? null : _sendToWhatsApp,
        icon: _sending 
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(color.onPrimary),
                ),
              )
            : const Icon(Icons.send_rounded, size: 20),
        label: Text(
          _sending ? 'Sending...' : 'Send to WhatsApp',
          style: textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
            color: color.onPrimary,
          ),
        ),
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          backgroundColor: color.primary,
          foregroundColor: color.onPrimary,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoText(TextTheme textTheme, ColorScheme color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.surfaceVariant.withOpacity(0.3),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.outline.withOpacity(0.1)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: color.primary,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Your question will open in WhatsApp with pre-filled text for easy sharing.',
              style: textTheme.bodySmall?.copyWith(
                color: color.onSurfaceVariant,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


