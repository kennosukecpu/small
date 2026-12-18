import 'package:material_ui/material_ui.dart';

class CustomerSupport extends StatefulWidget {
  const CustomerSupport({super.key});

  @override
  State<CustomerSupport> createState() => _CustomerSupportState();
}

class _CustomerSupportState extends State<CustomerSupport> {
  static const _fields = {
    'product': '商品名',
    'customer': 'お客様名',
    'quantity': '数量',
    'staff': '担当者',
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
    _rows.add(_newRow());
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
      appBar: AppBar(title: const Text('顧客管理')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text('アカウント名'),
          SizedBox(height: 12),
          for (var i = 0; i < _rows.length; i++)
            Padding(
              key: ObjectKey(_rows[i]),
              padding: const EdgeInsets.only(bottom: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final entry in _fields.entries)
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(right: 16),
                        child: TextFormField(
                          controller: _rows[i][entry.key],
                          decoration: InputDecoration(labelText: entry.value),
                        ),
                      ),
                    ),
                  IconButton(
                    onPressed: _rows.length > 1 ? () => _removeRow(i) : null,
                    icon: const Icon(Icons.delete),
                  ),
                ],
              ),
            ),
          TextButton(onPressed: _addRow, child: const Text('行を追加')),
          ElevatedButton(
            onPressed: _sending ? null : _submit,
            child: const Text('保存'),
          ),
        ],
      ),
    );
  }
}
