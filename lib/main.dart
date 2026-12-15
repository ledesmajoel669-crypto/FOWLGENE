import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'data/app_state.dart';

const farmRed = Color(0xFFB91C2C);
const canvas = Color(0xFFF6F6F7);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final state = FarmState();
  try {
    await state.initialize();
    runApp(
      ChangeNotifierProvider.value(value: state, child: const FowlGenApp()),
    );
  } catch (error) {
    runApp(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Text(
                'FowlGen could not open its local records.\n$error',
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

String tr(BuildContext context, String key) {
  final filipino = context.watch<FarmState>().isFilipino;
  const en = <String, String>{
    'home': 'Home',
    'birds': 'Birds',
    'add': 'Add',
    'pedigree': 'Pedigree',
    'more': 'More',
    'welcome': 'Good day!',
    'tagline': 'Your Farm Records, Digitized.',
    'totalBirds': 'Total birds',
    'cocks': 'Cocks',
    'hens': 'Hens',
    'quickAccess': 'Quick access',
    'recentBirds': 'Recently added birds',
    'seeAll': 'See all',
    'addBird': 'Add bird',
    'breeding': 'Breeding',
    'hatches': 'Hatches',
    'health': 'Health',
    'expenses': 'Expenses',
    'selectBird': 'Select bird',
    'father': 'Father',
    'mother': 'Mother',
    'grandparents': 'Grandparents',
    'offspring': 'Offspring',
    'noRecords': 'No records yet. Add one to get started.',
    'save': 'Save',
    'cancel': 'Cancel',
    'name': 'Name',
    'sex': 'Sex',
    'breed': 'Breed / bloodline',
    'hatchDate': 'Hatch date',
    'remarks': 'Remarks',
    'birdId': 'Bird ID',
    'photo': 'Photo',
    'choosePhoto': 'Choose photo',
    'male': 'Cock',
    'female': 'Hen',
    'unknown': 'Not recorded',
    'date': 'Date',
    'notes': 'Notes',
    'cock': 'Cock',
    'hen': 'Hen',
    'pairingDate': 'Pairing date',
    'breedingRecord': 'Breeding record',
    'eggCount': 'Egg count',
    'chickCount': 'Number of chicks',
    'observation': 'Health observations',
    'vaccination': 'Vaccination',
    'description': 'Description',
    'category': 'Category',
    'amount': 'Amount (₱)',
    'edit': 'Edit',
    'archive': 'Archive',
    'restore': 'Restore',
    'archived': 'Archived',
    'backup': 'Back up records',
    'restoreBackup': 'Restore from backup',
    'language': 'Language',
    'english': 'English',
    'filipino': 'Filipino',
    'records': 'Records',
    'addRecord': 'Add record',
    'search': 'Search birds',
    'fatherId': 'Father ID',
    'motherId': 'Mother ID',
    'birdDetails': 'Bird details',
    'recent': 'Recent',
    'settings': 'Settings',
    'backupDone': 'Backup saved.',
    'restoreDone': 'Backup restored.',
    'restoreCancelled': 'Restore cancelled.',
    'recordSaved': 'Record saved.',
  };
  const tl = <String, String>{
    'home': 'Tahanan',
    'birds': 'Mga Ibon',
    'add': 'Magdagdag',
    'pedigree': 'Lahi',
    'more': 'Iba pa',
    'welcome': 'Magandang araw!',
    'tagline': 'Your Farm Records, Digitized.',
    'totalBirds': 'Kabuuang Ibon',
    'cocks': 'Mga Tandang',
    'hens': 'Mga Inahin',
    'quickAccess': 'Mabilisang Talaan',
    'recentBirds': 'Mga Bagong Ibon',
    'seeAll': 'Tingnan lahat',
    'addBird': 'Magdagdag ng Ibon',
    'breeding': 'Pagpaparis',
    'hatches': 'Pagpisa',
    'health': 'Kalusugan',
    'expenses': 'Gastos',
    'selectBird': 'Pumili ng ibon',
    'father': 'Ama',
    'mother': 'Ina',
    'grandparents': 'Mga Lolo at Lola',
    'offspring': 'Mga Anak',
    'noRecords': 'Wala pang tala. Magdagdag para makapagsimula.',
    'save': 'I-save',
    'cancel': 'Kanselahin',
    'name': 'Pangalan',
    'sex': 'Kasarian',
    'breed': 'Lahi / Bloodline',
    'hatchDate': 'Petsa ng Pagpisa',
    'remarks': 'Mga Tala',
    'birdId': 'Bird ID',
    'photo': 'Larawan',
    'choosePhoto': 'Pumili ng Larawan',
    'male': 'Tandang',
    'female': 'Inahin',
    'unknown': 'Hindi alam',
    'date': 'Petsa',
    'notes': 'Mga Tala',
    'cock': 'Tandang',
    'hen': 'Inahin',
    'pairingDate': 'Petsa ng Pagpaparis',
    'breedingRecord': 'Tala ng Pagpaparis',
    'eggCount': 'Bilang ng Itlog',
    'chickCount': 'Bilang ng Sisiw',
    'observation': 'Obserbasyon sa Kalusugan',
    'vaccination': 'Bakuna',
    'description': 'Paglalarawan',
    'category': 'Kategorya',
    'amount': 'Halaga (₱)',
    'edit': 'I-edit',
    'archive': 'I-archive',
    'restore': 'Ibalik',
    'archived': 'Naka-archive',
    'backup': 'I-backup ang Records',
    'restoreBackup': 'Ibalik mula sa Backup',
    'language': 'Wika',
    'english': 'English',
    'filipino': 'Filipino',
    'records': 'Mga Talaan',
    'addRecord': 'Magdagdag ng Talaan',
    'search': 'Maghanap ng ibon',
    'fatherId': 'Father ID',
    'motherId': 'Mother ID',
    'birdDetails': 'Detalye ng Ibon',
    'recent': 'Kamakailan',
    'settings': 'Mga Setting',
    'backupDone': 'Na-save ang backup.',
    'restoreDone': 'Naibalik ang backup.',
    'restoreCancelled': 'Kinansela ang pagpapanumbalik.',
    'recordSaved': 'Na-save ang tala.',
  };
  return (filipino ? tl[key] : en[key]) ?? key;
}

class FowlGenApp extends StatelessWidget {
  const FowlGenApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'FowlGen',
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: farmRed,
        primary: farmRed,
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: canvas,
      appBarTheme: const AppBarTheme(
        backgroundColor: canvas,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          color: Color(0xFF202124),
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE5E5E8)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFFE5E5E8)),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 13,
        ),
      ),
    ),
    home: const FarmShell(),
  );
}

