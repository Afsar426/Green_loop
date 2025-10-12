import 'package:flutter/material.dart';
import '../../services/gemini_service.dart';

class CompostGuideScreen extends StatefulWidget {
  static const routeName = '/compost-guide';
  const CompostGuideScreen({super.key});

  @override
  State<CompostGuideScreen> createState() => _CompostGuideScreenState();
}

class _CompostGuideScreenState extends State<CompostGuideScreen> {
  final TextEditingController _controller = TextEditingController();
  final GeminiService _gemini = GeminiService('YOUR_GEMINI_API_KEY'); // Replace with your Gemini API key
  final List<_ChatMessage> _messages = [
    _ChatMessage(text: 'Hi! I am your Compost AI Assistant 🌿. Ask me anything about composting, soil mix, or moisture!', isBot: true),
  ];
  bool _loading = false;

  void _sendMessage() async {
    final userText = _controller.text.trim();
    if (userText.isEmpty) return;
    setState(() {
      _messages.add(_ChatMessage(text: userText, isBot: false));
      _loading = true;
      _controller.clear();
    });
    final aiResponse = await _gemini.getGeminiResponse(userText);
    setState(() {
      _messages.add(_ChatMessage(text: aiResponse, isBot: true));
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Compost Guide (AI)'),
        backgroundColor: Colors.green,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return Align(
                  alignment: msg.isBot ? Alignment.centerLeft : Alignment.centerRight,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: msg.isBot ? Colors.green.shade100 : Colors.green.shade300,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(msg.text, style: TextStyle(color: msg.isBot ? Colors.green.shade900 : Colors.white)),
                  ),
                );
              },
            ),
          ),
          if (_loading)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: CircularProgressIndicator(color: Colors.green),
            ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Type your compost question...'
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send, color: Colors.green),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatMessage {
  final String text;
  final bool isBot;
  _ChatMessage({required this.text, required this.isBot});
}
