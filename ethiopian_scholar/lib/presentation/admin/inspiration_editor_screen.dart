import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/app_colors.dart';
import '../../domain/models.dart';
import '../../services/inspiration_provider.dart';

class InspirationEditorScreen extends StatefulWidget {
  const InspirationEditorScreen({super.key});

  @override
  State<InspirationEditorScreen> createState() => _InspirationEditorScreenState();
}

class _InspirationEditorScreenState extends State<InspirationEditorScreen> {
  final _formKey = GlobalKey<FormState>();
  late InspirationSlide? _existingSlide;
  bool _isNew = true;

  InspirationType _type = InspirationType.quote;
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _textController = TextEditingController();
  final TextEditingController _authorController = TextEditingController();
  final TextEditingController _imageUrlController = TextEditingController();
  final TextEditingController _ctaController = TextEditingController();
  final TextEditingController _priorityController = TextEditingController(text: '10');

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is InspirationSlide) {
      _existingSlide = args;
      _isNew = false;
      _type = _existingSlide!.type;
      _titleController.text = _existingSlide!.title;
      _textController.text = _existingSlide!.text;
      _authorController.text = _existingSlide!.author ?? '';
      _imageUrlController.text = _existingSlide!.imageUrl ?? '';
      _ctaController.text = _existingSlide!.ctaLabel ?? '';
      _priorityController.text = _existingSlide!.priority.toString();
    }
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final slide = InspirationSlide(
      id: _isNew ? 'slide-${DateTime.now().millisecondsSinceEpoch}' : _existingSlide!.id,
      type: _type,
      title: _titleController.text,
      text: _textController.text,
      author: _authorController.text.isEmpty ? null : _authorController.text,
      imageUrl: _imageUrlController.text.isEmpty ? null : _imageUrlController.text,
      ctaLabel: _ctaController.text.isEmpty ? null : _ctaController.text,
      priority: int.tryParse(_priorityController.text) ?? 10,
    );

    final provider = Provider.of<InspirationProvider>(context, listen: false);
    if (_isNew) {
      provider.addSlide(slide);
    } else {
      provider.updateSlide(slide);
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0,
        title: Text(_isNew ? 'Create Slide' : 'Edit Slide', style: const TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          TextButton(
            onPressed: _save,
            child: const Text('Save', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTypeSelector(),
              const SizedBox(height: 32),
              _buildCommonFields(),
              const SizedBox(height: 32),
              _buildConditionalFields(),
              const SizedBox(height: 40),
              _buildPreview(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTypeSelector() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Slide Type', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.grey)),
        const SizedBox(height: 12),
        Row(
          children: InspirationType.values.map((t) {
            final isSelected = _type == t;
            return Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: ChoiceChip(
                label: Text(t.name.toUpperCase()),
                selected: isSelected,
                onSelected: (val) {
                  if (val) setState(() => _type = t);
                },
                selectedColor: AppColors.primary.withOpacity(0.2),
                labelStyle: TextStyle(
                  color: isSelected ? AppColors.primary : Colors.grey,
                  fontWeight: FontWeight.bold,
                  fontSize: 10,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildCommonFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Common Configuration', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 16),
        TextFormField(
          controller: _titleController,
          decoration: InputDecoration(
            labelText: 'Display Title',
            hintText: 'e.g., DAILY MOTIVATION',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            prefixIcon: const Icon(Icons.title_rounded),
          ),
          validator: (v) => v!.isEmpty ? 'Required' : null,
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: _priorityController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Priority',
                  hintText: 'Lower = First',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.sort_rounded),
                ),
              ),
            ),
            const SizedBox(width: 16),
            const Expanded(child: SizedBox()), // Placeholder for "Active" toggle if added here
          ],
        ),
      ],
    );
  }

  Widget _buildConditionalFields() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Content Details', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 16),
        TextFormField(
          controller: _textController,
          maxLines: 3,
          decoration: InputDecoration(
            labelText: 'Main Text / Quote',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            alignLabelWithHint: true,
          ),
          validator: (v) => v!.isEmpty ? 'Required' : null,
        ),
        const SizedBox(height: 16),
        if (_type == InspirationType.quote)
          TextFormField(
            controller: _authorController,
            decoration: InputDecoration(
              labelText: 'Author Name',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              prefixIcon: const Icon(Icons.person_rounded),
            ),
          ),
        if (_type == InspirationType.challenge || _type == InspirationType.tip)
          TextFormField(
            controller: _ctaController,
            decoration: InputDecoration(
              labelText: 'Button Label',
              hintText: 'e.g., Start Now',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              prefixIcon: const Icon(Icons.touch_app_rounded),
            ),
          ),
        const SizedBox(height: 16),
        TextFormField(
          controller: _imageUrlController,
          decoration: InputDecoration(
            labelText: 'Background Image URL',
            hintText: 'https://...',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            prefixIcon: const Icon(Icons.image_rounded),
          ),
        ),
      ],
    );
  }

  Widget _buildPreview() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Live Preview', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.grey)),
        const SizedBox(height: 12),
        Container(
          height: 160,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.05),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.primary.withOpacity(0.2), style: BorderStyle.solid),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.remove_red_eye_rounded, color: AppColors.primary),
                const SizedBox(height: 8),
                Text('Real-time preview logic', style: TextStyle(color: AppColors.primary.withOpacity(0.6), fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