class FarmShell extends StatefulWidget {
  const FarmShell({super.key});

  @override
  State<FarmShell> createState() => _FarmShellState();
}

class _FarmShellState extends State<FarmShell> {
  int _tab = 0;

  void setTab(int index) => setState(() => _tab = index);

  void _openAdd() async {
    final type = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      backgroundColor: Colors.white,
      builder: (context) => const AddOptionsSheet(),
    );
    if (type != null && mounted) {
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => type == 'birds'
              ? const BirdFormPage()
              : RecordFormPage(type: type),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const HomePage(),
      const BirdsPage(),
      const SizedBox.shrink(),
      const PedigreePage(),
      const MorePage(),
    ];
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 980),
            child: IndexedStack(index: _tab, children: pages),
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (index) {
          if (index == 2) {
            _openAdd();
          } else {
            setState(() => _tab = index);
          }
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: tr(context, 'home'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.egg_alt_outlined),
            selectedIcon: const Icon(Icons.egg_alt),
            label: tr(context, 'birds'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.add_circle_outline),
            selectedIcon: const Icon(Icons.add_circle),
            label: tr(context, 'add'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.account_tree_outlined),
            selectedIcon: const Icon(Icons.account_tree),
            label: tr(context, 'pedigree'),
          ),
          NavigationDestination(
            icon: const Icon(Icons.grid_view_outlined),
            selectedIcon: const Icon(Icons.grid_view),
            label: tr(context, 'more'),
          ),
        ],
      ),
    );
  }
}

class PageHeader extends StatelessWidget {
  const PageHeader(this.title, {super.key, this.subtitle, this.action});
  final String title;
  final String? subtitle;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final subtitleWidget = subtitle == null
        ? null
        : Text(subtitle!, style: TextStyle(color: Colors.grey.shade600));
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
                if (subtitleWidget != null) const SizedBox(height: 3),
                ?subtitleWidget,
              ],
            ),
          ),
          ?action,
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<FarmState>();
    final active = state.birds.where((bird) => bird['archived'] != 1).toList();
    final cocks = active.where((bird) => bird['sex'] == 'Male').length;
    final hens = active.where((bird) => bird['sex'] == 'Female').length;
    return ListView(
      padding: const EdgeInsets.only(bottom: 20),
      children: [
        const PageHeader('FowlGen', subtitle: 'Your Farm Records, Digitized.'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: farmRed,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr(context, 'welcome'),
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${tr(context, 'totalBirds')}  ${active.length}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${tr(context, 'cocks')}: $cocks   •   ${tr(context, 'hens')}: $hens',
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
                ),
                const CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white24,
                  child: Icon(Icons.egg_alt, color: Colors.white, size: 31),
                ),
              ],
            ),
          ),
        ),
        SectionTitle(tr(context, 'quickAccess')),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _QuickAction(
                tr(context, 'addBird'),
                Icons.add_circle_outline,
                onTap: () => _push(context, const BirdFormPage()),
              ),
              _QuickAction(
                tr(context, 'breeding'),
                Icons.favorite_border,
                onTap: () =>
                    _push(context, const RecordFormPage(type: 'breeding')),
              ),
              _QuickAction(
                tr(context, 'hatches'),
                Icons.egg_outlined,
                onTap: () =>
                    _push(context, const RecordFormPage(type: 'hatches')),
              ),
              _QuickAction(
                tr(context, 'health'),
                Icons.health_and_safety_outlined,
                onTap: () =>
                    _push(context, const RecordFormPage(type: 'health')),
              ),
              _QuickAction(
                tr(context, 'expenses'),
                Icons.payments_outlined,
                onTap: () =>
                    _push(context, const RecordFormPage(type: 'expenses')),
              ),
              _QuickAction(
                tr(context, 'pedigree'),
                Icons.account_tree_outlined,
                onTap: () => _goTab(context, 3),
              ),
            ],
          ),
        ),
        SectionTitle(
          tr(context, 'recentBirds'),
          trailing: TextButton(
            onPressed: () => _goTab(context, 1),
            child: Text(tr(context, 'seeAll')),
          ),
        ),
        if (active.isEmpty)
          const EmptyHint()
        else
          ...active
              .take(4)
              .map(
                (bird) => BirdTile(
                  bird: bird,
                  onTap: () =>
                      _push(context, BirdDetailsPage(id: '${bird['id']}')),
                ),
              ),
      ],
    );
  }
}

void _push(BuildContext context, Widget page) {
  Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
}

