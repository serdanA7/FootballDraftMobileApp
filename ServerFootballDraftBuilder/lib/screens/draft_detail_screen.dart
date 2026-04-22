import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/draft_viewmodel.dart';
import '../models/team.dart';
import '../models/player.dart';
import '../widgets/formation_grid.dart';
import '../widgets/bench_list.dart';

class DraftDetailScreen extends StatefulWidget {
  static const routeName = '/draft-detail';

  const DraftDetailScreen({super.key});

  @override
  State<DraftDetailScreen> createState() => _DraftDetailScreenState();
}

class _DraftDetailScreenState extends State<DraftDetailScreen> {
  Team? _team;
  String? _draftId;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _draftId = ModalRoute.of(context)?.settings.arguments as String?;
  }

  double _calculateOverallRating(Team team) {
    final starters = team.startingEleven;
    if (starters.isEmpty) return 0;
    final total = starters.fold<int>(0, (sum, p) => sum + p.rating);
    return total / starters.length;
  }

  void _swapPlayers(int starterIndex, int benchIndex) {
    if (_team == null) return;
    
    // Create a copy or modify directly (since it's mutable for now)
    // Ideally we should copy, but for this simple app, modifying the object and saving is fine
    // provided we don't mutate the list in the provider directly without notification.
    // But since we are calling updateDraft, it will trigger a DB update which will emit a new list.

    final Player temp = _team!.startingEleven[starterIndex];
    _team!.startingEleven[starterIndex] = _team!.bench[benchIndex];
    _team!.bench[benchIndex] = temp;
    _team!.overallRating = _calculateOverallRating(_team!);
    
    // Update via ViewModel
    Provider.of<DraftViewModel>(context, listen: false).updateDraft(_team!);
    // setState not strictly needed if we rely on stream updates, but for immediate feedback:
    setState(() {});
  }

  Future<void> _editTeamName(BuildContext context) async {
    if (_team == null) return;
    final TextEditingController controller =
        TextEditingController(text: _team!.teamName);

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text(
          'Edit Team Name',
          style: TextStyle(color: Colors.white),
        ),
        content: TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            labelText: 'Team Name',
            labelStyle: TextStyle(color: Colors.white70),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.white70),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.greenAccent),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.trim().isNotEmpty) {
                setState(() {
                  _team!.teamName = controller.text.trim();
                  // updateTeam(_team!);
                });
                Provider.of<DraftViewModel>(context, listen: false).updateDraft(_team!);
                Navigator.of(context).pop();
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _editManagerName(BuildContext context) async {
    if (_team == null) return;
    final TextEditingController controller =
        TextEditingController(text: _team!.managerName);

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text(
          'Edit Manager Name',
          style: TextStyle(color: Colors.white),
        ),
        content: TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            labelText: 'Manager Name',
            labelStyle: TextStyle(color: Colors.white70),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.white70),
            ),
            focusedBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.greenAccent),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // Allow empty manager name if desired, or enforce non-empty
              setState(() {
                _team!.managerName = controller.text.trim();
                // updateTeam(_team!);
              });
              Provider.of<DraftViewModel>(context, listen: false).updateDraft(_team!);
              Navigator.of(context).pop();
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  Future<void> _editPlaystyle(BuildContext context) async {
    if (_team == null) return;
    final List<String> playstyles = [
      '4-3-3 Attack',
      '4-3-3 Defence',
      'Balanced',
    ];

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text(
          'Edit Playstyle',
          style: TextStyle(color: Colors.white),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: playstyles.length,
            separatorBuilder: (context, index) => const Divider(color: Colors.white24),
            itemBuilder: (context, index) {
              final style = playstyles[index];
              return ListTile(
                title: Text(
                  style,
                  style: const TextStyle(color: Colors.white),
                ),
                trailing: _team!.playstyle == style
                    ? const Icon(Icons.check, color: Colors.greenAccent)
                    : null,
                onTap: () {
                  setState(() {
                    _team!.playstyle = style;
                    // updateTeam(_team!); // Removed
                  });
                  Provider.of<DraftViewModel>(context, listen: false).updateDraft(_team!);
                  Navigator.of(context).pop();
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
  }

  Future<void> _openSwapModal(int starterIndex) async {
    if (_team == null) return;
    final bench = _team!.bench;
    final selectedNotifier = ValueNotifier<int?>(null);

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF1E1E1E),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Swap with bench player',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 200,
                child: ValueListenableBuilder<int?>(
                  valueListenable: selectedNotifier,
                  builder: (context, selectedIndex, _) {
                    return ListView.builder(
                      itemCount: bench.length,
                      itemBuilder: (context, index) {
                        final player = bench[index];
                        final selected = selectedIndex == index;
                        return ListTile(
                          title: Text(
                            player.name,
                            style: const TextStyle(color: Colors.white),
                          ),
                          subtitle: Text(
                            '${player.position} • ⭐ ${player.rating}',
                            style: const TextStyle(color: Colors.white70),
                          ),
                          trailing: selected
                              ? const Icon(Icons.check, color: Colors.greenAccent)
                              : null,
                          onTap: () {
                            selectedNotifier.value = index;
                          },
                        );
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 12),
              ValueListenableBuilder<int?>(
                valueListenable: selectedNotifier,
                builder: (context, selectedIndex, _) {
                  return Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Cancel'),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        onPressed: selectedIndex == null
                            ? null
                            : () {
                                _swapPlayers(
                                  starterIndex,
                                  selectedIndex!,
                                );
                                Navigator.of(context).pop();
                              },
                        child: const Text('Swap'),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<DraftViewModel>(context);
    
    return StreamBuilder<List<Team>>(
      stream: viewModel.draftsStream,
      initialData: viewModel.drafts, // Use cached data immediately
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
           return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        
        final drafts = snapshot.data!;
        try {
          _team = drafts.firstWhere((t) => t.draftId == _draftId);
        } catch (e) {
          _team = null;
        }

        if (_team == null) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Draft Detail'),
            ),
            body: const Center(
              child: Text('Draft not found'),
            ),
          );
        }

    final team = _team!;

    return Scaffold(
      appBar: AppBar(
        title: Text(team.teamName),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => _editTeamName(context),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: TextButton(
              onPressed: () {
                // Changes are already saved to drafts list via updateTeam()
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Changes saved')),
                );
              },
              child: const Text(
                'Save Changes',
                style: TextStyle(color: Colors.greenAccent),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(12.0),
        children: [
          Text(
            'Overall: ${team.overallRating.toStringAsFixed(1)}',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.greenAccent,
            ),
          ),
          const SizedBox(height: 12),
          const SizedBox(height: 12),
          InkWell(
            onTap: () => _editManagerName(context),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                children: [
                  Text(
                    'Manager: ${team.managerName.isNotEmpty ? team.managerName : 'Unknown'}',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.edit, size: 16, color: Colors.white54),
                ],
              ),
            ),
          ),
          const SizedBox(height: 4),
          InkWell(
            onTap: () => _editPlaystyle(context),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                children: [
                  Text(
                    'Playstyle: ${team.playstyle}',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.edit, size: 16, color: Colors.white54),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          FormationGrid(
            startingEleven: team.startingEleven,
            onPlayerTap: _openSwapModal,
          ),
          const SizedBox(height: 24),
          const Text(
            'Bench',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          BenchList(
            bench: team.bench,
            onPlayerTap: (index) {
              // Optional: handle tap on bench player if you want more actions
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    ); // Scaffold
      },
    ); // StreamBuilder
  }
}


