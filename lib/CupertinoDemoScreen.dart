// screens/cupertino_demo_screen.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CupertinoDemoScreen extends StatefulWidget {
  const CupertinoDemoScreen({Key? key}) : super(key: key);

  @override
  State<CupertinoDemoScreen> createState() => _CupertinoDemoScreenState();
}

class _CupertinoDemoScreenState extends State<CupertinoDemoScreen> {
  final TextEditingController _nameController = TextEditingController();
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  String _selectedDifficulty = 'Intermedio';
  DateTime _selectedDate = DateTime.now();
  double _volume = 0.7;

  void _showCupertinoAlert(String message) {
    showCupertinoDialog(
      context: context,
      builder: (context) => CupertinoAlertDialog(
        title: const Text('Información'),
        content: Text(message),
        actions: [
          CupertinoDialogAction(
            child: const Text('OK'),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  void _showActionSheet() {
    showCupertinoModalPopup(
      context: context,
      builder: (context) => CupertinoActionSheet(
        title: const Text('Seleccionar Nivel'),
        message: const Text('Elige tu nivel de experiencia'),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () {
              setState(() => _selectedDifficulty = 'Principiante');
              Navigator.pop(context);
            },
            child: const Text('Principiante'),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              setState(() => _selectedDifficulty = 'Intermedio');
              Navigator.pop(context);
            },
            child: const Text('Intermedio'),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              setState(() => _selectedDifficulty = 'Avanzado');
              Navigator.pop(context);
            },
            child: const Text('Avanzado'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          isDestructiveAction: true,
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancelar'),
        ),
      ),
    );
  }

  void _showDatePicker() {
    showCupertinoModalPopup(
      context: context,
      builder: (context) => Container(
        height: 300,
        decoration: BoxDecoration(
          color: CupertinoTheme.of(context).scaffoldBackgroundColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            Container(
              height: 50,
              color: CupertinoColors.systemGrey5,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CupertinoButton(
                    child: const Text('Cancelar'),
                    onPressed: () => Navigator.pop(context),
                  ),
                  CupertinoButton(
                    child: const Text('Confirmar'),
                    onPressed: () {
                      Navigator.pop(context);
                      _showCupertinoAlert(
                        'Fecha seleccionada: ${_selectedDate.day}/${_selectedDate.month}/${_selectedDate.year}',
                      );
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              child: CupertinoDatePicker(
                mode: CupertinoDatePickerMode.date,
                initialDateTime: _selectedDate,
                onDateTimeChanged: (date) {
                  setState(() => _selectedDate = date);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoTheme(
      data: CupertinoTheme.of(context).copyWith(
        brightness: _darkModeEnabled ? Brightness.dark : Brightness.light,
      ),
      child: CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(
          middle: const Text('Widgets Cupertino Demo'),
          leading: CupertinoButton(
            padding: EdgeInsets.zero,
            child: const Icon(CupertinoIcons.back),
            onPressed: () => Navigator.pop(context),
          ),
        ),
        child: SafeArea(child: _buildContent()),
      ),
    );
  }

  Widget _buildContent() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildSection(
          title: '1. CupertinoTextField',
          child: CupertinoTextField(
            controller: _nameController,
            placeholder: 'Ingresa tu nombre',
            prefix: const Padding(
              padding: EdgeInsets.only(left: 8),
              child: Icon(CupertinoIcons.person, size: 20),
            ),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: CupertinoColors.systemGrey6,
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),

        const SizedBox(height: 20),

        _buildSection(
          title: '2. CupertinoSwitch',
          child: Column(
            children: [
              _buildSwitchRow(
                icon: CupertinoIcons.bell,
                title: 'Notificaciones',
                value: _notificationsEnabled,
                onChanged: (value) => setState(() => _notificationsEnabled = value),
              ),
              const Divider(),
              _buildSwitchRow(
                icon: CupertinoIcons.moon,
                title: 'Modo Oscuro',
                value: _darkModeEnabled,
                onChanged: (value) => setState(() => _darkModeEnabled = value),
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        _buildSection(
          title: '3. CupertinoButton + ActionSheet',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Nivel actual: $_selectedDifficulty', style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 10),
              CupertinoButton.filled(
                child: const Text('Cambiar Nivel'),
                onPressed: _showActionSheet,
              ),
            ],
          ),
        ),

        const SizedBox(height: 20),

        _buildSection(
          title: '4. CupertinoDatePicker',
          child: CupertinoButton(
            color: CupertinoColors.activeBlue,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(CupertinoIcons.calendar, size: 20),
                SizedBox(width: 8),
                Text('Seleccionar Fecha'),
              ],
            ),
            onPressed: _showDatePicker,
          ),
        ),

        const SizedBox(height: 20),

        _buildSection(
          title: '5. CupertinoSlider',
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(CupertinoIcons.volume_mute, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: CupertinoSlider(
                      value: _volume,
                      onChanged: (value) => setState(() => _volume = value),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Icon(CupertinoIcons.volume_up, size: 20),
                ],
              ),
              const SizedBox(height: 10),
              Text('Volumen: ${( _volume * 100 ).round()}%', style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: CupertinoColors.activeBlue)),
        const SizedBox(height: 12),
        child,
      ]),
    );
  }

  Widget _buildSwitchRow({
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Row(
      children: [
        Icon(icon, color: CupertinoColors.activeBlue),
        const SizedBox(width: 12),
        Expanded(child: Text(title, style: const TextStyle(fontSize: 16))),
        CupertinoSwitch(value: value, onChanged: onChanged),
      ],
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }
}
