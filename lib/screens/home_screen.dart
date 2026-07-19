import 'package:flutter/material.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_dimensions.dart';
import '../../core/constants/app_strings.dart';
import '../../core/constants/app_text_styles.dart';
import '../../core/enums/note_enums.dart';
import '../../models/note_model.dart';
import '../../services/note_service.dart';
import '../../widgets/confirm_delete_dialog.dart';
import '../../widgets/empty_state_widget.dart';
import '../../widgets/note_card.dart';
import '../../widgets/notes_search_bar.dart';
import '../../widgets/sort_filter_sheet.dart';
import '../../widgets/stats_badge.dart';
import 'note/add_note_screen.dart';
import 'note/edit_note_screen.dart';
import 'note/note_detail_screen.dart';
import 'settings/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _searchController = TextEditingController();

  List<Note> _notes = [];
  String _query = '';
  SortType _sortType = SortType.newestFirst;
  FilterType _filterType = FilterType.all;

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _loadNotes() {
    setState(() {
      _notes = NoteService.instance.getNotes(
        query: _query,
        sort: _sortType,
        filter: _filterType,
      );
    });
  }

  Future<void> _handleRefresh() async {
    await Future.delayed(const Duration(milliseconds: 500));
    _loadNotes();
  }

  Future<void> _goToAddNote() async {
    await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const AddNoteScreen()));
    _loadNotes();
  }

  Future<void> _goToEditNote(Note note) async {
    await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => EditNoteScreen(note: note)));
    _loadNotes();
  }

  Future<void> _goToDetail(Note note) async {
    await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => NoteDetailScreen(note: note)));
    _loadNotes();
  }

  Future<void> _confirmDelete(Note note) async {
    final confirmed = await showConfirmDeleteDialog(context, note.title);
    if (confirmed == true) {
      await NoteService.instance.deleteNote(note);
      _loadNotes();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Note deleted'),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      );
    }
  }

  Future<void> _togglePin(Note note) async {
    await NoteService.instance.togglePin(note);
    _loadNotes();
  }

  Future<void> _toggleFavorite(Note note) async {
    await NoteService.instance.toggleFavorite(note);
    _loadNotes();
  }

  Future<void> _openSortFilterSheet() async {
    final result = await showModalBottomSheet<Map<String, dynamic>>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) =>
          SortFilterSheet(currentSort: _sortType, currentFilter: _filterType),
    );

    if (result != null) {
      setState(() {
        _sortType = result['sort'] as SortType;
        _filterType = result['filter'] as FilterType;
      });
      _loadNotes();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isFilterActive = _filterType != FilterType.all;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.screenPadding,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppDimensions.spaceM),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppStrings.homeTitle,
                    style: AppTextStyles.heading1(context),
                  ),
                  Row(
                    children: [
                      StatsBadge(
                        totalCount: NoteService.instance.totalNotesCount,
                      ),
                      const SizedBox(width: AppDimensions.spaceS),
                      IconButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const SettingsScreen(),
                            ),
                          );
                        },
                        icon: const Icon(
                          Icons.settings_outlined,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: AppDimensions.spaceM),
              NotesSearchBar(
                controller: _searchController,
                isFilterActive: isFilterActive,
                onFilterTap: _openSortFilterSheet,
                onChanged: (value) {
                  _query = value;
                  _loadNotes();
                },
              ),
              const SizedBox(height: AppDimensions.spaceM),
              Expanded(
                child: _notes.isEmpty
                    ? RefreshIndicator(
                        onRefresh: _handleRefresh,
                        child: ListView(
                          children: const [
                            SizedBox(height: 80),
                            EmptyStateWidget(),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        onRefresh: _handleRefresh,
                        color: AppColors.primary,
                        child: ListView.builder(
                          padding: const EdgeInsets.only(bottom: 90),
                          itemCount: _notes.length,
                          itemBuilder: (context, index) {
                            final note = _notes[index];
                            return TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0, end: 1),
                              duration: Duration(
                                milliseconds: 250 + (index * 40),
                              ),
                              curve: Curves.easeOut,
                              builder: (context, value, child) => Opacity(
                                opacity: value,
                                child: Transform.translate(
                                  offset: Offset(0, (1 - value) * 20),
                                  child: child,
                                ),
                              ),
                              child: NoteCard(
                                note: note,
                                onTap: () => _goToDetail(note),
                                onEdit: () => _goToEditNote(note),
                                onDelete: () => _confirmDelete(note),
                                onTogglePin: () => _togglePin(note),
                                onToggleFavorite: () => _toggleFavorite(note),
                              ),
                            );
                          },
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _goToAddNote,
        icon: const Icon(Icons.add_rounded),
        label: const Text('New Note'),
      ),
    );
  }
}
