import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/team.dart';
import '../viewmodels/draft_viewmodel.dart';
import 'draft_detail_screen.dart';
import 'draft_builder_screen.dart';

class SavedDraftsScreen extends StatefulWidget {
  static const routeName = '/saved-drafts';

  const SavedDraftsScreen({super.key});

  @override
  State<SavedDraftsScreen> createState() => _SavedDraftsScreenState();
}

class _SavedDraftsScreenState extends State<SavedDraftsScreen> {
  @override
  void initState() {
    super.initState();
    // Force refresh to ensure we have the latest data even if missed broadcast
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<DraftViewModel>(context, listen: false).refresh();
    });
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = Provider.of<DraftViewModel>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Drafts'),
      ),
      body: StreamBuilder<List<Team>>(
        stream: viewModel.draftsStream,
        initialData: viewModel.drafts, // Use cached data immediately
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          
          if (snapshot.hasError) {
             return Center(child: Text('Error: ${snapshot.error}'));
          }

          final drafts = snapshot.data ?? [];

          if (drafts.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'No drafts saved yet',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.of(context)
                          .pushReplacementNamed(DraftBuilderScreen.routeName);
                    },
                    child: const Text('Create First Draft'),
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(12),
            itemCount: drafts.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final Team team = drafts[index];
              return Card(
                child: ListTile(
                  title: Text(team.teamName),
                  subtitle: Text(
                    'Rating: ${team.overallRating.toStringAsFixed(1)} • '
                    '${_formatDate(team.createdAt)}',
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          if (team.localId != null) {
                            _deleteDraft(context, team.localId!);
                          }
                        },
                      ),
                      const Icon(Icons.chevron_right),
                    ],
                  ),
                  onTap: () {
                    Navigator.of(context).pushNamed(
                      DraftDetailScreen.routeName,
                      arguments: team.draftId,
                    ); 
                    // No need to setState on return, stream updates automatically
                  },
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context)
              .pushReplacementNamed(DraftBuilderScreen.routeName);
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Future<void> _deleteDraft(BuildContext context, int localId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E1E),
        title: const Text(
          'Delete Draft',
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          'Are you sure you want to delete this draft?',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(context).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      // Don't need setState, just call viewmodel
      if (mounted) {
         await Provider.of<DraftViewModel>(context, listen: false).deleteDraft(localId);
         ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Draft deleted')),
         );
      }
    }
  }
}


