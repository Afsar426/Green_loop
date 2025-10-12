import 'package:flutter/material.dart';

class AddCommunityPostScreen extends StatefulWidget {
  static const routeName = '/add-community-post';
  const AddCommunityPostScreen({super.key});

  @override
  State<AddCommunityPostScreen> createState() => _AddCommunityPostScreenState();
}

class _AddCommunityPostScreenState extends State<AddCommunityPostScreen> {
  final _formKey = GlobalKey<FormState>();
  String _content = '';
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Share with Community'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('What would you like to share?', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 18),
              TextFormField(
                maxLines: 4,
                decoration: InputDecoration(
                  hintText: 'Share compost tips, veggie swaps, or eco stories... 🌱',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onChanged: (v) => _content = v,
                validator: (v) => v != null && v.trim().isNotEmpty ? null : 'Please enter something to share',
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _loading ? null : () {
                    if (_formKey.currentState?.validate() ?? false) {
                      setState(() { _loading = true; });
                      // TODO: Save post to Firestore
                      Future.delayed(const Duration(seconds: 1), () {
                        setState(() { _loading = false; });
                        Navigator.pop(context);
                      });
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  child: _loading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Share', style: TextStyle(fontSize: 18)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