void _goTab(BuildContext context, int index) {
  context.findAncestorStateOfType<_FarmShellState>()?.setTab(index);
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, {super.key, this.trailing});
  final String title;
  final Widget? trailing;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 23, 16, 10),
    child: Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
          ),
        ),
        ?trailing,
      ],
    ),
  );
}

class _QuickAction extends StatelessWidget {
  const _QuickAction(this.label, this.icon, {required this.onTap});
  final String label;
  final IconData icon;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => SizedBox(
    width: (MediaQuery.sizeOf(context).width - 64) / 2,
    child: Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 15),
          child: Row(
            children: [
              Icon(icon, color: farmRed, size: 22),
              const SizedBox(width: 9),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class BirdsPage extends StatefulWidget {
  const BirdsPage({super.key});
  @override
  State<BirdsPage> createState() => _BirdsPageState();
}

class _BirdsPageState extends State<BirdsPage> {
  final _search = TextEditingController();
  bool _showArchived = false;
  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final birds = context.watch<FarmState>().birds.where((bird) {
      final archived = bird['archived'] == 1;
      final matchesArchive = _showArchived == archived;
      final query = _search.text.toLowerCase();
      return matchesArchive &&
          ('${bird['name']} ${bird['id']} ${bird['breed']}'
              .toLowerCase()
              .contains(query));
    }).toList();
    return Column(
      children: [
        PageHeader(
          tr(context, 'birds'),
          action: IconButton.filledTonal(
            onPressed: () => _push(context, const BirdFormPage()),
            icon: const Icon(Icons.add),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: TextField(
            controller: _search,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: tr(context, 'search'),
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                tooltip: tr(context, 'archived'),
                icon: Icon(
                  _showArchived ? Icons.archive : Icons.archive_outlined,
                ),
                onPressed: () => setState(() => _showArchived = !_showArchived),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Expanded(
          child: birds.isEmpty
              ? EmptyHint(text: tr(context, 'noRecords'))
              : ListView.builder(
                  padding: const EdgeInsets.only(bottom: 16),
                  itemCount: birds.length,
                  itemBuilder: (context, index) {
                    final bird = birds[index];
                    return BirdTile(
                      bird: bird,
                      trailing: PopupMenuButton<String>(
                        onSelected: (value) async {
                          if (value == 'edit') {
                            _push(context, BirdFormPage(bird: bird));
                          } else {
                            await context.read<FarmState>().setArchived(
                              '${bird['id']}',
                              value == 'archive',
                            );
                          }
                        },
                        itemBuilder: (_) => [
                          PopupMenuItem(
                            value: 'edit',
                            child: Text(tr(context, 'edit')),
                          ),
                          PopupMenuItem(
                            value: bird['archived'] == 1
                                ? 'restore'
                                : 'archive',
                            child: Text(
                              tr(
                                context,
                                bird['archived'] == 1 ? 'restore' : 'archive',
                              ),
                            ),
                          ),
                        ],
                      ),
                      onTap: () =>
                          _push(context, BirdDetailsPage(id: '${bird['id']}')),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class BirdTile extends StatelessWidget {
  const BirdTile({super.key, required this.bird, this.trailing, this.onTap});
  final Map<String, Object?> bird;
  final Widget? trailing;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final photo = bird['photo_path'] as String?;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Card(
        child: ListTile(
          onTap: onTap,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 5,
          ),
          leading: BirdAvatar(path: photo),
          title: Text(
            '${bird['name']}',
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          subtitle: Text(
            '${bird['id']}  •  ${bird['sex']}'
            '${bird['breed'] == null || bird['breed'] == '' ? '' : '  •  ${bird['breed']}'}',
          ),
          trailing: trailing,
        ),
      ),
    );
  }
}

class BirdAvatar extends StatelessWidget {
  const BirdAvatar({super.key, this.path, this.size = 46});
  final String? path;
  final double size;
  @override
  Widget build(BuildContext context) {
    final file = path == null ? null : File(path!);
    return CircleAvatar(
      radius: size / 2,
      backgroundColor: const Color(0xFFFCEBED),
      backgroundImage: file != null && file.existsSync()
          ? FileImage(file)
          : null,
      child: file != null && file.existsSync()
          ? null
          : const Icon(Icons.egg_alt_outlined, color: farmRed),
    );
  }
}

class PedigreePage extends StatefulWidget {
  const PedigreePage({super.key, this.initialBirdId});
  final String? initialBirdId;
  @override
  State<PedigreePage> createState() => _PedigreePageState();
}

class _PedigreePageState extends State<PedigreePage> {
  String? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.initialBirdId;
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<FarmState>();
    final birds = state.birds.where((bird) => bird['archived'] != 1).toList();
    if (_selected != null && !birds.any((bird) => bird['id'] == _selected)) {
      _selected = null;
    }
    final selected = state.bird(_selected);
    final father = state.bird(selected?['father_id'] as String?);
    final mother = state.bird(selected?['mother_id'] as String?);
    final offspring = selected == null
        ? <Map<String, Object?>>[]
        : birds
              .where(
                (bird) =>
                    bird['father_id'] == selected['id'] ||
                    bird['mother_id'] == selected['id'],
              )
              .toList();
    return ListView(
      padding: const EdgeInsets.only(bottom: 20),
      children: [
        PageHeader(
          tr(context, 'pedigree'),
          subtitle: 'Family connections from your bird records',
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: DropdownButtonFormField<String>(
            initialValue: birds.any((bird) => bird['id'] == _selected)
                ? _selected
                : null,
            decoration: InputDecoration(labelText: tr(context, 'selectBird')),
            items: birds
                .map(
                  (bird) => DropdownMenuItem(
                    value: '${bird['id']}',
                    child: Text('${bird['name']}  ·  ${bird['id']}'),
                  ),
                )
                .toList(),
            onChanged: (value) => setState(() => _selected = value),
          ),
        ),
        if (selected == null)
          EmptyHint(text: tr(context, 'noRecords'))
        else ...[
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Card(
              child: ListTile(
                leading: BirdAvatar(path: selected['photo_path'] as String?),
                title: Text(
                  '${selected['name']}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  '${selected['id']}  •  ${selected['sex']}  •  ${selected['breed'] ?? ''}',
                ),
              ),
            ),
          ),
          SectionTitle(tr(context, 'father')),
          _familyCard(context, father),
          SectionTitle(tr(context, 'mother')),
          _familyCard(context, mother),
          SectionTitle(tr(context, 'grandparents')),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(child: _grandparentGroup(context, father, state)),
                const SizedBox(width: 10),
                Expanded(child: _grandparentGroup(context, mother, state)),
              ],
            ),
          ),
          SectionTitle('${tr(context, 'offspring')} (${offspring.length})'),
          if (offspring.isEmpty)
            const EmptyHint()
          else
            ...offspring.map((bird) => BirdTile(bird: bird)),
        ],
      ],
    );
  }
}

Widget _familyCard(BuildContext context, Map<String, Object?>? bird) {
  if (bird == null) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Card(
        child: ListTile(
          leading: const Icon(Icons.help_outline, color: Colors.grey),
          title: Text(tr(context, 'unknown')),
        ),
      ),
    );
  }
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: BirdTile(bird: bird),
  );
}

Widget _grandparentGroup(
  BuildContext context,
  Map<String, Object?>? parent,
  FarmState state,
) {
  final grandpa = state.bird(parent?['father_id'] as String?);
  final grandma = state.bird(parent?['mother_id'] as String?);
  return Column(
    children: [_familyCard(context, grandpa), _familyCard(context, grandma)],
  );
}

class BirdDetailsPage extends StatelessWidget {
  const BirdDetailsPage({super.key, required this.id});
  final String id;
  @override
  Widget build(BuildContext context) {
    final state = context.watch<FarmState>();
    final bird = state.bird(id);
    if (bird == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const EmptyHint(text: 'Bird record not found'),
      );
    }
    final father = state.bird(bird['father_id'] as String?);
    final mother = state.bird(bird['mother_id'] as String?);
    final pedigreeTitle = tr(context, 'pedigree');
    return Scaffold(
      appBar: AppBar(
        title: Text('${bird['name']}'),
        actions: [
          IconButton(
            onPressed: () => _push(context, BirdFormPage(bird: bird)),
            icon: const Icon(Icons.edit_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Center(
            child: BirdAvatar(path: bird['photo_path'] as String?, size: 96),
          ),
          const SizedBox(height: 14),
          Center(
            child: Text(
              '${bird['name']}',
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 24),
            ),
          ),
          Center(
            child: Text(
              '${bird['id']}  •  ${bird['sex']}',
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ),
          const SizedBox(height: 20),
          _infoCard(context, [
            (tr(context, 'breed'), '${bird['breed'] ?? '—'}'),
            (tr(context, 'hatchDate'), '${bird['hatch_date'] ?? '—'}'),
            (tr(context, 'father'), father?['name'] as String? ?? '—'),
            (tr(context, 'mother'), mother?['name'] as String? ?? '—'),
            (tr(context, 'remarks'), '${bird['remarks'] ?? '—'}'),
          ]),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => Scaffold(
                  appBar: AppBar(title: Text(pedigreeTitle)),
                  body: PedigreePage(initialBirdId: id),
                ),
              ),
            ),
            icon: const Icon(Icons.account_tree_outlined),
            label: Text(tr(context, 'pedigree')),
          ),
        ],
      ),
    );
  }
}

Widget _infoCard(BuildContext context, List<(String, String)> entries) => Card(
  child: Padding(
    padding: const EdgeInsets.all(16),
    child: Column(
      children: entries
          .map(
            (entry) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 7),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 120,
                    child: Text(
                      entry.$1,
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      entry.$2,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    ),
  ),
);

class BirdFormPage extends StatefulWidget {
  const BirdFormPage({super.key, this.bird});
  final Map<String, Object?>? bird;
  @override
  State<BirdFormPage> createState() => _BirdFormPageState();
}

class _BirdFormPageState extends State<BirdFormPage> {
  final _form = GlobalKey<FormState>();
  late final TextEditingController _id;
  late final TextEditingController _name;
  late final TextEditingController _breed;
  late final TextEditingController _remarks;
  String _sex = 'Male';
  String? _fatherId;
  String? _motherId;
  String? _photoPath;
  DateTime? _hatchDate;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final bird = widget.bird;
    _id = TextEditingController(text: bird?['id'] as String?);
    _name = TextEditingController(text: bird?['name'] as String?);
    _breed = TextEditingController(text: bird?['breed'] as String?);
    _remarks = TextEditingController(text: bird?['remarks'] as String?);
    _sex = bird?['sex'] as String? ?? 'Male';
    _fatherId = bird?['father_id'] as String?;
    _motherId = bird?['mother_id'] as String?;
    _photoPath = bird?['photo_path'] as String?;
    final date = bird?['hatch_date'] as String?;
    if (date != null && date.isNotEmpty) _hatchDate = DateTime.tryParse(date);
  }

  @override
  void dispose() {
    _id.dispose();
    _name.dispose();
    _breed.dispose();
    _remarks.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    try {
      final image = await ImagePicker().pickImage(
        source: ImageSource.gallery,
        imageQuality: 82,
        maxWidth: 1400,
      );
      if (image == null || !mounted) return;
      final saved = await context.read<FarmState>().keepPhoto(image.path);
      if (mounted) setState(() => _photoPath = saved);
    } catch (error) {
      if (mounted) _message(context, 'Could not load photo: $error');
    }
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _hatchDate ?? now,
      firstDate: DateTime(1950),
      lastDate: now,
    );
    if (date != null) setState(() => _hatchDate = date);
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await context.read<FarmState>().saveBird({
        'id': _id.text.trim(),
        'name': _name.text.trim(),
        'sex': _sex,
        'breed': _breed.text.trim(),
        'hatch_date': _hatchDate == null ? null : _formatDate(_hatchDate!),
        'father_id': _fatherId,
        'mother_id': _motherId,
        'photo_path': _photoPath,
        'remarks': _remarks.text.trim(),
        'archived': widget.bird?['archived'] ?? 0,
        'created_at':
            widget.bird?['created_at'] ?? DateTime.now().toIso8601String(),
      });
      if (mounted) Navigator.pop(context);
    } catch (error) {
      if (mounted) _message(context, 'Could not save bird: $error');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final birds = context
        .watch<FarmState>()
        .birds
        .where((bird) => bird['id'] != widget.bird?['id'])
        .toList();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.bird == null
              ? tr(context, 'addBird')
              : '${tr(context, 'edit')} ${tr(context, 'birdDetails')}',
        ),
      ),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          children: [
            Center(
              child: InkWell(
                onTap: _pickPhoto,
                borderRadius: BorderRadius.circular(54),
                child: Column(
                  children: [
                    BirdAvatar(path: _photoPath, size: 92),
                    TextButton.icon(
                      onPressed: _pickPhoto,
                      icon: const Icon(Icons.photo_camera_outlined),
                      label: Text(tr(context, 'choosePhoto')),
                    ),
                  ],
                ),
              ),
            ),
            _textField(
              _id,
              tr(context, 'birdId'),
              enabled: widget.bird == null,
              required: true,
            ),
            const SizedBox(height: 12),
            _textField(_name, tr(context, 'name'), required: true),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _sex,
              decoration: InputDecoration(labelText: tr(context, 'sex')),
              items: [
                DropdownMenuItem(
                  value: 'Male',
                  child: Text(tr(context, 'male')),
                ),
                DropdownMenuItem(
                  value: 'Female',
                  child: Text(tr(context, 'female')),
                ),
              ],
              onChanged: (value) => setState(() => _sex = value ?? 'Male'),
            ),
            const SizedBox(height: 12),
            _textField(_breed, tr(context, 'breed')),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: _pickDate,
              icon: const Icon(Icons.calendar_today_outlined),
              label: Text(
                _hatchDate == null
                    ? tr(context, 'hatchDate')
                    : '${tr(context, 'hatchDate')}: ${_formatDate(_hatchDate!)}',
              ),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                alignment: Alignment.centerLeft,
              ),
            ),
            const SizedBox(height: 12),
            _birdSelector(
              tr(context, 'fatherId'),
              birds,
              _fatherId,
              (value) => setState(() => _fatherId = value),
            ),
            const SizedBox(height: 12),
            _birdSelector(
              tr(context, 'motherId'),
              birds,
              _motherId,
              (value) => setState(() => _motherId = value),
            ),
            const SizedBox(height: 12),
            _textField(_remarks, tr(context, 'remarks'), maxLines: 3),
            const SizedBox(height: 22),
            FilledButton(
              onPressed: _saving ? null : _save,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
              ),
              child: _saving
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(tr(context, 'save')),
            ),
          ],
        ),
      ),
    );
  }

  Widget _birdSelector(
    String label,
    List<Map<String, Object?>> birds,
    String? value,
    ValueChanged<String?> onChanged,
  ) {
    final validValue = birds.any((bird) => bird['id'] == value) ? value : null;
    return DropdownButtonFormField<String>(
      initialValue: validValue,
      decoration: InputDecoration(labelText: label),
      items: [
        DropdownMenuItem<String>(
          value: null,
          child: Text(tr(context, 'unknown')),
        ),
        ...birds.map(
          (bird) => DropdownMenuItem(
            value: '${bird['id']}',
            child: Text('${bird['name']}  ·  ${bird['id']}'),
          ),
        ),
      ],
      onChanged: onChanged,
    );
  }
}

