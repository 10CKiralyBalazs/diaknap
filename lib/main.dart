import 'package:flutter/material.dart';

void main() => runApp(const VersenyApp());

class VersenyApp extends StatelessWidget {
  const VersenyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Csapatverseny Pontozó',
      theme: ThemeData(primarySwatch: Colors.green, useMaterial3: true),
      home: const PontozoOldal(),
    );
  }
}

class Team {
  String name;
  List<int> stationPoints;

  Team({required this.name, required this.stationPoints});

  int get totalPoints => stationPoints.fold(0, (sum, item) => sum + item);
}

class PontozoOldal extends StatefulWidget {
  const PontozoOldal({super.key});

  @override
  State<PontozoOldal> createState() => _PontozoOldalState();
}

class _PontozoOldalState extends State<PontozoOldal> {
  final List<Team> _teams = [];
  final _nameController = TextEditingController();

  void _addTeam() {
    if (_nameController.text.isNotEmpty) {
      setState(() {
        _teams.add(Team(
          name: _nameController.text,
          stationPoints: List.filled(15, 0),
        ));
        _nameController.clear();
      });
    }
  }

  void _editPoints(int teamIndex, int stationIndex) {
    showDialog(
      context: context,
      builder: (context) {
        int tempPoint = _teams[teamIndex].stationPoints[stationIndex];
        return AlertDialog(
          title: Text('${_teams[teamIndex].name} - ${stationIndex + 1}. állomás'),
          content: TextField(
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Pontszám (0-10)'),
            onChanged: (value) => tempPoint = int.tryParse(value) ?? 0,
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Mégse')),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (tempPoint >= 0 && tempPoint <= 10) {
                    _teams[teamIndex].stationPoints[stationIndex] = tempPoint;
                  }
                });
                Navigator.pop(context);
              },
              child: const Text('Mentés'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Liget Csapatverseny 2026')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(hintText: 'Csapat neve (osztály)'),
                  ),
                ),
                IconButton(onPressed: _addTeam, icon: const Icon(Icons.add_circle, size: 40, color: Colors.green)),
              ],
            ),
            const Divider(height: 30),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: SingleChildScrollView(
                  child: DataTable(
                    columns: [
                      const DataColumn(label: Text('Csapat')),
                      ...List.generate(15, (index) => DataColumn(label: Text('${index + 1}. áll.'))),
                      const DataColumn(label: Text('Összesen', style: TextStyle(fontWeight: FontWeight.bold))),
                    ],
                    rows: _teams.asMap().entries.map((entry) {
                      int idx = entry.key;
                      Team team = entry.value;
                      return DataRow(cells: [
                        DataCell(Text(team.name)),
                        ...List.generate(15, (sIdx) => DataCell(
                          InkWell(
                            onTap: () => _editPoints(idx, sIdx),
                            child: Center(child: Text('${team.stationPoints[sIdx]}')),
                          ),
                        )),
                        DataCell(Text('${team.totalPoints} / 150', style: const TextStyle(fontWeight: FontWeight.bold))),
                      ]);
                    }).toList(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}