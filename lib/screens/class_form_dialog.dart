import 'package:material_ui/material_ui.dart';

import '../models/class_item.dart';
import '../services/schedule_storage.dart';
import 'schedule_screen.dart';

/// Dialog form for adding or editing a class in the schedule.
class ClassFormDialog extends StatefulWidget {
  /// Optional class to edit; null means adding a new class.
  final ClassItem? existing;

  /// Creates the class form dialog.
  const ClassFormDialog({super.key, this.existing});

  @override
  State<ClassFormDialog> createState() => _ClassFormDialogState();
}

/// Holds form state and validation for the class dialog.
class _ClassFormDialogState extends State<ClassFormDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _courseCtrl;
  late final TextEditingController _roomCtrl;
  int? _day;
  String? _time;
  String? _timeError;

  @override
  void initState() {
    super.initState();
    final item = widget.existing;
    _courseCtrl = TextEditingController(text: item?.courseName ?? '');
    _roomCtrl = TextEditingController(text: item?.room ?? '');
    _day = item?.day;
    _time = item?.time;
  }

  @override
  void dispose() {
    _courseCtrl.dispose();
    _roomCtrl.dispose();
    super.dispose();
  }

  /// Opens the time picker and formats the result as "HH:mm".
  Future<void> _pickTime() async {
    final parts = (_time ?? '09:00').split(':');
    final initial = TimeOfDay(
      hour: int.tryParse(parts[0]) ?? 9,
      minute: int.tryParse(parts[1]) ?? 0,
    );
    final picked = await showTimePicker(context: context, initialTime: initial);
    if (picked == null || !mounted) return;
    final hh = picked.hour.toString().padLeft(2, '0');
    final mm = picked.minute.toString().padLeft(2, '0');
    setState(() {
      _time = '$hh:$mm';
      _timeError = null;
    });
  }

  /// Validates all fields and returns the new or updated ClassItem.
  void _save() {
    final validForm = _formKey.currentState?.validate() ?? false;
    if (_time == null) setState(() => _timeError = 'Please pick a time');
    if (!validForm || _day == null || _time == null) return;
    final item = ClassItem(
      id: widget.existing?.id ?? createClassId(),
      courseName: _courseCtrl.text.trim(),
      day: _day!,
      time: _time!,
      room: _roomCtrl.text.trim(),
    );
    Navigator.of(context).pop(item);
  }

  /// Builds the Monday to Sunday dropdown items.
  List<DropdownMenuItem<int>> _dayItems() {
    return List.generate(
      7,
      (i) => DropdownMenuItem(value: i + 1, child: Text(dayName(i + 1))),
    );
  }

  /// Builds a required text field with trim validation.
  Widget _textField(TextEditingController ctrl, String label, String hint) {
    return TextFormField(
      controller: ctrl,
      decoration: InputDecoration(labelText: label),
      validator: (v) => (v == null || v.trim().isEmpty) ? 'Enter $hint' : null,
    );
  }

  /// Builds the tappable time picker row and any time error text.
  Widget _timeRow(BuildContext context) {
    final color = Theme.of(context).colorScheme.error;
    final style = Theme.of(context).textTheme.bodySmall?.copyWith(color: color);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(_time == null ? 'Pick time' : 'Time: $_time'),
          trailing: const Icon(Icons.access_time),
          onTap: _pickTime,
        ),
        if (_timeError != null) Text(_timeError!, style: style),
      ],
    );
  }

  /// Builds the scrollable form fields inside the dialog.
  Widget _buildForm(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _textField(_courseCtrl, 'Course name', 'course name'),
          DropdownButtonFormField<int>(
            initialValue: _day,
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'Day'),
            items: _dayItems(),
            onChanged: (val) => setState(() => _day = val),
            validator: (v) => v == null ? 'Select a day' : null,
          ),
          _timeRow(context),
          _textField(_roomCtrl, 'Room', 'room'),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.existing != null ? 'Edit Class' : 'Add Class'),
      content: SingleChildScrollView(child: _buildForm(context)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Cancel'),
        ),
        TextButton(onPressed: _save, child: const Text('Save')),
      ],
    );
  }
}