TextFormField _textField(
  TextEditingController controller,
  String label, {
  bool required = false,
  bool enabled = true,
  int maxLines = 1,
  TextInputType? keyboardType,
}) => TextFormField(
  controller: controller,
  enabled: enabled,
  maxLines: maxLines,
  keyboardType: keyboardType,
  decoration: InputDecoration(labelText: label),
  validator: required
      ? (value) => value == null || value.trim().isEmpty ? 'Required' : null
      : null,
);

class AddOptionsSheet extends StatelessWidget {
  const AddOptionsSheet({super.key});
  @override
  Widget build(BuildContext context) => SafeArea(
    child: SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              tr(context, 'addRecord'),
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 12),
            for (final item in const [
              ('birds', Icons.egg_alt_outlined),
              ('breeding', Icons.favorite_border),
              ('hatches', Icons.egg_outlined),
              ('health', Icons.health_and_safety_outlined),
              ('expenses', Icons.payments_outlined),
            ])
              ListTile(
                leading: Icon(item.$2, color: farmRed),
                title: Text(
                  tr(context, item.$1 == 'birds' ? 'addBird' : item.$1),
                ),
                onTap: () => Navigator.pop(
                  context,
                  item.$1 == 'birds' ? 'birds' : item.$1,
                ),
              ),
          ],
        ),
      ),
    ),
  );
}

