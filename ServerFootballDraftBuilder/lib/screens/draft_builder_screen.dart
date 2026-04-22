import 'dart:math';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/draft_viewmodel.dart';
import '../viewmodels/player_viewmodel.dart';
// import '../data/mock_players.dart';
import '../models/player.dart';
import '../models/team.dart';
import '../widgets/player_card.dart';
import 'saved_drafts_screen.dart';

class DraftBuilderScreen extends StatefulWidget {
  static const routeName = '/draft-builder';

  const DraftBuilderScreen({super.key});

  @override
  State<DraftBuilderScreen> createState() => _DraftBuilderScreenState();
}

class _DraftBuilderScreenState extends State<DraftBuilderScreen> {
  final _random = Random();
  final List<String> _formationPositions = const [
    'GK',
    'RB',
    'CB',
    'CB',
    'LB',
    'CM',
    'CM',
    'CAM',
    'RW',
    'ST',
    'LW',
  ];

  final List<Player?> _startingEleven = List<Player?>.filled(11, null);
  final List<Player> _bench = [];

  int _currentIndex = 0;
  bool _pickingBench = false;
  final int _benchSize = 7;

  List<Player> _currentChoices = [];

  final TextEditingController _teamNameController = TextEditingController();
  final TextEditingController _managerNameController = TextEditingController();
  
  String _selectedPlaystyle = 'Balanced';
  final List<String> _playstyles = [
    '4-3-3 Attack',
    '4-3-3 Defence',
    'Balanced',
  ];

  @override
  void initState() {
    super.initState();
    // Do not generate choices here, wait for players to load
  }

  @override
  void dispose() {
    _teamNameController.dispose();
    _managerNameController.dispose();
    super.dispose();
  }

  void _resetDraft() {
    setState(() {
      for (var i = 0; i < _startingEleven.length; i++) {
        _startingEleven[i] = null;
      }
      _bench.clear();
      _currentIndex = 0;
      _pickingBench = false;

      _teamNameController.clear();
      _managerNameController.clear();
      _selectedPlaystyle = 'Balanced';
      _currentChoices = [];
      // Choices will be regenerated in build
    });
  }

  List<Player> _availablePlayersForPosition(List<Player> allPlayers, String position) {
    final used = <int>{
      ..._startingEleven.whereType<Player>().map((p) => p.id),
      ..._bench.map((p) => p.id),
    };

    return allPlayers
        .where((p) => p.position == position && !used.contains(p.id))
        .toList();
  }

  List<Player> _availablePlayersForBench(List<Player> allPlayers) {
    final used = <int>{
      ..._startingEleven.whereType<Player>().map((p) => p.id),
      ..._bench.map((p) => p.id),
    };

    return allPlayers.where((p) => !used.contains(p.id)).toList();
  }

  List<Player> _pickRandomFive(List<Player> pool) {
    if (pool.length <= 5) return pool;
    final shuffled = [...pool]..shuffle(_random);
    return shuffled.take(5).toList();
  }

  void _generateChoices(List<Player> allPlayers) {
    if (!_pickingBench) {
      final position = _formationPositions[_currentIndex];
      final pool = _availablePlayersForPosition(allPlayers, position);
      setState(() {
        _currentChoices = _pickRandomFive(pool);
      });
    } else {
      final pool = _availablePlayersForBench(allPlayers);
      setState(() {
        _currentChoices = _pickRandomFive(pool);
      });
    }
  }

  void _selectPlayer(Player player, List<Player> allPlayers) {
    setState(() {
      if (!_pickingBench) {
        _startingEleven[_currentIndex] = player;
        if (_currentIndex < _startingEleven.length - 1) {
          _currentIndex++;
          _generateChoices(allPlayers);
        } else {
          // Move to bench selection
          _pickingBench = true;
          _currentIndex = 0;
          _generateChoices(allPlayers);
        }
      } else {
        _bench.add(player);
        if (_bench.length < _benchSize) {
          _generateChoices(allPlayers);
        }
      }
    });
  }

