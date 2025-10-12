import 'package:flutter/material.dart';
import '../../services/gemini_service.dart';

class AIAgentHelpScreen extends StatefulWidget {
  static const routeName = '/ai-agent-help';
  const AIAgentHelpScreen({super.key});

  @override
  State<AIAgentHelpScreen> createState() => _AIAgentHelpScreenState();
}

class _AIAgentHelpScreenState extends State<AIAgentHelpScreen> {
  final TextEditingController _controller = TextEditingController();
  final GeminiService _gemini = GeminiService('YOUR_GEMINI_API_KEY'); // Replace with your Gemini API key
  final List<_AIMessage> _messages = [
    _AIMessage(text: 'Hi! I am your GreenLoop AI Agent 🌱. How can I help you today? Ask me anything about composting, harvesting, or eco-living!', isBot: true),
  ];
  bool _loading = false;

  void _sendMessage() async {
    final userText = _controller.text.trim();
    if (userText.isEmpty) return;
    setState(() {
      _messages.add(_AIMessage(text: userText, isBot: false));
      _loading = true;
      _controller.clear();
    });
    final aiResponse = await _gemini.getGeminiResponse(userText);
    setState(() {
      _messages.add(_AIMessage(text: aiResponse, isBot: true));
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GreenLoop AI Agent'),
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
                      hintText: 'Type your question...'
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

class _AIMessage {
  final String text;
  final bool isBot;
  _AIMessage({required this.text, required this.isBot});
}