class MorePage extends StatelessWidget {
  const MorePage({super.key});
  @override
  Widget build(BuildContext context) {
    final state = context.watch<FarmState>();
    return ListView(
      padding: const EdgeInsets.only(bottom: 20),
      children: [
        PageHeader(
          tr(context, 'more'),
          subtitle: 'Simple records for your farm',
        ),
        for (final item in [
          ('breeding', Icons.favorite_border, state.breeding.length),
          ('hatches', Icons.egg_outlined, state.hatches.length),
          ('health', Icons.health_and_safety_outlined, state.health.length),
          ('expenses', Icons.payments_outlined, state.expenses.length),
        ])
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            child: Card(
              child: ListTile(
                leading: Icon(item.$2, color: farmRed),
                title: Text(
                  tr(context, item.$1),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('${item.$3}'),
                    const Icon(Icons.chevron_right),
                  ],
                ),
                onTap: () => _push(context, RecordsPage(type: item.$1)),
              ),
            ),
          ),
        SectionTitle(tr(context, 'settings')),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.language, color: farmRed),
                  title: Text(tr(context, 'language')),
                  subtitle: Text(
                    state.isFilipino
                        ? tr(context, 'filipino')
                        : tr(context, 'english'),
                  ),
                  trailing: TextButton(
                    onPressed: state.toggleLanguage,
                    child: Text(
                      state.isFilipino
                          ? tr(context, 'english')
                          : tr(context, 'filipino'),
                    ),
                  ),
                ),
                const Divider(height: 1, indent: 16, endIndent: 16),
                ListTile(
                  leading: const Icon(Icons.backup_outlined, color: farmRed),
                  title: Text(tr(context, 'backup')),
                  onTap: () => _runBackup(context),
                ),
                ListTile(
                  leading: const Icon(
                    Icons.settings_backup_restore,
                    color: farmRed,
                  ),
                  title: Text(tr(context, 'restoreBackup')),
                  onTap: () => _runRestore(context),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Center(
          child: Text(
            'FowlGen · Your Farm Records, Digitized.',
            style: TextStyle(color: Colors.black45),
          ),
        ),
      ],
    );
  }
}