  double _calculateOverallRating() {
    final starters = _startingEleven.whereType<Player>().toList();
    if (starters.isEmpty) return 0;
    final total = starters.fold<int>(0, (sum, p) => sum + p.rating);
    return total / starters.length;
  }

  bool get _draftComplete {
    final allStartersChosen =
        _startingEleven.every((player) => player != null);
    final benchChosen = _bench.length == _benchSize;
    return allStartersChosen && benchChosen;
  }

  Future<void> _saveDraft() async {
    if (!_draftComplete) return;
    final name = _teamNameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a team name')),
      );
      return;
    }

    final now = DateTime.now();
    final team = Team(
      draftId: '', // ID will be assigned by backend
      teamName: name,
      managerName: _managerNameController.text.trim(),
      playstyle: _selectedPlaystyle,
      startingEleven: _startingEleven.whereType<Player>().toList(),
      bench: List<Player>.from(_bench),
      overallRating: _calculateOverallRating(),
      createdAt: now,
    );

    try {
      await Provider.of<DraftViewModel>(context, listen: false).addDraft(team);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Draft saved!')),
      );
      Navigator.of(context)
          .pushReplacementNamed(SavedDraftsScreen.routeName);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error saving draft: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final stepText = !_pickingBench
        ? 'Pick player for position ${_formationPositions[_currentIndex]}'
        : 'Pick bench player ${_bench.length + 1} of $_benchSize';

    return Consumer<PlayerViewModel>(
      builder: (context, playerViewModel, child) {
        if (playerViewModel.isLoading) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (playerViewModel.errorMessage != null) {
          return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(playerViewModel.errorMessage!),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => playerViewModel.loadPlayers(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        final allPlayers = playerViewModel.players;
        if (allPlayers.isEmpty) {
             return Scaffold(
            body: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("No players found. Please restart backend to sync."),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => playerViewModel.loadPlayers(),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        // Generate choices if not yet generated and we are not done
        if (_currentChoices.isEmpty && !_draftComplete) {
            // Use post frame callback to avoid state change during build
            WidgetsBinding.instance.addPostFrameCallback((_) {
                 _generateChoices(allPlayers);
            });
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('Draft Builder'),
            actions: [
              IconButton(
                icon: const Icon(Icons.list),
                onPressed: () {
                  Navigator.of(context).pushNamed(SavedDraftsScreen.routeName);
                },
              ),
              IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: _resetDraft,
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  stepText,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                if (!_draftComplete)
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Options (tap to select):',
                          style: TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 8),
                        Expanded(
                          child: _currentChoices.isEmpty 
                              ? const Center(child: CircularProgressIndicator()) 
                              : GridView.builder(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 1.2,
                              crossAxisSpacing: 8,
                              mainAxisSpacing: 8,
                            ),
                            itemCount: _currentChoices.length,
                            itemBuilder: (context, index) {
                              final player = _currentChoices[index];
                              return PlayerCard(
                                player: player,
                                onTap: () => _selectPlayer(player, allPlayers),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 8),
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton.icon(
                            onPressed: () => _generateChoices(allPlayers),
                            icon: const Icon(Icons.shuffle),
                            label: const Text('Reroll'),
                          ),
                        ),
                      ],
                    ),
                  ),
                if (_draftComplete) ...[
                  const SizedBox(height: 16),
                  Text(
                    'Overall Rating: ${_calculateOverallRating().toStringAsFixed(1)}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.greenAccent,
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _teamNameController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Team Name',
                      labelStyle: TextStyle(color: Colors.white70),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white38),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.greenAccent),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _managerNameController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Manager Name',
                      labelStyle: TextStyle(color: Colors.white70),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white38),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.greenAccent),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _selectedPlaystyle,
                    dropdownColor: const Color(0xFF1E1E1E),
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Playstyle',
                      labelStyle: TextStyle(color: Colors.white70),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.white38),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.greenAccent),
                      ),
                    ),
                    items: _playstyles.map((style) {
                      return DropdownMenuItem(
                        value: style,
                        child: Text(style),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() {
                          _selectedPlaystyle = val;
                        });
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _saveDraft,
                      child: const Text('Save Draft'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}


