import 'package:material_ui/material_ui.dart';

class SalesManagement extends StatefulWidget {
  const SalesManagement({super.key});

  @override
  State<SalesManagement> createState() => _SalesManagementState();
}

class _SalesManagementState extends State<SalesManagement> {
  static const _fields = {
    'sales_products': '商品名',
    'task': 'タスク',
    'list': 'リスト',
    'evaluation': '進捗状況',
  };

  Future<void> _submit() async {
    setState(() => _sending = true);
    debugPrint('$data');
    setState(() => _sending = false);
  }

  final List<Map<String, TextEditingController>> _rows = [];
  bool _sending = false;
  Map<String, TextEditingController> _newRow() => {
    for (final key in _fields.keys) key: TextEditingController(),
  };

  @override
  void initState() {
    super.initState();
  }

  void _addRow() {
    setState(() => _rows.add(_newRow()));
  }

  void _removeRow(int index) {
    final row = _rows[index];
    setState(() => _rows.removeAt(index));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      for (final c in row.values) {
        c.dispose();
      }
    });
  }

  List<Map<String, String>> get data => [
    for (final row in _rows)
      {for (final e in row.entries) e.key: e.value.text.trim()},
  ];

  @override
  void dispose() {
    for (final row in _rows) {
      for (final c in row.values) {
        c.dispose();
      }
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('営業')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children:[
           Text('アカウント名'),
           SizedBox(height: 12),
           for (var i = 0; i < _rows.length; i++){
            Padding(
              key: ObjectKey(_rows[i]),
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final entry in _fields.entries)
                  Expanded(child: Padding(padding: EdgeInsets.only(right: 16),
                  child: TextFormField(autocorrect: controller: _rows[i][entry.key],
                  decoration: ,),
                  ))

              ],))
           }
        ]
      )
    );
  }
}