Future<void> _runBackup(BuildContext context) async {
  try {
    final saved = await context.read<FarmState>().exportBackup();
    if (context.mounted) {
      final filipino = context.read<FarmState>().isFilipino;
      _message(
        context,
        saved
            ? (filipino ? 'Na-save ang backup.' : 'Backup saved.')
            : (filipino ? 'Kinansela ang backup.' : 'Backup cancelled.'),
      );
    }
  } catch (error) {
    if (context.mounted) _message(context, 'Backup failed: $error');
  }
}

Future<void> _runRestore(BuildContext context) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(tr(context, 'restoreBackup')),
      content: const Text(
        'Restoring replaces the records currently on this device.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: Text(tr(context, 'cancel')),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, true),
          child: Text(tr(context, 'restoreBackup')),
        ),
      ],
    ),
  );
  if (confirmed != true || !context.mounted) return;
  try {
    final restored = await context.read<FarmState>().restoreBackup();
    if (context.mounted) {
      final filipino = context.read<FarmState>().isFilipino;
      _message(
        context,
        restored
            ? (filipino ? 'Naibalik ang backup.' : 'Backup restored.')
            : (filipino
                  ? 'Kinansela ang pagpapanumbalik.'
                  : 'Restore cancelled.'),
      );
    }
  } catch (error) {
    if (context.mounted) _message(context, 'Restore failed: $error');
  }
}

