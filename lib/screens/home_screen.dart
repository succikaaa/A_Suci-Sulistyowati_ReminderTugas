import 'package:flutter/material.dart';
import '../models/task.dart';
import '../theme/app_theme.dart';
import '../widgets/task_card.dart';
import 'add_task_screen.dart';
import 'detail_task_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  final List<Task> _tasks = [
    Task(
      id: '1',
      title: 'Tugas Algoritma - Sorting',
      description: 'Implementasi bubble sort dan quick sort dalam Python',
      deadline: DateTime.now().add(const Duration(days: 2)),
      priority: TaskPriority.high,
      category: TaskCategory.kuliah,
      createdAt: DateTime.now(),
    ),
    Task(
      id: '2',
      title: 'Beli bahan makanan',
      description: 'Beras, minyak, telur, dan sayur',
      deadline: DateTime.now().add(const Duration(days: 1)),
      priority: TaskPriority.medium,
      category: TaskCategory.harian,
      createdAt: DateTime.now(),
    ),
    Task(
      id: '3',
      title: 'UTS Basis Data',
      description: 'Belajar normalisasi dan query SQL',
      deadline: DateTime.now().subtract(const Duration(days: 1)),
      priority: TaskPriority.high,
      category: TaskCategory.kuliah,
      isDone: true,
      createdAt: DateTime.now(),
    ),
  ];

  late TabController _tabController;
  String _filter = 'Semua';

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Task> get _filtered {
    switch (_filter) {
      case 'Aktif':
        return _tasks.where((t) => !t.isDone).toList();
      case 'Selesai':
        return _tasks.where((t) => t.isDone).toList();
      default:
        return _tasks;
    }
  }

  int get _doneCount => _tasks.where((t) => t.isDone).length;
  int get _activeCount => _tasks.where((t) => !t.isDone).length;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.surface,
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            expandedHeight: 180,
            floating: false,
            pinned: true,
            backgroundColor: AppTheme.primary,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppTheme.primaryDark, AppTheme.primaryLight],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Row(
                          children: [
                            Icon(
                              Icons.task_alt_rounded,
                              color: Colors.white70,
                              size: 18,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Reminder Tugas',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                                letterSpacing: 1,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Tugas Suci Sulistyowati',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            _statChip(
                              '$_activeCount',
                              'Aktif',
                              Icons.pending_rounded,
                            ),
                            const SizedBox(width: 12),
                            _statChip(
                              '$_doneCount',
                              'Selesai',
                              Icons.check_circle_rounded,
                            ),
                            const SizedBox(width: 12),
                            _statChip(
                              '${_tasks.length}',
                              'Total',
                              Icons.list_rounded,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Filter chips
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: ['Semua', 'Aktif', 'Selesai']
                      .map(
                        (f) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(f),
                            selected: _filter == f,
                            onSelected: (_) => setState(() => _filter = f),
                            selectedColor: AppTheme.primary,
                            labelStyle: TextStyle(
                              color: _filter == f
                                  ? Colors.white
                                  : AppTheme.textMuted,
                              fontWeight: FontWeight.w600,
                            ),
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: BorderSide(
                                color: _filter == f
                                    ? AppTheme.primary
                                    : Colors.grey.shade200,
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ),
            ),
          ),

          // Task list
          _filtered.isEmpty
              ? SliverFillRemaining(child: _emptyState())
              : SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    final task = _filtered[index];
                    return TaskCard(
                      task: task,
                      onTap: () => _goDetail(task),
                      onToggle: (val) =>
                          setState(() => task.isDone = val ?? task.isDone),
                    );
                  }, childCount: _filtered.length),
                ),

          const SliverToBoxAdapter(child: SizedBox(height: 80)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _goAddTask,
        icon: const Icon(Icons.add_rounded),
        label: const Text(
          'Tambah Tugas',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppTheme.primary,
      ),
    );
  }

  Widget _statChip(String count, String label, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 14),
          const SizedBox(width: 6),
          Text(
            '$count $label',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.inbox_rounded,
            size: 64,
            color: AppTheme.accent.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          const Text(
            'Belum ada tugas',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.textMuted,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Tekan tombol di bawah untuk menambahkan',
            style: TextStyle(fontSize: 13, color: AppTheme.textMuted),
          ),
        ],
      ),
    );
  }

  void _goAddTask() async {
    final result = await Navigator.push<Task>(
      context,
      MaterialPageRoute(builder: (_) => const AddTaskScreen()),
    );
    if (result != null) setState(() => _tasks.insert(0, result));
  }

  void _goDetail(Task task) async {
    final deleted = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => DetailTaskScreen(
          task: task,
          onDelete: () {
            setState(() => _tasks.remove(task));
            Navigator.pop(context, true);
          },
          onToggle: () => setState(() => task.isDone = !task.isDone),
        ),
      ),
    );
  }
}
