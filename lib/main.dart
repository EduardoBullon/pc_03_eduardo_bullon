import 'package:flutter/cupertino.dart';

void main() {
  runApp(const TaskManagerApp());
}

class TaskManagerApp extends StatelessWidget {
  const TaskManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoApp(
      title: 'Gestor de Tareas',
      debugShowCheckedModeBanner: false,
      theme: const CupertinoThemeData(
        brightness: Brightness.light,
        primaryColor: CupertinoColors.activeBlue,
        scaffoldBackgroundColor: Color(0xFFF2F2F7),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const EntryScreen(),
        '/register': (context) => const RegisterScreen(),
        '/home': (context) => const HomeScreen(),
        '/menu': (context) => const MenuScreen(),
        '/tasks': (context) => const TasksScreen(),
      },
    );
  }
}

class EntryScreen extends StatelessWidget {
  const EntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(32.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(16)),
                color: CupertinoColors.white,
                boxShadow: [
                  BoxShadow(
                    color: CupertinoColors.systemGrey.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(40.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: CupertinoColors.systemBlue,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Icon(
                      CupertinoIcons.checkmark_alt_circle_fill,
                      color: CupertinoColors.white,
                      size: 56,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Gestor de Tareas',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w700,
                      letterSpacing: -0.5,
                      color: CupertinoColors.black,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Organiza tu día de manera inteligente\ny mantén el control de tus objetivos',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: CupertinoColors.secondaryLabel,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: double.infinity,
                    child: CupertinoButton.filled(
                      borderRadius: BorderRadius.circular(12),
                      onPressed: () => Navigator.pushNamed(context, '/menu'),
                      child: const Text(
                        'Entrar',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: CupertinoColors.systemGrey6,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              CupertinoIcons.lock_shield_fill,
                              size: 14,
                              color: CupertinoColors.secondaryLabel,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Seguro',
                              style: TextStyle(
                                fontSize: 12,
                                color: CupertinoColors.secondaryLabel,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: CupertinoColors.systemGrey6,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              CupertinoIcons.bolt_fill,
                              size: 14,
                              color: CupertinoColors.secondaryLabel,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Rápido',
                              style: TextStyle(
                                fontSize: 12,
                                color: CupertinoColors.secondaryLabel,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Hecho por Eduardo Bullón',
                    style: TextStyle(
                      color: CupertinoColors.tertiaryLabel,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _occupationController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _occupationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        backgroundColor: CupertinoColors.systemBackground,
        border: null,
        leading: CupertinoNavigationBarBackButton(
          onPressed: () => Navigator.pop(context),
        ),
        middle: const Text('Registro de Usuario'),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            const SizedBox(height: 20),
            Center(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: CupertinoColors.systemBlue,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  CupertinoIcons.person_add_solid,
                  color: CupertinoColors.white,
                  size: 40,
                ),
              ),
            ),
            const SizedBox(height: 32),
            CupertinoListSection.insetGrouped(
              header: const Text('INFORMACIÓN PERSONAL'),
              children: [
                CupertinoListTile(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  leading: const Icon(
                    CupertinoIcons.person_circle,
                    color: CupertinoColors.systemBlue,
                  ),
                  title: CupertinoTextField(
                    controller: _nameController,
                    placeholder: 'Nombre',
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: null,
                  ),
                ),
                CupertinoListTile(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  leading: const Icon(
                    CupertinoIcons.briefcase_fill,
                    color: CupertinoColors.systemBlue,
                  ),
                  title: CupertinoTextField(
                    controller: _occupationController,
                    placeholder: 'Ocupación',
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    decoration: null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: CupertinoButton.filled(
                borderRadius: BorderRadius.circular(12),
                onPressed: () {
                  Navigator.pushReplacementNamed(
                    context,
                    '/menu',
                    arguments: {
                      'name': _nameController.text.trim(),
                      'occupation': _occupationController.text.trim(),
                    },
                  );
                },
                child: const Text(
                  'Continuar',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String? _name;
  String? _occupation;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Map) {
      final n = args['name'] as String?;
      final o = args['occupation'] as String?;
      if (n != null || o != null) {
        setState(() {
          _name = n;
          _occupation = o;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        backgroundColor: CupertinoColors.systemBackground,
        border: null,
        leading: CupertinoNavigationBarBackButton(
          onPressed: () => Navigator.pop(context),
        ),
        middle: const Text('MENÚ'),
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            if (_name != null || _occupation != null) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: CupertinoColors.systemBackground,
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemBlue,
                        borderRadius: BorderRadius.circular(25),
                      ),
                      child: Center(
                        child: Text(
                          _name != null && _name!.isNotEmpty
                              ? _name![0].toUpperCase()
                              : '?',
                          style: const TextStyle(
                            color: CupertinoColors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _name ?? '',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            _occupation ?? '',
                            style: const TextStyle(
                              fontSize: 15,
                              color: CupertinoColors.secondaryLabel,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ] else
              const SizedBox(height: 24),
            CupertinoListSection.insetGrouped(
              header: const Text('OPCIONES'),
              children: [
                CupertinoListTile(
                  leading: const Icon(
                    CupertinoIcons.home,
                    color: CupertinoColors.systemBlue,
                  ),
                  title: const Text('Home'),
                  subtitle: const Text('Ver listas de tareas'),
                  trailing: const CupertinoListTileChevron(),
                  onTap: () => Navigator.pushNamed(context, '/home'),
                ),
                CupertinoListTile(
                  leading: const Icon(
                    CupertinoIcons.person_circle,
                    color: CupertinoColors.systemBlue,
                  ),
                  title: const Text('Profile'),
                  subtitle: const Text('Gestionar perfil'),
                  trailing: const CupertinoListTileChevron(),
                  onTap: () => Navigator.pushNamed(context, '/register'),
                ),
                CupertinoListTile(
                  leading: const Icon(
                    CupertinoIcons.list_bullet,
                    color: CupertinoColors.systemBlue,
                  ),
                  title: const Text('Tareas'),
                  subtitle: const Text('Administrar tareas'),
                  trailing: const CupertinoListTileChevron(),
                  onTap: () => Navigator.pushNamed(context, '/tasks'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class TasksScreen extends StatefulWidget {
  const TasksScreen({super.key});

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  String _filter = 'Normal';

  final List<Map<String, String>> _tasks = [
    {
      'title': 'Proyecto Final Universidad',
      'priority': 'Alta',
      'category': 'Universidad',
    },
    {
      'title': 'Estudiar para Examen',
      'priority': 'Alta',
      'category': 'Universidad',
    },
    {
      'title': 'Entregar Tarea de Matemáticas',
      'priority': 'Baja',
      'category': 'Universidad',
    },
    {'title': 'Reunión con Cliente', 'priority': 'Alta', 'category': 'Trabajo'},
    {
      'title': 'Presentación Empresa',
      'priority': 'Alta',
      'category': 'Trabajo',
    },
    {'title': 'Revisar Reportes', 'priority': 'Baja', 'category': 'Trabajo'},
    {
      'title': 'Organizar Escritorio',
      'priority': 'Baja',
      'category': 'Personal',
    },
    {'title': 'Leer Documentación', 'priority': 'Baja', 'category': 'Personal'},
    {'title': 'Actualizar CV', 'priority': 'Baja', 'category': 'Personal'},
    {'title': 'Hacer Ejercicio', 'priority': 'Alta', 'category': 'Personal'},
  ];

  List<Map<String, String>> get _filteredTasks {
    if (_filter == 'Normal') return _tasks;
    return _tasks.where((t) => t['priority'] == _filter).toList();
  }

  void _showFilterPicker(BuildContext context) {
    showCupertinoModalPopup<void>(
      context: context,
      builder: (BuildContext context) => Container(
        height: 250,
        padding: const EdgeInsets.only(top: 6.0),
        margin: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        color: CupertinoColors.systemBackground.resolveFrom(context),
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CupertinoButton(
                      child: const Text('Cancelar'),
                      onPressed: () => Navigator.pop(context),
                    ),
                    CupertinoButton(
                      child: const Text('Listo'),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: CupertinoPicker(
                  magnification: 1.22,
                  squeeze: 1.2,
                  useMagnifier: true,
                  itemExtent: 32.0,
                  onSelectedItemChanged: (index) {
                    setState(() {
                      _filter = ['Normal', 'Alta', 'Baja'][index];
                    });
                  },
                  children: const [
                    Center(child: Text('Normal')),
                    Center(child: Text('Alta')),
                    Center(child: Text('Baja')),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        backgroundColor: CupertinoColors.systemBackground,
        border: null,
        leading: CupertinoNavigationBarBackButton(
          onPressed: () => Navigator.pop(context),
        ),
        middle: const Text('Registro de Tareas'),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () => _showFilterPicker(context),
          child: const Icon(
            CupertinoIcons.slider_horizontal_3,
            color: CupertinoColors.activeBlue,
          ),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: CupertinoColors.systemBackground,
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
              child: Row(
                children: [
                  const Icon(
                    CupertinoIcons.line_horizontal_3_decrease,
                    color: CupertinoColors.systemBlue,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  const Text(
                    'Filtrar por:',
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => _showFilterPicker(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: CupertinoColors.systemBlue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          Text(
                            _filter,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              color: CupertinoColors.activeBlue,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(
                            CupertinoIcons.chevron_down,
                            size: 14,
                            color: CupertinoColors.activeBlue,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: _filteredTasks.length,
                itemBuilder: (context, index) {
                  final task = _filteredTasks[index];
                  final priority = task['priority'] ?? '';
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: CupertinoColors.white,
                      borderRadius: const BorderRadius.all(Radius.circular(12)),
                      boxShadow: [
                        BoxShadow(
                          color: CupertinoColors.systemGrey.withOpacity(0.1),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ],
                    ),
                    child: CupertinoListTile(
                      padding: const EdgeInsets.all(16),
                      leading: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: CupertinoColors.systemBlue,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(
                          CupertinoIcons.doc_text_fill,
                          color: CupertinoColors.white,
                          size: 20,
                        ),
                      ),
                      title: Text(
                        task['title'] ?? '',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      trailing: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: priority == 'Alta'
                              ? CupertinoColors.systemRed.withOpacity(0.15)
                              : CupertinoColors.systemGrey5,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          priority,
                          style: TextStyle(
                            color: priority == 'Alta'
                                ? CupertinoColors.systemRed
                                : CupertinoColors.secondaryLabel,
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      onTap: () {},
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        backgroundColor: CupertinoColors.white,
        border: const Border(
          bottom: BorderSide(color: Color(0xFFD1D1D6), width: 0.5),
        ),
        leading: CupertinoNavigationBarBackButton(
          color: CupertinoColors.activeBlue,
          onPressed: () => Navigator.pop(context),
        ),
        middle: const Text(
          'Home',
          style: TextStyle(color: CupertinoColors.black),
        ),
      ),
      child: const SafeArea(child: ListsWithCards()),
    );
  }
}

class ListsWithCards extends StatelessWidget {
  const ListsWithCards({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> listsData = [
      {
        'title': 'Universidad',
        'icon': CupertinoIcons.book_fill,
        'color': CupertinoColors.systemBlue,
        'tasks': [
          'Proyecto Final Universidad',
          'Estudiar para Examen',
          'Entregar Tarea de Matemáticas',
        ],
      },
      {
        'title': 'Trabajo',
        'icon': CupertinoIcons.briefcase_fill,
        'color': CupertinoColors.systemGreen,
        'tasks': [
          'Reunión con Cliente',
          'Presentación Empresa',
          'Revisar Reportes',
        ],
      },
      {
        'title': 'Personal',
        'icon': CupertinoIcons.person_fill,
        'color': CupertinoColors.systemPurple,
        'tasks': [
          'Organizar Escritorio',
          'Leer Documentación',
          'Actualizar CV',
          'Hacer Ejercicio',
        ],
      },
    ];

    return ListView.builder(
      padding: const EdgeInsets.all(16.0),
      itemCount: listsData.length,
      itemBuilder: (context, index) {
        return CardList(listData: listsData[index]);
      },
    );
  }
}

class CardList extends StatelessWidget {
  final Map<String, dynamic> listData;

  const CardList({required this.listData, super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = listData['tasks'] as List<String>;
    final title = listData['title'] as String;
    final icon = listData['icon'] as IconData;
    final color = listData['color'] as Color;

    return Container(
      margin: const EdgeInsets.only(bottom: 16.0),
      decoration: BoxDecoration(
        color: CupertinoColors.white,
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        boxShadow: [
          BoxShadow(
            color: CupertinoColors.systemGrey.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Icon(icon, color: CupertinoColors.white, size: 24),
                const SizedBox(width: 12),
                Text(
                  'Lista: $title',
                  style: const TextStyle(
                    color: CupertinoColors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: CupertinoColors.white.withOpacity(0.25),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '${tasks.length}',
                    style: const TextStyle(
                      color: CupertinoColors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
          ListView.separated(
            padding: const EdgeInsets.all(8),
            itemCount: tasks.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder: (context, index) => const SizedBox(height: 4),
            itemBuilder: (context, index) {
              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F2F7),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        tasks[index],
                        style: const TextStyle(fontSize: 15),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