class RecordsPage extends StatelessWidget {
  const RecordsPage({super.key, required this.type});
  final String type;
  @override
  Widget build(BuildContext context) {
    final state = context.watch<FarmState>();
    final records = switch (type) {
      'breeding' => state.breeding,
      'hatches' => state.hatches,
      'health' => state.health,
      _ => state.expenses,
    };
    return Scaffold(
      appBar: AppBar(
        title: Text(tr(context, type)),
        actions: [
          IconButton(
            onPressed: () => _push(context, RecordFormPage(type: type)),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: records.isEmpty
          ? EmptyHint(text: tr(context, 'noRecords'))
          : ListView.builder(
              padding: const EdgeInsets.only(top: 8, bottom: 20),
              itemCount: records.length,
              itemBuilder: (context, index) =>
                  _RecordTile(type: type, record: records[index]),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _push(context, RecordFormPage(type: type)),
        icon: const Icon(Icons.add),
        label: Text(tr(context, 'addRecord')),
      ),
    );
  }
}

class _RecordTile extends StatelessWidget {
  const _RecordTile({required this.type, required this.record});
  final String type;
  final Map<String, Object?> record;

  String _title(BuildContext context, FarmState state) {
    switch (type) {
      case 'breeding':
        return '${state.bird(record['cock_id'] as String?)?['name'] ?? record['cock_id']} × '
            '${state.bird(record['hen_id'] as String?)?['name'] ?? record['hen_id']}';
      case 'hatches':
        return '${record['chick_count']} ${tr(context, 'chickCount').toLowerCase()}';
      case 'health':
        return state.bird(record['bird_id'] as String?)?['name'] as String? ??
            '${record['bird_id']}';
      default:
        return '${record['description']}';
    }
  }

  String _subtitle(BuildContext context) {
    final date =
        record['pairing_date'] ??
        record['hatch_date'] ??
        record['record_date'] ??
        '';
    if (type == 'expenses') {
      return '₱${record['amount']}  •  ${record['category'] ?? ''}  •  $date';
    }
    if (type == 'hatches') {
      return '${record['egg_count']} ${tr(context, 'eggCount').toLowerCase()}  •  $date';
    }
    return '$date  •  ${record['notes'] ?? record['observation'] ?? ''}';
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<FarmState>();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Card(
        child: ListTile(
          title: Text(
            _title(context, state),
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
          subtitle: Text(
            _subtitle(context),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: PopupMenuButton<String>(
            onSelected: (value) async {
              if (value == 'edit') {
                _push(context, RecordFormPage(type: type, record: record));
              } else {
                final yes = await showDialog<bool>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Delete record?'),
                    content: const Text('This record will be removed.'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context, false),
                        child: Text(tr(context, 'cancel')),
                      ),
                      FilledButton(
                        onPressed: () => Navigator.pop(context, true),
                        child: const Text('Delete'),
                      ),
                    ],
                  ),
                );
                if (yes == true && context.mounted) {
                  try {
                    await context.read<FarmState>().delete(type, record['id']!);
                  } catch (error) {
                    if (context.mounted) {
                      _message(context, 'Could not delete record: $error');
                    }
                  }
                }
              }
            },
            itemBuilder: (_) => [
              PopupMenuItem(value: 'edit', child: Text(tr(context, 'edit'))),
              const PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        ),
      ),
    );
  }
}

class RecordFormPage extends StatefulWidget {
  const RecordFormPage({super.key, required this.type, this.record});
  final String type;
  final Map<String, Object?>? record;
  @override
  State<RecordFormPage> createState() => _RecordFormPageState();
}

class _RecordFormPageState extends State<RecordFormPage> {
  final _form = GlobalKey<FormState>();
  final Map<String, TextEditingController> _controllers = {};
  DateTime _date = DateTime.now();
  String? _birdId;
  String? _cockId;
  String? _henId;
  int? _breedingId;
  bool _saving = false;

  TextEditingController _controller(String key) {
    return _controllers.putIfAbsent(
      key,
      () => TextEditingController(text: '${widget.record?[key] ?? ''}'),
    );
  }

  @override
  void initState() {
    super.initState();
    final record = widget.record;
    final dateValue =
        record?['pairing_date'] ??
        record?['hatch_date'] ??
        record?['record_date'];
    if (dateValue is String && dateValue.isNotEmpty) {
      _date = DateTime.tryParse(dateValue) ?? DateTime.now();
    }
    _birdId = record?['bird_id'] as String?;
    _cockId = record?['cock_id'] as String?;
    _henId = record?['hen_id'] as String?;
    _breedingId = record?['breeding_id'] as int?;
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  Future<void> _pickDate() async {
    final result = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(1950),
      lastDate: DateTime(2100),
    );
    if (result != null) setState(() => _date = result);
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _saving = true);
    final values = <String, Object?>{};
    switch (widget.type) {
      case 'breeding':
        if (_cockId == null || _henId == null) {
          _message(context, 'Select both a cock and a hen.');
          setState(() => _saving = false);
          return;
        }
        values.addAll({
          'cock_id': _cockId,
          'hen_id': _henId,
          'pairing_date': _formatDate(_date),
          'notes': _controller('notes').text.trim(),
        });
      case 'hatches':
        final eggs = int.tryParse(_controller('egg_count').text);
        final chicks = int.tryParse(_controller('chick_count').text);
        if (eggs == null || chicks == null || chicks > eggs) {
          _message(context, 'Enter valid counts; chicks cannot exceed eggs.');
          setState(() => _saving = false);
          return;
        }
        values.addAll({
          'breeding_id': _breedingId,
          'egg_count': eggs,
          'hatch_date': _formatDate(_date),
          'chick_count': chicks,
          'notes': _controller('notes').text.trim(),
        });
      case 'health':
        if (_birdId == null) {
          _message(context, 'Select a bird.');
          setState(() => _saving = false);
          return;
        }
        values.addAll({
          'bird_id': _birdId,
          'record_date': _formatDate(_date),
          'observation': _controller('observation').text.trim(),
          'vaccination': _controller('vaccination').text.trim(),
          'notes': _controller('notes').text.trim(),
        });
      default:
        final amount = double.tryParse(_controller('amount').text);
        if (amount == null || amount < 0) {
          _message(context, 'Enter a valid expense amount.');
          setState(() => _saving = false);
          return;
        }
        values.addAll({
          'description': _controller('description').text.trim(),
          'category': _controller('category').text.trim(),
          'amount': amount,
          'record_date': _formatDate(_date),
          'notes': _controller('notes').text.trim(),
        });
    }
    try {
      await context.read<FarmState>().saveRecord(
        widget.type,
        values,
        id: widget.record?['id'] as int?,
      );
      if (mounted) Navigator.pop(context);
    } catch (error) {
      if (mounted) _message(context, 'Could not save record: $error');
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(
        '${widget.record == null ? tr(context, 'addRecord') : tr(context, 'edit')} · ${tr(context, widget.type)}',
      ),
    ),
    body: Form(
      key: _form,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          if (widget.type == 'breeding') ..._breedingFields(),
          if (widget.type == 'hatches') ..._hatchFields(),
          if (widget.type == 'health') ..._healthFields(),
          if (widget.type == 'expenses') ..._expenseFields(),
          const SizedBox(height: 22),
          FilledButton(
            onPressed: _saving ? null : _save,
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
            ),
            child: _saving
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(tr(context, 'save')),
          ),
        ],
      ),
    ),
  );

  List<Widget> _breedingFields() {
    final birds = context
        .watch<FarmState>()
        .birds
        .where((bird) => bird['archived'] != 1)
        .toList();
    return [
      _birdDropdown(tr(context, 'cock'), birds, _cockId, (value) {
        setState(() => _cockId = value);
      }, sex: 'Male'),
      const SizedBox(height: 12),
      _birdDropdown(tr(context, 'hen'), birds, _henId, (value) {
        setState(() => _henId = value);
      }, sex: 'Female'),
      const SizedBox(height: 12),
      _dateButton(tr(context, 'pairingDate')),
      const SizedBox(height: 12),
      _field('notes', tr(context, 'notes'), maxLines: 3),
    ];
  }

  List<Widget> _hatchFields() {
    final state = context.watch<FarmState>();
    return [
      DropdownButtonFormField<int?>(
        initialValue:
            state.breeding.any((record) => record['id'] == _breedingId)
            ? _breedingId
            : null,
        decoration: InputDecoration(labelText: tr(context, 'breedingRecord')),
        items: [
          DropdownMenuItem<int?>(
            value: null,
            child: Text(tr(context, 'unknown')),
          ),
          ...state.breeding.map(
            (record) => DropdownMenuItem(
              value: record['id'] as int,
              child: Text(
                '${state.bird(record['cock_id'] as String?)?['name'] ?? record['cock_id']} × ${state.bird(record['hen_id'] as String?)?['name'] ?? record['hen_id']}  ·  ${record['pairing_date']}',
              ),
            ),
          ),
        ],
        onChanged: (value) => setState(() => _breedingId = value),
      ),
      const SizedBox(height: 12),
      _field(
        'egg_count',
        tr(context, 'eggCount'),
        keyboardType: TextInputType.number,
        required: true,
      ),
      const SizedBox(height: 12),
      _field(
        'chick_count',
        tr(context, 'chickCount'),
        keyboardType: TextInputType.number,
        required: true,
      ),
      const SizedBox(height: 12),
      _dateButton(tr(context, 'hatchDate')),
      const SizedBox(height: 12),
      _field('notes', tr(context, 'notes'), maxLines: 3),
    ];
  }

  List<Widget> _healthFields() {
    final birds = context
        .watch<FarmState>()
        .birds
        .where((bird) => bird['archived'] != 1)
        .toList();
    return [
      _birdDropdown(
        tr(context, 'selectBird'),
        birds,
        _birdId,
        (value) => setState(() => _birdId = value),
      ),
      const SizedBox(height: 12),
      _dateButton(tr(context, 'date')),
      const SizedBox(height: 12),
      _field('observation', tr(context, 'observation'), maxLines: 2),
      const SizedBox(height: 12),
      _field('vaccination', tr(context, 'vaccination')),
      const SizedBox(height: 12),
      _field('notes', tr(context, 'notes'), maxLines: 3),
    ];
  }

  List<Widget> _expenseFields() => [
    _field('description', tr(context, 'description'), required: true),
    const SizedBox(height: 12),
    _field('category', tr(context, 'category')),
    const SizedBox(height: 12),
    _field(
      'amount',
      tr(context, 'amount'),
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      required: true,
    ),
    const SizedBox(height: 12),
    _dateButton(tr(context, 'date')),
    const SizedBox(height: 12),
    _field('notes', tr(context, 'notes'), maxLines: 3),
  ];

  Widget _field(
    String key,
    String label, {
    int maxLines = 1,
    bool required = false,
    TextInputType? keyboardType,
  }) => TextFormField(
    controller: _controller(key),
    maxLines: maxLines,
    keyboardType: keyboardType,
    decoration: InputDecoration(labelText: label),
    validator: required
        ? (value) => value == null || value.trim().isEmpty ? 'Required' : null
        : null,
  );

  Widget _dateButton(String label) => OutlinedButton.icon(
    onPressed: _pickDate,
    icon: const Icon(Icons.calendar_today_outlined),
    label: Text('$label: ${_formatDate(_date)}'),
    style: OutlinedButton.styleFrom(
      minimumSize: const Size.fromHeight(50),
      alignment: Alignment.centerLeft,
    ),
  );

  Widget _birdDropdown(
    String label,
    List<Map<String, Object?>> birds,
    String? value,
    ValueChanged<String?> onChanged, {
    String? sex,
  }) {
    final candidates = birds
        .where((bird) => sex == null || bird['sex'] == sex)
        .toList();
    return DropdownButtonFormField<String>(
      initialValue: candidates.any((bird) => bird['id'] == value)
          ? value
          : null,
      decoration: InputDecoration(labelText: label),
      items: candidates
          .map(
            (bird) => DropdownMenuItem(
              value: '${bird['id']}',
              child: Text('${bird['name']}  ·  ${bird['id']}'),
            ),
          )
          .toList(),
      onChanged: onChanged,
    );
  }
}

String _formatDate(DateTime date) => DateFormat('yyyy-MM-dd').format(date);

class EmptyHint extends StatelessWidget {
  const EmptyHint({super.key, this.text});
  final String? text;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.all(28),
    child: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.menu_book_outlined, size: 42, color: farmRed),
          const SizedBox(height: 10),
          Text(
            text ?? tr(context, 'noRecords'),
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey.shade700),
          ),
        ],
      ),
    ),
  );
}

void _message(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}
