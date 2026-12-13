import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../../routes/app_routes.dart';

class EditorScreen extends StatefulWidget {
  const EditorScreen({super.key});

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  final _controller = TextEditingController(text: 'Your Meme Text');
  double _fontSize = 28;
  Color _textColor = Colors.white;
  Color? _bgColor;
  File? _selectedImageFile;
  String _fontFamily = 'Sans-serif';

  final ImagePicker _picker = ImagePicker();

  final List<String> _fontOptions = [
    'Sans-serif',
    'Serif',
    'Monospace',
    'Cursive',
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _pickImageFromGallery() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() {
          _selectedImageFile = File(image.path);
        });
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to pick image: $e')),
      );
    }
  }

  TextStyle _getPreviewTextStyle() {
    switch (_fontFamily) {
      case 'Serif':
        return TextStyle(
          fontSize: _fontSize,
          color: _textColor,
          fontFamily: 'serif',
          fontWeight: FontWeight.bold,
        );
      case 'Monospace':
        return TextStyle(
          fontSize: _fontSize,
          color: _textColor,
          fontFamily: 'monospace',
          fontWeight: FontWeight.bold,
        );
      case 'Cursive':
        return TextStyle(
          fontSize: _fontSize,
          color: _textColor,
          fontStyle: FontStyle.italic,
          fontWeight: FontWeight.bold,
        );
      case 'Sans-serif':
      default:
        return TextStyle(
          fontSize: _fontSize,
          color: _textColor,
          fontFamily: 'sans-serif',
          fontWeight: FontWeight.bold,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments as Map?;
    final initialBg = (args?['color'] as Color?) ?? Colors.deepPurple;
    final name = (args?['name'] as String?) ?? 'Edit Design';
    final effectiveBg = _bgColor ?? initialBg;

    return Scaffold(
      appBar: AppBar(
        title: Text(name),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: () => Navigator.pushNamed(
              context,
              AppRoutes.preview,
              arguments: {
                'text': _controller.text,
                'size': _fontSize,
                'color': _textColor,
                'bg': effectiveBg,
                'imageFile': _selectedImageFile,
                'fontFamily': _fontFamily,
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Meme Canvas Preview Box (Contained Text - Fixes Font Size Overflow)
            Container(
              height: 280,
              width: double.infinity,
              decoration: BoxDecoration(
                color: _selectedImageFile == null ? effectiveBg : null,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade400, width: 2),
                image: _selectedImageFile != null
                    ? DecorationImage(
                        image: FileImage(_selectedImageFile!),
                        fit: BoxFit.cover,
                      )
                    : null,
              ),
              alignment: Alignment.center,
              padding: const EdgeInsets.all(16),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    _controller.text,
                    textAlign: TextAlign.center,
                    style: _getPreviewTextStyle(),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Controls Tabs / Options (Full Text - Fixes Cut Off Background Tab)
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    ElevatedButton.icon(
                      icon: const Icon(Icons.image, size: 18),
                      label: const Text('Pick Image from Gallery'),
                      onPressed: _pickImageFromGallery,
                    ),
                    if (_selectedImageFile != null) ...[
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        icon: const Icon(Icons.close, size: 18),
                        label: const Text('Remove Image'),
                        onPressed: () => setState(() => _selectedImageFile = null),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),

            // Text Field Input
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Meme Text',
                prefixIcon: Icon(Icons.title),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 16),

            // Font Selector (Fixes Font Change Issue)
            Row(
              children: [
                const Icon(Icons.font_download, color: Colors.deepPurple),
                const SizedBox(width: 8),
                const Text(
                  'Text Font:',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: _fontFamily,
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      border: OutlineInputBorder(),
                    ),
                    items: _fontOptions
                        .map((f) => DropdownMenuItem(value: f, child: Text(f)))
                        .toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() => _fontFamily = val);
                      }
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Font Size Slider
            Row(
              children: [
                const Icon(Icons.format_size, color: Colors.deepPurple),
                const SizedBox(width: 8),
                Text(
                  'Font Size: ${_fontSize.round()}px',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Slider(
              min: 14,
              max: 80,
              value: _fontSize,
              label: _fontSize.round().toString(),
              onChanged: (v) => setState(() => _fontSize = v),
            ),
            const SizedBox(height: 12),

            // Background Color Picker Title (Full Text "Background Colors")
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Background Colors:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Colors.deepPurple,
                  Colors.blue,
                  Colors.teal,
                  Colors.orange,
                  Colors.red,
                  Colors.black,
                  Colors.blueGrey,
                  Colors.pink,
                ]
                    .map((c) => GestureDetector(
                          onTap: () => setState(() {
                            _bgColor = c;
                            _selectedImageFile = null;
                          }),
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: c,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: effectiveBg == c && _selectedImageFile == null
                                    ? Colors.black
                                    : Colors.grey,
                                width: 2,
                              ),
                            ),
                          ),
                        ))
                    .toList(),
              ),
            ),
            const SizedBox(height: 16),

            // Text Color Picker
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Text Color:',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ),
            const SizedBox(height: 8),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  Colors.white,
                  Colors.black,
                  Colors.yellow,
                  Colors.cyan,
                  Colors.lime,
                  Colors.amber,
                  Colors.greenAccent,
                ]
                    .map((c) => GestureDetector(
                          onTap: () => setState(() => _textColor = c),
                          child: Container(
                            margin: const EdgeInsets.only(right: 8),
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: c,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: _textColor == c ? Colors.deepPurple : Colors.grey,
                                width: 2,
                              ),
                            ),
                          ),
                        ))
                    .toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
