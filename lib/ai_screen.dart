
import 'package:flutter/material.dart';

import 'ai_service.dart';
import 'firebase_ai_service.dart';

class AiScreen extends StatefulWidget {
  final AiService? service;

  const AiScreen({
    super.key,
    this.service,
  });

  @override
  State<AiScreen> createState() => _AiScreenState();
}

class _AiScreenState extends State<AiScreen> {
  late final AiService _aiService =
      widget.service ?? FirebaseAiService();

  final TextEditingController _promptController =
      TextEditingController();

  String? _answer;
  String? _error;
  bool _isLoading = false;

  Future<void> _askGemini() async {
    final prompt = _promptController.text.trim();

    if (prompt.isEmpty || _isLoading) return;

    setState(() {
      _isLoading = true;
      _answer = null;
      _error = null;
    });

    try {
      final response = await _aiService.ask(prompt);

      if (!mounted) return;

      setState(() {
        _answer = response;
      });
    } on AiException catch (e) {
      if (!mounted) return;

      setState(() {
        _error = e.message;
      });
    } catch (e) {
      debugPrint('Gemini unexpected error: $e');

      if (!mounted) return;

      setState(() {
        _error = 'Unexpected error: $e';
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    _promptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Travel Assistant'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(
              Icons.travel_explore,
              size: 60,
              color: Color(0xFF16A6A1),
            ),
            const SizedBox(height: 16),
            const Text(
              'How can I help with your trip?',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Ask Gemini for travel tips, hotel advice, '
              'or recommendations for your destination.',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _promptController,
              minLines: 3,
              maxLines: 5,
              decoration: const InputDecoration(
                hintText: 'e.g. What should I do in Kuala Lumpur?',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _isLoading ? null : _askGemini,
              icon: const Icon(Icons.send),
              label: const Text('Ask Gemini'),
            ),
            const SizedBox(height: 24),
            if (_isLoading)
              const Center(
                child: Column(
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 12),
                    Text('Gemini is thinking...'),
                  ],
                ),
              ),
            if (_error != null)
              Card(
                color: Colors.red.shade50,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: SelectableText(
                    _error!,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              ),
            if (_answer != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Gemini Response',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(_answer!),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
