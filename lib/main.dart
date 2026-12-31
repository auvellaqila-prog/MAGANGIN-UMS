import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MAGANGIN',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFEFF4FD),
        textTheme: ThemeData.light().textTheme.apply(
          bodyColor: const Color(0xFF111A3A),
          displayColor: const Color(0xFF111A3A),
        ),
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _selectedRole;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    final username = _usernameController.text.trim().toLowerCase();
    final password = _passwordController.text;

    if (username == 'nadia@gmail.com' &&
        password == '12345678' &&
        _selectedRole == 'Mahasiswa') {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const MagangInHome()),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Username, password, atau role tidak cocok.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 900;
          final loginPanel = Align(
            alignment: isWide ? Alignment.centerRight : Alignment.center,
            child: Container(
              width: isWide ? 420 : 360,
              margin: EdgeInsets.all(isWide ? 48 : 20),
              padding: const EdgeInsets.all(28),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x22000000),
                    blurRadius: 24,
                    offset: Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'MAGANGIN',
                    style: TextStyle(
                      color: Color(0xFF172554),
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Selamat datang di MAGANGIN',
                    style: TextStyle(
                      color: Color(0xFF172554),
                      fontSize: 26,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextField(
                    key: const Key('login_username'),
                    controller: _usernameController,
                    decoration: const InputDecoration(
                      labelText: 'Username',
                      hintText: 'nama@gmail.com',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    key: const Key('login_password'),
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      hintText: 'Masukkan password angka',
                      border: const OutlineInputBorder(),
                      suffixIcon: IconButton(
                        tooltip: _obscurePassword
                            ? 'Tampilkan password'
                            : 'Sembunyikan password',
                        onPressed: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),
                      ),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    key: const Key('login_role'),
                    initialValue: _selectedRole,
                    decoration: const InputDecoration(
                      labelText: 'Role user',
                      border: OutlineInputBorder(),
                    ),
                    items:
                        const [
                              'Admin',
                              'Kaprodi',
                              'Mahasiswa',
                              'Doslap',
                              'Dospem',
                            ]
                            .map(
                              (role) => DropdownMenuItem(
                                value: role,
                                child: Text(role),
                              ),
                            )
                            .toList(),
                    onChanged: (value) => setState(() => _selectedRole = value),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: FilledButton(
                      key: const Key('login_submit'),
                      onPressed: _login,
                      child: const Text('Masuk'),
                    ),
                  ),
                ],
              ),
            ),
          );

          return Stack(
            children: [
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFEDF4FF), Color(0xFFCADAFF)],
                  ),
                ),
              ),
              if (isWide)
                Positioned(
                  left: 48,
                  top: 0,
                  bottom: 0,
                  child: SizedBox(
                    width: constraints.maxWidth - 520,
                    child: const Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'MAGANGIN UMS',
                            style: TextStyle(
                              color: Color(0xFF172554),
                              fontSize: 38,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Sistem Pengelolaan Magang Universitas Muhammadiyah Surakarta',
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              loginPanel,
            ],
          );
        },
      ),
    );
  }
}

class MagangInHome extends StatefulWidget {
  const MagangInHome({super.key});

  @override
  State<MagangInHome> createState() => _MagangInHomeState();
}

class _MagangInHomeState extends State<MagangInHome> {
  String _selectedMenu = 'Dashboard';
  bool _showDetails = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 900;
          return Stack(
            children: [
              if (isWide)
                Row(
                  children: [
                    SizedBox(
                      width: 194,
                      child: _Sidebar(
                        selectedMenu: _selectedMenu,
                        onSelect: _selectMenu,
                      ),
                    ),
                    Expanded(child: _buildWorkspace()),
                  ],
                )
              else
                Column(
                  children: [
                    _CompactHeader(
                      selectedMenu: _selectedMenu,
                      onMenuSelected: _selectMenu,
                      onOpenMenu: _showMenuSheet,
                    ),
                    Expanded(child: _buildWorkspace()),
                  ],
                ),
              if (_showDetails)
                ModalBarrier(
                  dismissible: false,
                  color: const Color(0xFF1E2944).withValues(alpha: 0.62),
                ),
              if (_showDetails)
                Center(
                  child: _InternshipDetailsModal(
                    onClose: () => setState(() => _showDetails = false),
                    onApply: () {
                      setState(() => _showDetails = false);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Lamaran magang berhasil diajukan'),
                        ),
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  void _selectMenu(String menu) {
    setState(() {
      _selectedMenu = menu;
      _showDetails = false;
    });
  }

  void _openOpportunityDetails() {
    setState(() => _showDetails = true);
  }

  void _showMenuSheet() {
    showModalBottomSheet<void>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: _Sidebar.menuItems
              .map(
                (item) => ListTile(
                  leading: Icon(item.$2),
                  title: Text(item.$1),
                  selected: item.$1 == _selectedMenu,
                  onTap: () {
                    Navigator.pop(context);
                    _selectMenu(item.$1);
                  },
                ),
              )
              .toList(),
        ),
      ),
    );
  }

  Widget _buildWorkspace() {
    return Column(
      children: [
        _PageHeader(selectedMenu: _selectedMenu),
        Expanded(
          child: _selectedMenu == 'Dashboard'
              ? const _DashboardPage()
              : _selectedMenu == 'Pengajuan Saya'
              ? const _ApplicationPage()
              : _selectedMenu == 'Peluang Magang'
              ? _OpportunitiesPage(onOpenDetails: _openOpportunityDetails)
              : _selectedMenu == 'Logbook'
              ? const _LogbookPage()
              : _selectedMenu == 'Konsultasi'
              ? const _ConsultationPage()
              : Center(
                  child: Text(
                    _selectedMenu,
                    style: const TextStyle(
                      color: _navy,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}

const _navy = Color(0xFF0D1738);
const _blue = Color(0xFF1747E8);
const _muted = Color(0xFF58627C);
const _line = Color(0xFFDCE2F0);

class _Sidebar extends StatelessWidget {
  const _Sidebar({required this.selectedMenu, required this.onSelect});

  final String selectedMenu;
  final ValueChanged<String> onSelect;

  static const menuItems = <(String, IconData)>[
    ('Dashboard', Icons.home_outlined),
    ('Peluang Magang', Icons.work_outline_rounded),
    ('Pengajuan Saya', Icons.description_outlined),
    ('Logbook', Icons.menu_book_outlined),
    ('Konsultasi', Icons.chat_bubble_outline_rounded),
    ('Laporan & Nilai', Icons.insert_drive_file_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: _navy,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(19, 17, 12, 17),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MAGANGIN',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    letterSpacing: .2,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Sistem Pengelolaan Magang UMS',
                  style: TextStyle(color: Color(0xFF9AA7C8), fontSize: 10),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFF24304F)),
          const Padding(
            padding: EdgeInsets.fromLTRB(19, 18, 12, 8),
            child: Text(
              'MENU UTAMA',
              style: TextStyle(
                color: Color(0xFF9AA7C8),
                fontSize: 10,
                fontWeight: FontWeight.w700,
                letterSpacing: .6,
              ),
            ),
          ),
          ...menuItems.map(
            (item) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2),
              child: _SidebarItem(
                title: item.$1,
                icon: item.$2,
                selected: selectedMenu == item.$1,
                onTap: () => onSelect(item.$1),
              ),
            ),
          ),
          const Spacer(),
          Container(
            margin: const EdgeInsets.fromLTRB(13, 0, 13, 10),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF1C294A),
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Row(
              children: [
                CircleAvatar(
                  radius: 14,
                  backgroundColor: Color(0xFF50649C),
                  child: Icon(Icons.person, color: Colors.white, size: 18),
                ),
                SizedBox(width: 9),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tiara Amelia',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      'Mahasiswa',
                      style: TextStyle(color: Color(0xFF9AA7C8), fontSize: 10),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(13, 0, 13, 17),
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.power_settings_new, size: 15),
              label: const Text('Keluar'),
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFFDDE4F5),
                side: const BorderSide(color: Color(0xFF344263)),
                minimumSize: const Size.fromHeight(34),
                textStyle: const TextStyle(fontSize: 11),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SidebarItem extends StatelessWidget {
  const _SidebarItem({
    required this.title,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? _blue : Colors.transparent,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          child: Row(
            children: [
              Icon(icon, size: 15, color: Colors.white),
              const SizedBox(width: 9),
              Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CompactHeader extends StatelessWidget {
  const _CompactHeader({
    required this.selectedMenu,
    required this.onMenuSelected,
    required this.onOpenMenu,
  });

  final String selectedMenu;
  final ValueChanged<String> onMenuSelected;
  final VoidCallback onOpenMenu;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: Row(
        children: [
          IconButton(
            onPressed: onOpenMenu,
            icon: const Icon(Icons.menu),
            color: _navy,
          ),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MAGANGIN',
                  style: TextStyle(
                    color: _navy,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'Sistem Pengelolaan Magang UMS',
                  style: TextStyle(color: _muted, fontSize: 9),
                ),
              ],
            ),
          ),
          PopupMenuButton<String>(
            initialValue: selectedMenu,
            onSelected: onMenuSelected,
            itemBuilder: (context) => _Sidebar.menuItems
                .map(
                  (item) => PopupMenuItem(value: item.$1, child: Text(item.$1)),
                )
                .toList(),
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
    );
  }
}

class _PageHeader extends StatelessWidget {
  const _PageHeader({required this.selectedMenu});

  final String selectedMenu;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(19, 10, 23, 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFE7EAF2))),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  selectedMenu,
                  style: const TextStyle(
                    color: _navy,
                    fontSize: 20,
                    height: 1.15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  selectedMenu == 'Pengajuan Saya'
                      ? 'Ajukan tempat dan rencana kegiatan magang untuk diverifikasi Kaprodi.'
                      : selectedMenu == 'Peluang Magang'
                      ? 'Temukan kesempatan magang yang sesuai dengan minat dan bidangmu.'
                      : selectedMenu == 'Konsultasi'
                      ? 'Simpan topik dan hasil konsultasi dengan dosen pembimbing.'
                      : selectedMenu == 'Dashboard'
                      ? 'Kelola informasi peluang, pengajuan, dan periode magang.'
                      : 'Sistem Pengelolaan Magang UMS',
                  style: const TextStyle(color: _muted, fontSize: 12),
                ),
              ],
            ),
          ),
          if (MediaQuery.sizeOf(context).width > 650)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: const Color(0xFFE9EDFF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'UMS PENGELOLAAN MAGANG',
                style: TextStyle(
                  color: _blue,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _DashboardPage extends StatefulWidget {
  const _DashboardPage();

  @override
  State<_DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<_DashboardPage> {
  int _selectedCard = 0;

  @override
  Widget build(BuildContext context) {
    final cards = [
      (
        title: 'Peluang Aktif',
        value: '6',
        description: 'Peluang magang yang sedang terbuka',
        icon: Icons.work_outline_rounded,
      ),
      (
        title: 'Pengajuan Masuk',
        value: '12',
        description: 'Pengajuan mahasiswa yang perlu ditinjau',
        icon: Icons.description_outlined,
      ),
      (
        title: 'Periode Berjalan',
        value: '2026/2027',
        description: 'Periode magang yang sedang aktif',
        icon: Icons.calendar_month_outlined,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final twoColumns = constraints.maxWidth >= 760;
        final cardWidth = twoColumns
            ? (constraints.maxWidth - 32) / 3
            : (constraints.maxWidth - 16) / 2;

        return SingleChildScrollView(
          padding: EdgeInsets.fromLTRB(
            constraints.maxWidth >= 760 ? 20 : 12,
            16,
            constraints.maxWidth >= 760 ? 20 : 12,
            24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: List.generate(cards.length, (index) {
                  final card = cards[index];
                  final isSelected = _selectedCard == index;
                  return SizedBox(
                    width: constraints.maxWidth < 560
                        ? constraints.maxWidth -
                              (constraints.maxWidth >= 760 ? 40 : 24)
                        : cardWidth,
                    child: Material(
                      color: isSelected
                          ? const Color(0xFFEFF4FF)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () => setState(() => _selectedCard = index),
                        child: Container(
                          constraints: const BoxConstraints(minHeight: 128),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: isSelected
                                  ? const Color(0xFF6D91F3)
                                  : _line,
                              width: isSelected ? 1.5 : 1,
                            ),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      card.title,
                                      style: const TextStyle(
                                        color: _muted,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    FittedBox(
                                      fit: BoxFit.scaleDown,
                                      alignment: Alignment.centerLeft,
                                      child: Text(
                                        card.value,
                                        style: const TextStyle(
                                          color: _navy,
                                          fontSize: 24,
                                          height: 1,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                    Text(
                                      card.description,
                                      style: const TextStyle(
                                        color: _muted,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Icon(
                                card.icon,
                                size: 19,
                                color: isSelected
                                    ? _blue
                                    : const Color(0xFF9AA5BD),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 16),
              _dashboardSummary(),
            ],
          ),
        );
      },
    );
  }

  Widget _dashboardSummary() {
    if (_selectedCard == 0) {
      return _SummaryTable(
        title: 'Ringkasan peluang magang',
        description: 'Daftar perusahaan dan bidang magang yang saat ini menerima mahasiswa.',
        columns: const ['Nama perusahaan', 'Bidang', 'Kuota', 'Status'],
        rows: const [
          ['PT Nusantara Digital', 'Pengembangan website', '4', 'Aktif'],
          ['PT Data Cerdas', 'Pengolahan data', '3', 'Aktif'],
          ['Studio Kreatif UMS', 'UI/UX aplikasi', '3', 'Aktif'],
        ],
      );
    }

    if (_selectedCard == 1) {
      return _SummaryTable(
        title: 'Ringkasan pengajuan masuk',
        description: 'Daftar pengajuan magang mahasiswa beserta posisi dan status peninjauan.',
        columns: const [
          'Nama mahasiswa',
          'Tempat/bidang',
          'Pengajuan',
          'Status',
        ],
        rows: const [
          ['Mahasiswa A', 'Pengembangan website', 'Mandiri', 'Menunggu'],
          ['Mahasiswa B', 'Pengolahan data', 'Peluang', 'Disetujui'],
          ['Mahasiswa C', 'UI/UX aplikasi', 'Mandiri', 'Aktif'],
        ],
      );
    }

    return _SummaryTable(
      title: 'Ringkasan periode magang',
      description: 'Informasi periode akademik yang digunakan untuk pengajuan dan pelaksanaan magang.',
      columns: const ['Periode', 'Tanggal mulai', 'Tanggal selesai', 'Status'],
      rows: const [
        ['2026/2027', '1 Juli 2026', '30 Juni 2027', 'Berjalan'],
        ['2025/2026', '1 Juli 2025', '30 Juni 2026', 'Selesai'],
        ['2027/2028', '1 Juli 2027', '30 Juni 2028', 'Belum dibuka'],
      ],
    );
  }
}

class _SummaryTable extends StatelessWidget {
  const _SummaryTable({
    required this.title,
    required this.description,
    required this.columns,
    required this.rows,
  });

  final String title;
  final String description;
  final List<String> columns;
  final List<List<String>> rows;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: _navy,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: const TextStyle(color: _muted, fontSize: 12),
          ),
          const SizedBox(height: 14),
          LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minWidth: constraints.maxWidth < 620
                        ? 620
                        : constraints.maxWidth,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        decoration: const BoxDecoration(
                          border: Border(bottom: BorderSide(color: _line)),
                        ),
                        padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
                        child: Row(
                          children: List.generate(columns.length, (index) {
                            final flex = index == 0 ? 2 : (index == 1 ? 3 : 2);
                            return Expanded(
                              flex: flex,
                              child: Text(
                                columns[index].toUpperCase(),
                                style: const TextStyle(
                                  color: _muted,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: .4,
                                ),
                              ),
                            );
                          }),
                        ),
                      ),
                      ...rows.map(
                        (row) => Container(
                          decoration: const BoxDecoration(
                            border: Border(bottom: BorderSide(color: _line)),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 12,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: List.generate(row.length, (index) {
                              final flex = index == 0
                                  ? 2
                                  : (index == 1 ? 3 : 2);
                              final status = index == row.length - 1;
                              return Expanded(
                                flex: flex,
                                child: status
                                    ? Align(
                                        alignment: Alignment.centerLeft,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 5,
                                          ),
                                          decoration: BoxDecoration(
                                            color: _statusColor(row[index]),
                                            borderRadius: BorderRadius.circular(
                                              20,
                                            ),
                                          ),
                                          child: Text(
                                            row[index],
                                            style: TextStyle(
                                              color: _statusTextColor(
                                                row[index],
                                              ),
                                              fontSize: 10,
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                        ),
                                      )
                                    : Text(
                                        row[index],
                                        style: const TextStyle(
                                          color: _navy,
                                          fontSize: 12,
                                        ),
                                      ),
                              );
                            }),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

Color _statusColor(String status) {
  if (status == 'Menunggu') return const Color(0xFFFFEDD5);
  if (status == 'Disetujui' || status == 'Aktif' || status == 'Berjalan') {
    return const Color(0xFFDDF7E8);
  }
  return const Color(0xFFEFF1F6);
}

Color _statusTextColor(String status) {
  if (status == 'Menunggu') return const Color(0xFFC96A16);
  if (status == 'Disetujui' || status == 'Aktif' || status == 'Berjalan') {
    return const Color(0xFF198754);
  }
  return _muted;
}

class _ApplicationPage extends StatefulWidget {
  const _ApplicationPage();

  @override
  State<_ApplicationPage> createState() => _ApplicationPageState();
}

class _ApplicationPageState extends State<_ApplicationPage> {
  final _formKey = GlobalKey<FormState>();
  final _companyController = TextEditingController(text: 'PT Contoh Indonesia');
  final _fieldController = TextEditingController(text: 'Pengembangan Website');
  final _addressController = TextEditingController(
    text: 'Jl. Contoh No. 10, Surakarta',
  );
  final _mentorController = TextEditingController(text: 'Budi Santoso');
  final _phoneController = TextEditingController(text: '0812-0000-0000');
  final _planController = TextEditingController(
    text: 'Mengembangkan dan memelihara website perusahaan, melakukan pengujian fitur, serta membuat dokumentasi hasil pekerjaan.',
  );
  bool _fromOpportunity = true;
  String _startDate = 'Jan 2027';
  String _endDate = 'Jun 2027';
  String? _letterFile;
  String? _acceptanceFile;

  @override
  void dispose() {
    _companyController.dispose();
    _fieldController.dispose();
    _addressController.dispose();
    _mentorController.dispose();
    _phoneController.dispose();
    _planController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 850;
        return SingleChildScrollView(
          padding: EdgeInsets.all(compact ? 12 : 14),
          child: compact
              ? Column(
                  children: [
                    _buildFormCard(),
                    const SizedBox(height: 12),
                    const _ApplicationStatusCard(),
                  ],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 68, child: _buildFormCard()),
                    const SizedBox(width: 12),
                    const Expanded(flex: 30, child: _ApplicationStatusCard()),
                  ],
                ),
        );
      },
    );
  }

  Widget _buildFormCard() {
    return Container(
      padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
      decoration: _cardDecoration,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SectionTitle(
              icon: Icons.description_outlined,
              title: 'Form Pengajuan Magang',
              large: true,
            ),
            const SizedBox(height: 14),
            _fieldLabel('Jenis Pengajuan', required: true),
            const SizedBox(height: 5),
            _buildApplicationType(),
            const SizedBox(height: 11),
            const Divider(height: 1, color: Color(0xFFE9ECF3)),
            const SizedBox(height: 10),
            const _SectionTitle(
              icon: Icons.apartment_rounded,
              title: 'Data Perusahaan',
            ),
            const SizedBox(height: 7),
            _buildCompanyFields(),
            const SizedBox(height: 16),
            _buildMentorAndPeriod(),
            const SizedBox(height: 18),
            const _SectionTitle(
              icon: Icons.format_list_bulleted_rounded,
              title: 'Rencana Kegiatan Magang',
              required: true,
            ),
            const SizedBox(height: 7),
            TextFormField(
              controller: _planController,
              maxLines: 3,
              maxLength: 300,
              validator: _requiredValidator,
              decoration: _inputDecoration().copyWith(
                alignLabelWithHint: true,
                counterStyle: const TextStyle(color: _muted, fontSize: 10),
              ),
              style: const TextStyle(fontSize: 12, color: _navy),
            ),
            const SizedBox(height: 7),
            const _SectionTitle(
              icon: Icons.attach_file_rounded,
              title: 'Upload Dokumen',
            ),
            const SizedBox(height: 7),
            _buildUploadFields(),
            const SizedBox(height: 12),
            const Divider(height: 1, color: Color(0xFFE9ECF3)),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 36,
              child: FilledButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.send_rounded, size: 16),
                label: const Text(
                  'Kirim Pengajuan',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: _blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildApplicationType() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardsInRow = constraints.maxWidth >= 540;
        final opportunityCard = _typeCard(
          title: 'Dari Peluang Magang',
          description: 'Mengajukan magang melalui daftar peluang.',
          icon: Icons.work_outline_rounded,
          selected: _fromOpportunity,
          onTap: () => setState(() => _fromOpportunity = true),
        );
        final independentCard = _typeCard(
          title: 'Tempat Magang Mandiri',
          description: 'Mengajukan tempat magang sendiri.',
          icon: Icons.apartment_rounded,
          selected: !_fromOpportunity,
          onTap: () => setState(() => _fromOpportunity = false),
        );
        if (!cardsInRow) {
          return Column(
            children: [
              opportunityCard,
              const SizedBox(height: 7),
              independentCard,
            ],
          );
        }
        return Row(
          children: [
            Expanded(child: opportunityCard),
            const SizedBox(width: 10),
            Expanded(child: independentCard),
          ],
        );
      },
    );
  }

  Widget _typeCard({
    required String title,
    required String description,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return Material(
      color: selected ? const Color(0xFFF0F3FF) : Colors.white,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          constraints: const BoxConstraints(minHeight: 52),
          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(
              color: selected ? const Color(0xFF4268FF) : _line,
              width: selected ? 1.2 : 1,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(
                selected ? Icons.radio_button_checked : Icons.radio_button_off,
                color: selected ? _blue : const Color(0xFFA8B0C4),
                size: 16,
              ),
              const SizedBox(width: 9),
              Icon(icon, color: _blue, size: 20),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: _navy,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      description,
                      style: const TextStyle(color: _muted, fontSize: 9),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCompanyFields() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 500;
        final company = _textInput(
          'Nama perusahaan',
          controller: _companyController,
        );
        final field = _textInput(
          'Bidang / proyek',
          controller: _fieldController,
        );
        final address = _textInput(
          'Alamat perusahaan',
          controller: _addressController,
        );
        return Column(
          children: [
            if (wide)
              Row(
                children: [
                  Expanded(child: company),
                  const SizedBox(width: 18),
                  Expanded(child: field),
                ],
              )
            else ...[
              company,
              const SizedBox(height: 8),
              field,
            ],
            const SizedBox(height: 7),
            address,
          ],
        );
      },
    );
  }

  Widget _buildMentorAndPeriod() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 500;
        final mentor = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SectionTitle(
              icon: Icons.person_outline_rounded,
              title: 'Pembimbing Lapangan',
            ),
            const SizedBox(height: 7),
            if (wide)
              Row(
                children: [
                  Expanded(
                    child: _textInput(
                      'Nama pembimbing',
                      controller: _mentorController,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _textInput(
                      'Kontak pembimbing',
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                    ),
                  ),
                ],
              )
            else ...[
              _textInput('Nama pembimbing', controller: _mentorController),
              const SizedBox(height: 8),
              _textInput(
                'Kontak pembimbing',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
              ),
            ],
          ],
        );
        final period = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SectionTitle(
              icon: Icons.calendar_month_outlined,
              title: 'Periode Magang',
            ),
            const SizedBox(height: 7),
            Row(
              children: [
                Expanded(child: _dateInput('Mulai', _startDate, true)),
                const SizedBox(width: 10),
                Expanded(child: _dateInput('Selesai', _endDate, false)),
              ],
            ),
          ],
        );
        if (!wide) {
          return Column(children: [mentor, const SizedBox(height: 14), period]);
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: mentor),
            const SizedBox(width: 18),
            Container(width: 1, height: 74, color: _line),
            const SizedBox(width: 18),
            Expanded(child: period),
          ],
        );
      },
    );
  }

  Widget _dateInput(String label, String value, bool isStart) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel(label, required: true),
        const SizedBox(height: 4),
        InkWell(
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: isStart ? DateTime(2027, 1) : DateTime(2027, 6),
              firstDate: DateTime(2026),
              lastDate: DateTime(2030),
            );
            if (picked != null) {
              setState(() {
                final formatted = '${_monthName(picked.month)} ${picked.year}';
                if (isStart) {
                  _startDate = formatted;
                } else {
                  _endDate = formatted;
                }
              });
            }
          },
          child: Container(
            height: 32,
            padding: const EdgeInsets.symmetric(horizontal: 9),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: _line),
              borderRadius: BorderRadius.circular(7),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    value,
                    style: const TextStyle(fontSize: 11, color: _navy),
                  ),
                ),
                const Icon(
                  Icons.calendar_today_outlined,
                  size: 14,
                  color: _muted,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  String _monthName(int month) => const [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ][month - 1];

  Widget _buildUploadFields() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 500;
        final letter = _uploadButton(
          title: 'Surat Pengantar Magang',
          required: true,
          fileName: _letterFile,
          onTap: () => _chooseFile(true),
        );
        final acceptance = _uploadButton(
          title: 'Surat Penerimaan Magang',
          fileName: _acceptanceFile,
          onTap: () => _chooseFile(false),
        );
        if (!wide) {
          return Column(
            children: [letter, const SizedBox(height: 8), acceptance],
          );
        }
        return Row(
          children: [
            Expanded(child: letter),
            const SizedBox(width: 16),
            Expanded(child: acceptance),
          ],
        );
      },
    );
  }

  Widget _uploadButton({
    required String title,
    required VoidCallback onTap,
    String? fileName,
    bool required = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 49,
        padding: const EdgeInsets.symmetric(horizontal: 11),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: _line),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.insert_drive_file_outlined,
              color: _blue,
              size: 19,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      text: title,
                      style: const TextStyle(
                        color: _navy,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                      children: [
                        if (required)
                          const TextSpan(
                            text: ' *',
                            style: TextStyle(color: Color(0xFFD92D40)),
                          ),
                      ],
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    fileName ?? 'Pilih file (PDF, maks. 5 MB)',
                    style: const TextStyle(color: _muted, fontSize: 9),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const Icon(Icons.upload_outlined, color: _blue, size: 17),
          ],
        ),
      ),
    );
  }

  void _chooseFile(bool isLetter) {
    setState(() {
      if (isLetter) {
        _letterFile = 'surat_pengantar.pdf';
      } else {
        _acceptanceFile = 'surat_penerimaan.pdf';
      }
    });
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Pengajuan berhasil dikirim untuk ditinjau.'),
        ),
      );
    }
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Wajib diisi';
    }
    return null;
  }

  Widget _textInput(
    String label, {
    required TextEditingController controller,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _fieldLabel(label, required: true),
        const SizedBox(height: 4),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: _requiredValidator,
          decoration: _inputDecoration(),
          style: const TextStyle(fontSize: 11, color: _navy),
        ),
      ],
    );
  }

  Widget _fieldLabel(String text, {bool required = false}) {
    return Text.rich(
      TextSpan(
        text: text,
        style: const TextStyle(
          color: _navy,
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
        children: [
          if (required)
            const TextSpan(
              text: ' *',
              style: TextStyle(color: Color(0xFFD92D40)),
            ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration() => InputDecoration(
    isDense: true,
    contentPadding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(7),
      borderSide: const BorderSide(color: _line),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(7),
      borderSide: const BorderSide(color: _line),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(7),
      borderSide: const BorderSide(color: _blue),
    ),
    errorStyle: const TextStyle(fontSize: 9, height: 1),
  );
}

const _cardDecoration = BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.all(Radius.circular(11)),
  border: Border.fromBorderSide(BorderSide(color: Color(0xFFE2E6EF))),
  boxShadow: [
    BoxShadow(color: Color(0x090D1738), blurRadius: 9, offset: Offset(0, 2)),
  ],
);

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({
    required this.icon,
    required this.title,
    this.large = false,
    this.required = false,
  });

  final IconData icon;
  final String title;
  final bool large;
  final bool required;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: _blue, size: large ? 17 : 16),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            color: _navy,
            fontSize: large ? 15 : 13,
            fontWeight: FontWeight.w800,
          ),
        ),
        if (required)
          const Text(
            ' *',
            style: TextStyle(
              color: Color(0xFFD92D40),
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),
      ],
    );
  }
}

class _ApplicationStatusCard extends StatelessWidget {
  const _ApplicationStatusCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 15, 16, 15),
      decoration: _cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionTitle(
            icon: Icons.bar_chart_rounded,
            title: 'Status Pengajuan',
          ),
          const SizedBox(height: 20),
          _statusStep('Menunggu verifikasi Kaprodi', active: true),
          _statusStep('Disetujui'),
          _statusStep('Perlu revisi'),
          _statusStep('Ditolak', isLast: true),
          const SizedBox(height: 15),
          Container(
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F3FF),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.info_outline, color: _blue, size: 16),
                    SizedBox(width: 7),
                    Text(
                      'Keterangan Status',
                      style: TextStyle(
                        color: _navy,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 7),
                _StatusDescription(
                  title: 'Menunggu verifikasi:',
                  description: 'Pengajuan sedang diperiksa oleh Kaprodi.',
                ),
                _StatusDescription(
                  title: 'Disetujui:',
                  description: 'Pengajuan diterima.',
                ),
                _StatusDescription(
                  title: 'Perlu revisi:',
                  description: 'Ada catatan perbaikan.',
                ),
                _StatusDescription(
                  title: 'Ditolak:',
                  description: 'Pengajuan tidak dapat diproses.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _statusStep(String title, {bool active = false, bool isLast = false}) {
    return SizedBox(
      height: 32,
      child: Row(
        children: [
          SizedBox(
            width: 28,
            child: Stack(
              alignment: Alignment.center,
              children: [
                if (!isLast)
                  Positioned(
                    top: 16,
                    bottom: 0,
                    child: Container(width: 2, color: const Color(0xFFD8DEED)),
                  ),
                Container(
                  width: 16,
                  height: 16,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: active ? _blue : const Color(0xFFE5E8F0),
                    border: Border.all(
                      color: active ? _blue : const Color(0xFFD6DCE9),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: active ? const Color(0xFFE9EDFF) : Colors.transparent,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                title,
                style: TextStyle(
                  color: active ? _blue : const Color(0xFF3C4662),
                  fontSize: 11,
                  fontWeight: active ? FontWeight.w800 : FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusDescription extends StatelessWidget {
  const _StatusDescription({required this.title, required this.description});

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, top: 3),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 5, right: 7),
            child: Icon(Icons.circle, size: 5, color: _navy),
          ),
          Expanded(
            child: Text.rich(
              TextSpan(
                text: title,
                style: const TextStyle(
                  color: _navy,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                ),
                children: [
                  TextSpan(
                    text: ' $description',
                    style: const TextStyle(fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OpportunitiesPage extends StatelessWidget {
  const _OpportunitiesPage({required this.onOpenDetails});

  final VoidCallback onOpenDetails;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Peluang Magang Tersedia',
            style: TextStyle(
              color: _navy,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Pilih peluang magang untuk melihat informasi dan persyaratannya.',
            style: TextStyle(color: _muted, fontSize: 12),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(17),
            decoration: _cardDecoration,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final compact = constraints.maxWidth < 620;
                final title = Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAF1FF),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.laptop_mac_rounded,
                        color: Color(0xFF5B63E8),
                        size: 31,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Pengembangan Website',
                            style: TextStyle(
                              color: _navy,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Mitra Teknologi  ·  Informatika',
                            style: TextStyle(color: _muted, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
                final availability = Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE6F6E9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.circle, size: 9, color: Color(0xFF16833B)),
                      SizedBox(width: 6),
                      Text(
                        'Tersedia',
                        style: TextStyle(
                          color: Color(0xFF16833B),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                );
                final detailsButton = OutlinedButton.icon(
                  onPressed: onOpenDetails,
                  icon: const Icon(Icons.visibility_outlined, size: 16),
                  label: const Text(
                    'Lihat Detail Peluang',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _blue,
                    side: const BorderSide(color: _blue),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(7),
                    ),
                  ),
                );
                if (compact) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      title,
                      const SizedBox(height: 12),
                      Row(
                        children: [availability, const Spacer(), detailsButton],
                      ),
                    ],
                  );
                }
                return Row(
                  children: [
                    Expanded(child: title),
                    const SizedBox(width: 12),
                    availability,
                    const SizedBox(width: 12),
                    detailsButton,
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ConsultationEntry {
  const _ConsultationEntry({
    required this.topic,
    required this.date,
    required this.lecturer,
    required this.note,
  });

  final String topic;
  final DateTime date;
  final String lecturer;
  final String note;
}

class _ConsultationPage extends StatefulWidget {
  const _ConsultationPage();

  @override
  State<_ConsultationPage> createState() => _ConsultationPageState();
}

class _ConsultationPageState extends State<_ConsultationPage> {
  final _formKey = GlobalKey<FormState>();
  final _topicController = TextEditingController();
  final _dateController = TextEditingController();
  final _noteController = TextEditingController();
  DateTime? _selectedDate;
  String? _selectedLecturer;
  final List<_ConsultationEntry> _entries = [
    _ConsultationEntry(
      topic: 'Review rancangan sistem',
      date: DateTime(2026, 12, 7),
      lecturer: 'Dr. Budi Santoso',
      note: 'Review rancangan sistem dan alur fitur aplikasi.',
    ),
    _ConsultationEntry(
      topic: 'Evaluasi pengembangan',
      date: DateTime(2026, 12, 14),
      lecturer: 'Dr. Budi Santoso',
      note: 'Evaluasi perkembangan implementasi aplikasi.',
    ),
  ];

  @override
  void dispose() {
    _topicController.dispose();
    _dateController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildCreateForm(constraints.maxWidth),
              const SizedBox(height: 12),
              _buildHistory(constraints.maxWidth),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCreateForm(double availableWidth) {
    return Container(
      padding: const EdgeInsets.fromLTRB(17, 14, 17, 15),
      decoration: _cardDecoration,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SectionTitle(
              icon: Icons.chat_bubble_outline_rounded,
              title: 'Buat Konsultasi Baru',
              large: true,
            ),
            const SizedBox(height: 13),
            LayoutBuilder(
              builder: (context, constraints) {
                final sideBySide = constraints.maxWidth >= 600;
                final topicField = _buildTopicField();
                final dateField = _buildDateField();
                if (!sideBySide) {
                  return Column(
                    children: [
                      topicField,
                      const SizedBox(height: 10),
                      dateField,
                    ],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: topicField),
                    const SizedBox(width: 18),
                    Expanded(child: dateField),
                  ],
                );
              },
            ),
            const SizedBox(height: 9),
            SizedBox(
              width: availableWidth < 600 ? double.infinity : 430,
              child: _buildLecturerField(),
            ),
            const SizedBox(height: 10),
            _buildNoteField(),
            const SizedBox(height: 11),
            SizedBox(
              width: double.infinity,
              height: 36,
              child: FilledButton.icon(
                onPressed: _submitConsultation,
                icon: const Icon(Icons.send_rounded, size: 15),
                label: const Text(
                  'Kirim Konsultasi',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: _blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopicField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _consultationFieldLabel('Topik Konsultasi'),
        const SizedBox(height: 5),
        TextFormField(
          controller: _topicController,
          validator: _requiredLogbookValue,
          decoration: _consultationInputDecoration(
            hintText: 'Contoh: Review rancangan sistem',
          ),
          style: const TextStyle(fontSize: 12, color: _navy),
        ),
      ],
    );
  }

  Widget _buildDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _consultationFieldLabel('Tanggal Konsultasi'),
        const SizedBox(height: 5),
        TextFormField(
          controller: _dateController,
          readOnly: true,
          validator: _requiredLogbookValue,
          onTap: _pickConsultationDate,
          decoration: _consultationInputDecoration(
            hintText: 'Contoh: 14 Des 2026',
            prefixIcon: const Icon(
              Icons.calendar_today_outlined,
              size: 17,
              color: _muted,
            ),
          ),
          style: const TextStyle(fontSize: 12, color: _navy),
        ),
      ],
    );
  }

  Widget _buildLecturerField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _consultationFieldLabel('Dosen Pembimbing'),
        const SizedBox(height: 5),
        DropdownButtonFormField<String>(
          initialValue: _selectedLecturer,
          validator: (value) => value == null ? 'Wajib dipilih' : null,
          decoration: _consultationInputDecoration(
            prefixIcon: const Icon(
              Icons.person_outline_rounded,
              size: 18,
              color: _muted,
            ),
          ),
          hint: const Text(
            'Pilih dosen pembimbing',
            style: TextStyle(fontSize: 12, color: _muted),
          ),
          items: const [
            DropdownMenuItem(
              value: 'Dr. Budi Santoso',
              child: Text('Dr. Budi Santoso'),
            ),
            DropdownMenuItem(
              value: 'Dr. Siti Rahmawati',
              child: Text('Dr. Siti Rahmawati'),
            ),
          ],
          onChanged: (value) => setState(() => _selectedLecturer = value),
          style: const TextStyle(fontSize: 12, color: _navy),
        ),
      ],
    );
  }

  Widget _buildNoteField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _consultationFieldLabel('Catatan / Pertanyaan Mahasiswa'),
        const SizedBox(height: 5),
        TextFormField(
          controller: _noteController,
          validator: _requiredLogbookValue,
          maxLength: 1000,
          maxLines: 3,
          decoration:
              _consultationInputDecoration(
                hintText: 'Tuliskan pertanyaan atau topik yang ingin dikonsultasikan...',
              ).copyWith(
                alignLabelWithHint: true,
                counterStyle: const TextStyle(fontSize: 10, color: _muted),
              ),
          style: const TextStyle(fontSize: 12, color: _navy),
        ),
      ],
    );
  }

  Widget _buildHistory(double availableWidth) {
    final compact = availableWidth < 760;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: _cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _SectionTitle(
            icon: Icons.history_rounded,
            title: 'Riwayat Konsultasi',
            large: true,
          ),
          const SizedBox(height: 9),
          if (compact) _buildCompactHistory() else _buildHistoryTable(),
        ],
      ),
    );
  }

  Widget _buildHistoryTable() {
    return Column(
      children: [
        Container(
          color: const Color(0xFFF1F3F9),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: const Row(
            children: [
              SizedBox(width: 52, child: Text('NO', style: _tableHeaderStyle)),
              Expanded(flex: 2, child: Text('TOPIK', style: _tableHeaderStyle)),
              Expanded(
                flex: 1,
                child: Text('TANGGAL', style: _tableHeaderStyle),
              ),
              Expanded(
                flex: 2,
                child: Text('DOSEN PEMBIMBING', style: _tableHeaderStyle),
              ),
              SizedBox(
                width: 130,
                child: Text('AKSI', style: _tableHeaderStyle),
              ),
            ],
          ),
        ),
        for (var index = 0; index < _entries.length; index++)
          _buildHistoryRow(index + 1, _entries[index]),
      ],
    );
  }

  Widget _buildHistoryRow(int number, _ConsultationEntry entry) {
    return Container(
      constraints: const BoxConstraints(minHeight: 40),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE9ECF3))),
      ),
      child: Row(
        children: [
          SizedBox(width: 52, child: Text('$number', style: _tableCellStyle)),
          Expanded(
            flex: 2,
            child: Text(
              entry.topic,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: _tableCellStyle.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(_formatDate(entry.date), style: _tableCellStyle),
          ),
          Expanded(
            flex: 2,
            child: Text(
              entry.lecturer,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: _tableCellStyle,
            ),
          ),
          SizedBox(
            width: 130,
            child: OutlinedButton.icon(
              onPressed: () => _openConversation(entry),
              icon: const Icon(Icons.chat_bubble_outline_rounded, size: 14),
              label: const Text(
                'Pesan',
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: _navy,
                side: const BorderSide(color: _line),
                minimumSize: const Size(0, 30),
                padding: const EdgeInsets.symmetric(horizontal: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(7),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompactHistory() {
    return Column(
      children: [
        for (var index = 0; index < _entries.length; index++)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 9),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0xFFE9ECF3))),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${index + 1}. ${_entries[index].topic}',
                        style: const TextStyle(
                          color: _navy,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${_formatDate(_entries[index].date)}  ·  ${_entries[index].lecturer}',
                        style: const TextStyle(color: _muted, fontSize: 10),
                      ),
                    ],
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () => _openConversation(_entries[index]),
                  icon: const Icon(Icons.chat_bubble_outline_rounded, size: 13),
                  label: const Text('Pesan', style: TextStyle(fontSize: 10)),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _blue,
                    side: const BorderSide(color: _line),
                    minimumSize: const Size(0, 30),
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Future<void> _pickConsultationDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2026, 12, 14),
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked == null) return;
    setState(() {
      _selectedDate = picked;
      _dateController.text = _formatDate(picked);
    });
  }

  void _submitConsultation() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    final date = _selectedDate;
    final lecturer = _selectedLecturer;
    if (date == null || lecturer == null) return;
    setState(() {
      _entries.insert(
        0,
        _ConsultationEntry(
          topic: _topicController.text.trim(),
          date: date,
          lecturer: lecturer,
          note: _noteController.text.trim(),
        ),
      );
      _topicController.clear();
      _dateController.clear();
      _noteController.clear();
      _selectedDate = null;
      _selectedLecturer = null;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Konsultasi berhasil ditambahkan.')),
    );
  }

  Future<void> _openConversation(_ConsultationEntry entry) async {
    await showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (context) => _ConsultationChatDialog(entry: entry),
    );
  }
}

Widget _consultationFieldLabel(String label) {
  return Text.rich(
    TextSpan(
      text: label,
      style: const TextStyle(
        color: _navy,
        fontSize: 12,
        fontWeight: FontWeight.w700,
      ),
      children: const [
        TextSpan(
          text: ' *',
          style: TextStyle(color: Color(0xFFD92D40)),
        ),
      ],
    ),
  );
}

InputDecoration _consultationInputDecoration({
  String? hintText,
  Widget? prefixIcon,
}) => InputDecoration(
  hintText: hintText,
  hintStyle: const TextStyle(color: _muted, fontSize: 12),
  prefixIcon: prefixIcon,
  prefixIconConstraints: const BoxConstraints(minWidth: 38),
  isDense: true,
  contentPadding: const EdgeInsets.symmetric(horizontal: 11, vertical: 9),
  filled: true,
  fillColor: Colors.white,
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(7),
    borderSide: const BorderSide(color: _line),
  ),
  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(7),
    borderSide: const BorderSide(color: _line),
  ),
  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(7),
    borderSide: const BorderSide(color: _blue),
  ),
  errorStyle: const TextStyle(fontSize: 9, height: 1),
);

class _ConsultationMessage {
  const _ConsultationMessage({
    required this.text,
    required this.time,
    required this.isStudent,
  });

  final String text;
  final String time;
  final bool isStudent;
}

class _ConsultationChatDialog extends StatefulWidget {
  const _ConsultationChatDialog({required this.entry});

  final _ConsultationEntry entry;

  @override
  State<_ConsultationChatDialog> createState() =>
      _ConsultationChatDialogState();
}

class _ConsultationChatDialogState extends State<_ConsultationChatDialog> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final List<_ConsultationMessage> _messages = [
    const _ConsultationMessage(
      text: 'Selamat siang, Pak. Saya sudah melakukan review rancangan sistem, mohon masukan terkait alur fitur, apakah sudah sesuai?',
      time: '10:20',
      isStudent: true,
    ),
    const _ConsultationMessage(
      text: 'Siang, Tiara. Alurnya sudah cukup sesuai, namun pada fitur booking sebaiknya ditambahkan validasi ketersediaan tanggal.',
      time: '14:15',
      isStudent: false,
    ),
    const _ConsultationMessage(
      text: 'Baik, Pak. Untuk validasi tersebut, apakah cukup ditampilkan notifikasi saja atau perlu dibuat halaman khusus?',
      time: '15:00',
      isStudent: true,
    ),
    const _ConsultationMessage(
      text: 'Cukup notifikasi saja, agar alur tetap sederhana. Silakan diperbaiki dan lanjut ke tahap pengujian.',
      time: '15:30',
      isStudent: false,
    ),
    const _ConsultationMessage(
      text: 'Baik, Pak. Terima kasih atas arahannya.',
      time: '15:40',
      isStudent: true,
    ),
  ];

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    final wide = screen.width >= 900;
    final width = wide ? 854.0 : screen.width - 32;
    final height = screen.height > 540 ? 488.0 : screen.height - 32;
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(16),
      child: SizedBox(
        width: width,
        height: height,
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: const [
              BoxShadow(
                color: Color(0x210D1738),
                blurRadius: 22,
                offset: Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            children: [
              _buildDialogHeader(),
              const Divider(height: 1, color: Color(0xFFE6EAF3)),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(13),
                  child: Row(
                    children: [
                      if (wide) ...[
                        _buildConversationInfo(),
                        const SizedBox(width: 14),
                      ],
                      Expanded(child: _buildConversation()),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDialogHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(17, 11, 12, 10),
      child: Row(
        children: [
          const Icon(Icons.chat_bubble_outline_rounded, color: _navy, size: 20),
          const SizedBox(width: 9),
          const Expanded(
            child: Text(
              'Percakapan Konsultasi',
              style: TextStyle(
                color: _navy,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close, size: 18),
            color: _muted,
            visualDensity: VisualDensity.compact,
          ),
        ],
      ),
    );
  }

  Widget _buildConversationInfo() {
    return Container(
      width: 216,
      padding: const EdgeInsets.fromLTRB(12, 13, 10, 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F4FD),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _conversationDetail(
            Icons.description_outlined,
            'Topik',
            widget.entry.topic,
          ),
          const SizedBox(height: 18),
          _conversationDetail(
            Icons.person_outline_rounded,
            'Dosen Pembimbing',
            widget.entry.lecturer,
          ),
          const SizedBox(height: 18),
          _conversationDetail(
            Icons.calendar_month_outlined,
            'Tanggal Konsultasi',
            _formatDate(widget.entry.date),
          ),
        ],
      ),
    );
  }

  Widget _conversationDetail(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 19, color: _navy),
        const SizedBox(width: 9),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(color: _navy, fontSize: 10)),
              const SizedBox(height: 3),
              Text(
                value,
                style: const TextStyle(
                  color: _navy,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildConversation() {
    return Column(
      children: [
        Expanded(
          child: ListView(
            controller: _scrollController,
            padding: const EdgeInsets.fromLTRB(2, 0, 2, 5),
            children: [
              Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F3F9),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Text(
                    _formatDate(widget.entry.date),
                    style: const TextStyle(
                      color: _navy,
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              for (final message in _messages) _buildMessage(message),
            ],
          ),
        ),
        const SizedBox(height: 5),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _messageController,
                minLines: 1,
                maxLines: 2,
                onSubmitted: (_) => _sendMessage(),
                decoration: _consultationInputDecoration(
                  hintText: 'Ketik pesan konsultasi...',
                  prefixIcon: IconButton(
                    tooltip: 'Lampirkan berkas',
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Fitur lampiran belum tersedia.'),
                        ),
                      );
                    },
                    icon: const Icon(
                      Icons.attach_file_rounded,
                      size: 18,
                      color: _navy,
                    ),
                  ),
                ),
                style: const TextStyle(fontSize: 11, color: _navy),
              ),
            ),
            const SizedBox(width: 8),
            SizedBox(
              width: 36,
              height: 36,
              child: IconButton.filled(
                onPressed: _sendMessage,
                tooltip: 'Kirim pesan',
                icon: const Icon(Icons.send_rounded, size: 17),
                style: IconButton.styleFrom(
                  backgroundColor: _blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMessage(_ConsultationMessage message) {
    final avatar = CircleAvatar(
      radius: 16,
      backgroundColor: message.isStudent
          ? const Color(0xFFE2F0FF)
          : const Color(0xFFF0E5FF),
      child: Icon(
        message.isStudent ? Icons.person : Icons.school_outlined,
        size: 18,
        color: message.isStudent ? _blue : const Color(0xFF7634E8),
      ),
    );
    final bubble = Flexible(
      child: Column(
        crossAxisAlignment: message.isStudent
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            decoration: BoxDecoration(
              color: message.isStudent
                  ? const Color(0xFFDDEBFF)
                  : const Color(0xFFF1E8FF),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              message.text,
              style: const TextStyle(color: _navy, fontSize: 10, height: 1.3),
            ),
          ),
          const SizedBox(height: 2),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                message.time,
                style: const TextStyle(color: _muted, fontSize: 8),
              ),
              if (message.isStudent) ...[
                const SizedBox(width: 3),
                const Icon(Icons.done_all, size: 11, color: _blue),
              ],
            ],
          ),
        ],
      ),
    );
    return Padding(
      padding: const EdgeInsets.only(bottom: 7),
      child: Row(
        mainAxisAlignment: message.isStudent
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: message.isStudent
            ? [bubble, const SizedBox(width: 7), avatar]
            : [avatar, const SizedBox(width: 7), bubble],
      ),
    );
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;
    setState(() {
      _messages.add(
        _ConsultationMessage(
          text: text,
          time: TimeOfDay.now().format(context),
          isStudent: true,
        ),
      );
      _messageController.clear();
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }
}

class _LogbookEntry {
  const _LogbookEntry({
    required this.date,
    required this.title,
    required this.description,
  });

  final DateTime date;
  final String title;
  final String description;
}

class _LogbookPage extends StatefulWidget {
  const _LogbookPage();

  @override
  State<_LogbookPage> createState() => _LogbookPageState();
}

class _LogbookPageState extends State<_LogbookPage> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController(
    text: 'Implementasi halaman login',
  );
  final _descriptionController = TextEditingController(
    text:
        'Melakukan implementasi dan pengujian halaman login sesuai rancangan.',
  );
  DateTime _activityDate = DateTime(2026, 12, 12);
  DateTimeRange _dateRange = DateTimeRange(
    start: DateTime(2026, 12, 1),
    end: DateTime(2026, 12, 31),
  );
  final List<_LogbookEntry> _entries = [
    _LogbookEntry(
      date: DateTime(2026, 12, 10),
      title: 'Pengujian fitur aplikasi',
      description: 'Melakukan pengujian fitur dan mencatat hasilnya.',
    ),
    _LogbookEntry(
      date: DateTime(2026, 12, 12),
      title: 'Implementasi halaman login',
      description: 'Implementasi dan pengujian halaman login.',
    ),
    _LogbookEntry(
      date: DateTime(2026, 12, 13),
      title: 'Perbaikan tampilan dashboard',
      description: 'Melakukan perbaikan tampilan sesuai masukan.',
    ),
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildActivityForm(),
              const SizedBox(height: 10),
              _buildEntryList(constraints.maxWidth),
            ],
          ),
        );
      },
    );
  }

  Widget _buildActivityForm() {
    return Container(
      padding: const EdgeInsets.fromLTRB(17, 12, 17, 11),
      decoration: _cardDecoration,
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const _SectionTitle(
              icon: Icons.add_box_rounded,
              title: 'Tambah Aktivitas Logbook',
              large: false,
            ),
            const SizedBox(height: 3),
            const Padding(
              padding: EdgeInsets.only(left: 24),
              child: Text(
                'Isi aktivitas harian sebagai catatan kegiatan magang.',
                style: TextStyle(color: _muted, fontSize: 10),
              ),
            ),
            const SizedBox(height: 9),
            LayoutBuilder(
              builder: (context, constraints) {
                final sideBySide = constraints.maxWidth >= 500;
                final dateField = _buildDateField();
                final titleField = _buildTitleField();
                if (!sideBySide) {
                  return Column(
                    children: [
                      dateField,
                      const SizedBox(height: 8),
                      titleField,
                    ],
                  );
                }
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 4, child: dateField),
                    const SizedBox(width: 14),
                    Expanded(flex: 6, child: titleField),
                  ],
                );
              },
            ),
            const SizedBox(height: 8),
            _buildDescriptionField(),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              height: 34,
              child: FilledButton.icon(
                onPressed: _submitEntry,
                icon: const Icon(Icons.send_rounded, size: 14),
                label: const Text(
                  'Kirim Logbook',
                  style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: _blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(7),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _logbookFieldLabel('Tanggal'),
        const SizedBox(height: 4),
        InkWell(
          onTap: _pickActivityDate,
          borderRadius: BorderRadius.circular(7),
          child: Container(
            height: 31,
            padding: const EdgeInsets.symmetric(horizontal: 9),
            decoration: _logbookFieldDecoration,
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_today_outlined,
                  size: 14,
                  color: _navy,
                ),
                const SizedBox(width: 7),
                Text(
                  _formatDate(_activityDate),
                  style: const TextStyle(fontSize: 11, color: _navy),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTitleField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _logbookFieldLabel('Judul aktivitas'),
        const SizedBox(height: 4),
        TextFormField(
          controller: _titleController,
          validator: _requiredLogbookValue,
          decoration: _logbookInputDecoration(),
          style: const TextStyle(fontSize: 11, color: _navy),
        ),
      ],
    );
  }

  Widget _buildDescriptionField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _logbookFieldLabel('Deskripsi kegiatan'),
        const SizedBox(height: 4),
        TextFormField(
          controller: _descriptionController,
          validator: _requiredLogbookValue,
          maxLength: 500,
          maxLines: 2,
          decoration: _logbookInputDecoration().copyWith(
            alignLabelWithHint: true,
            counterStyle: const TextStyle(color: _muted, fontSize: 9),
          ),
          style: const TextStyle(fontSize: 11, color: _navy),
        ),
      ],
    );
  }

  Widget _buildEntryList(double availableWidth) {
    final visibleEntries =
        _entries
            .where(
              (entry) =>
                  !entry.date.isBefore(_dateRange.start) &&
                  !entry.date.isAfter(_dateRange.end),
            )
            .toList()
          ..sort((a, b) => a.date.compareTo(b.date));
    final compact = availableWidth < 740;

    return Container(
      padding: const EdgeInsets.fromLTRB(11, 9, 11, 10),
      decoration: _cardDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Daftar Logbook',
                  style: TextStyle(
                    color: _navy,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const Icon(Icons.calendar_month_outlined, size: 13, color: _navy),
              const SizedBox(width: 5),
              const Text(
                'Filter Tanggal',
                style: TextStyle(
                  color: _navy,
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 7),
              OutlinedButton(
                onPressed: _pickDateRange,
                style: OutlinedButton.styleFrom(
                  foregroundColor: _navy,
                  side: const BorderSide(color: _line),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  minimumSize: const Size(0, 29),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${_formatDate(_dateRange.start)} – ${_formatDate(_dateRange.end)}',
                      style: const TextStyle(fontSize: 9),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.keyboard_arrow_down, size: 14),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          if (compact)
            _buildCompactEntries(visibleEntries)
          else
            _buildTable(visibleEntries),
          if (visibleEntries.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 22),
              child: Center(
                child: Text(
                  'Tidak ada aktivitas pada rentang tanggal ini.',
                  style: TextStyle(color: _muted, fontSize: 11),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildTable(List<_LogbookEntry> entries) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          color: const Color(0xFFF1F3F9),
          child: const Row(
            children: [
              SizedBox(width: 34, child: Text('NO', style: _tableHeaderStyle)),
              Expanded(
                flex: 2,
                child: Text('AKTIVITAS', style: _tableHeaderStyle),
              ),
              Expanded(
                flex: 1,
                child: Text('TANGGAL', style: _tableHeaderStyle),
              ),
              Expanded(
                flex: 3,
                child: Text('DESKRIPSI', style: _tableHeaderStyle),
              ),
              SizedBox(
                width: 220,
                child: Text('AKSI', style: _tableHeaderStyle),
              ),
            ],
          ),
        ),
        for (var index = 0; index < entries.length; index++)
          _buildTableRow(index + 1, entries[index]),
      ],
    );
  }

  Widget _buildTableRow(int number, _LogbookEntry entry) {
    return Container(
      constraints: const BoxConstraints(minHeight: 34),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE9ECF3))),
      ),
      child: Row(
        children: [
          SizedBox(width: 34, child: Text('$number', style: _tableCellStyle)),
          Expanded(
            flex: 2,
            child: Text(
              entry.title,
              style: _tableCellStyle.copyWith(fontWeight: FontWeight.w700),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Expanded(
            flex: 1,
            child: Text(_formatDate(entry.date), style: _tableCellStyle),
          ),
          Expanded(
            flex: 3,
            child: Text(
              entry.description,
              style: _tableCellStyle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(
            width: 220,
            child: Row(
              children: [
                _smallActionButton(
                  icon: Icons.visibility_outlined,
                  label: 'Lihat Detail',
                  onPressed: () => _showEntryDetails(entry),
                ),
                const SizedBox(width: 5),
                _smallActionButton(
                  icon: Icons.edit_outlined,
                  label: 'Edit',
                  onPressed: () => _editEntry(entry),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompactEntries(List<_LogbookEntry> entries) {
    return Column(
      children: [
        for (var index = 0; index < entries.length; index++)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0xFFE9ECF3))),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${index + 1}. ${entries[index].title}',
                  style: const TextStyle(
                    color: _navy,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${_formatDate(entries[index].date)}  ·  ${entries[index].description}',
                  style: const TextStyle(color: _muted, fontSize: 10),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    _smallActionButton(
                      icon: Icons.visibility_outlined,
                      label: 'Lihat Detail',
                      onPressed: () => _showEntryDetails(entries[index]),
                    ),
                    const SizedBox(width: 7),
                    _smallActionButton(
                      icon: Icons.edit_outlined,
                      label: 'Edit',
                      onPressed: () => _editEntry(entries[index]),
                    ),
                  ],
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _smallActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 12),
      label: Text(label, style: const TextStyle(fontSize: 9)),
      style: OutlinedButton.styleFrom(
        foregroundColor: _navy,
        side: const BorderSide(color: _line),
        padding: const EdgeInsets.symmetric(horizontal: 6),
        minimumSize: const Size(0, 25),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        visualDensity: VisualDensity.compact,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
    );
  }

  Future<void> _pickActivityDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _activityDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked != null) {
      setState(() => _activityDate = picked);
    }
  }

  Future<void> _pickDateRange() async {
    final picked = await showDateRangePicker(
      context: context,
      initialDateRange: _dateRange,
      firstDate: DateTime(2020),
      lastDate: DateTime(2035),
    );
    if (picked != null) {
      setState(() => _dateRange = picked);
    }
  }

  void _submitEntry() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() {
      _entries.add(
        _LogbookEntry(
          date: _activityDate,
          title: _titleController.text.trim(),
          description: _descriptionController.text.trim(),
        ),
      );
      _dateRange = DateTimeRange(
        start: DateTime(_activityDate.year, _activityDate.month, 1),
        end: DateTime(_activityDate.year, _activityDate.month + 1, 0),
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Aktivitas logbook berhasil ditambahkan.')),
    );
  }

  Future<void> _showEntryDetails(_LogbookEntry entry) async {
    await showDialog<void>(
      context: context,
      builder: (context) => _LogbookDetailsDialog(entry: entry),
    );
  }

  Future<void> _editEntry(_LogbookEntry entry) async {
    final updated = await showDialog<_LogbookEntry>(
      context: context,
      builder: (context) => _EditLogbookDialog(entry: entry),
    );
    if (!mounted || updated == null) return;
    final index = _entries.indexOf(entry);
    if (index < 0) return;
    setState(() => _entries[index] = updated);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Perubahan logbook berhasil disimpan.')),
    );
  }
}

const _tableHeaderStyle = TextStyle(
  color: _navy,
  fontSize: 9,
  fontWeight: FontWeight.w800,
);

const _tableCellStyle = TextStyle(color: _navy, fontSize: 10);

final _logbookFieldDecoration = BoxDecoration(
  color: Colors.white,
  border: Border.all(color: _line),
  borderRadius: BorderRadius.circular(7),
);

Widget _logbookFieldLabel(String label) {
  return Text.rich(
    TextSpan(
      text: label,
      style: const TextStyle(
        color: _navy,
        fontSize: 10,
        fontWeight: FontWeight.w600,
      ),
      children: const [
        TextSpan(
          text: ' *',
          style: TextStyle(color: Color(0xFFD92D40)),
        ),
      ],
    ),
  );
}

String? _requiredLogbookValue(String? value) {
  if (value == null || value.trim().isEmpty) return 'Wajib diisi';
  return null;
}

InputDecoration _logbookInputDecoration() => InputDecoration(
  isDense: true,
  contentPadding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
  filled: true,
  fillColor: Colors.white,
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(7),
    borderSide: const BorderSide(color: _line),
  ),
  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(7),
    borderSide: const BorderSide(color: _line),
  ),
  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(7),
    borderSide: const BorderSide(color: _blue),
  ),
  errorStyle: const TextStyle(fontSize: 9, height: 1),
);

String _formatDate(DateTime date) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'Mei',
    'Jun',
    'Jul',
    'Agu',
    'Sep',
    'Okt',
    'Nov',
    'Des',
  ];
  return '${date.day.toString().padLeft(2, '0')} ${months[date.month - 1]} ${date.year}';
}

class _LogbookDetailsDialog extends StatelessWidget {
  const _LogbookDetailsDialog({required this.entry});

  final _LogbookEntry entry;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 450),
        child: Container(
          padding: const EdgeInsets.fromLTRB(18, 15, 18, 13),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(
                color: Color(0x160D1738),
                blurRadius: 16,
                offset: Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Detail Logbook',
                      style: TextStyle(
                        color: _navy,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close, size: 17),
                    visualDensity: VisualDensity.compact,
                    color: _muted,
                  ),
                ],
              ),
              const Divider(height: 10, color: Color(0xFFE9ECF3)),
              _detailRow(
                Icons.calendar_month_outlined,
                'Tanggal',
                _formatDate(entry.date),
              ),
              _detailRow(
                Icons.description_outlined,
                'Judul Aktivitas',
                entry.title,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 9),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      width: 31,
                      child: Icon(
                        Icons.article_outlined,
                        size: 15,
                        color: _blue,
                      ),
                    ),
                    const SizedBox(
                      width: 98,
                      child: Text(
                        'Deskripsi Kegiatan',
                        style: TextStyle(
                          color: _navy,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F3F9),
                          borderRadius: BorderRadius.circular(7),
                        ),
                        child: Text(
                          entry.description,
                          style: const TextStyle(color: _navy, fontSize: 10),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Align(
                alignment: Alignment.centerRight,
                child: OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: _navy,
                    side: const BorderSide(color: _line),
                    minimumSize: const Size(55, 30),
                  ),
                  child: const Text('Tutup', style: TextStyle(fontSize: 10)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(width: 31, child: Icon(icon, size: 15, color: _blue)),
          SizedBox(
            width: 98,
            child: Text(
              label,
              style: const TextStyle(
                color: _navy,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(color: _navy, fontSize: 10),
            ),
          ),
        ],
      ),
    );
  }
}

class _EditLogbookDialog extends StatefulWidget {
  const _EditLogbookDialog({required this.entry});

  final _LogbookEntry entry;

  @override
  State<_EditLogbookDialog> createState() => _EditLogbookDialogState();
}

class _EditLogbookDialogState extends State<_EditLogbookDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _descriptionController;
  late DateTime _date;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.entry.title);
    _descriptionController = TextEditingController(
      text: widget.entry.description,
    );
    _date = widget.entry.date;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      titlePadding: const EdgeInsets.fromLTRB(18, 14, 12, 4),
      contentPadding: const EdgeInsets.fromLTRB(18, 8, 18, 14),
      title: Row(
        children: [
          const Expanded(
            child: Text(
              'Edit Logbook',
              style: TextStyle(
                color: _navy,
                fontSize: 15,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close, size: 17),
            visualDensity: VisualDensity.compact,
            color: _muted,
          ),
        ],
      ),
      content: SizedBox(
        width: 500,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LayoutBuilder(
                  builder: (context, constraints) {
                    if (constraints.maxWidth < 400) {
                      return Column(
                        children: [
                          _buildDate(),
                          const SizedBox(height: 8),
                          _buildTitle(),
                        ],
                      );
                    }
                    return Row(
                      children: [
                        Expanded(child: _buildDate()),
                        const SizedBox(width: 12),
                        Expanded(child: _buildTitle()),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 8),
                _logbookFieldLabel('Deskripsi kegiatan'),
                const SizedBox(height: 4),
                TextFormField(
                  controller: _descriptionController,
                  validator: _requiredLogbookValue,
                  maxLines: 3,
                  maxLength: 500,
                  decoration: _logbookInputDecoration().copyWith(
                    alignLabelWithHint: true,
                    counterStyle: const TextStyle(color: _muted, fontSize: 9),
                  ),
                  style: const TextStyle(fontSize: 11, color: _navy),
                ),
              ],
            ),
          ),
        ),
      ),
      actionsPadding: const EdgeInsets.fromLTRB(18, 0, 18, 14),
      actions: [
        OutlinedButton(
          onPressed: () => Navigator.pop(context),
          style: OutlinedButton.styleFrom(
            foregroundColor: _navy,
            side: const BorderSide(color: _line),
          ),
          child: const Text('Batal', style: TextStyle(fontSize: 10)),
        ),
        FilledButton(
          onPressed: _save,
          style: FilledButton.styleFrom(
            backgroundColor: _blue,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          child: const Text(
            'Simpan Perubahan',
            style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }

  Widget _buildDate() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _logbookFieldLabel('Tanggal'),
        const SizedBox(height: 4),
        InkWell(
          onTap: () async {
            final picked = await showDatePicker(
              context: context,
              initialDate: _date,
              firstDate: DateTime(2020),
              lastDate: DateTime(2035),
            );
            if (picked != null) setState(() => _date = picked);
          },
          child: Container(
            height: 32,
            padding: const EdgeInsets.symmetric(horizontal: 9),
            decoration: _logbookFieldDecoration,
            child: Row(
              children: [
                const Icon(
                  Icons.calendar_today_outlined,
                  size: 13,
                  color: _navy,
                ),
                const SizedBox(width: 6),
                Text(
                  _formatDate(_date),
                  style: const TextStyle(fontSize: 10, color: _navy),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _logbookFieldLabel('Judul aktivitas'),
        const SizedBox(height: 4),
        TextFormField(
          controller: _titleController,
          validator: _requiredLogbookValue,
          decoration: _logbookInputDecoration(),
          style: const TextStyle(fontSize: 10, color: _navy),
        ),
      ],
    );
  }

  void _save() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    Navigator.pop(
      context,
      _LogbookEntry(
        date: _date,
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
      ),
    );
  }
}

class _InternshipDetailsModal extends StatelessWidget {
  const _InternshipDetailsModal({required this.onClose, required this.onApply});

  final VoidCallback onClose;
  final VoidCallback onApply;

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.sizeOf(context);
    final double modalWidth = screen.width < 760 ? screen.width - 32 : 726.0;
    final modalHeight = screen.height < 888 ? screen.height - 32 : 840.0;

    return Material(
      color: Colors.transparent,
      child: Container(
        width: modalWidth,
        height: modalHeight,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              color: Color(0x22000000),
              blurRadius: 24,
              offset: Offset(0, 8),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(28, 24, 28, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                const SizedBox(height: 18),
                _buildOpportunityTitle(),
                const SizedBox(height: 26),
                const Text(
                  'Informasi Magang',
                  style: TextStyle(
                    fontSize: 21,
                    height: 1.2,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF151D55),
                  ),
                ),
                const SizedBox(height: 13),
                _buildInformationCards(),
                const SizedBox(height: 16),
                _buildDescription(),
                _buildDivider(),
                _buildQualifications(),
                _buildDivider(),
                _buildTasks(),
                _buildDivider(),
                _buildDocuments(),
                const SizedBox(height: 22),
                _buildApplyButton(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Detail Peluang Magang',
            style: TextStyle(
              fontSize: 28,
              height: 1.2,
              fontWeight: FontWeight.w800,
              color: Color(0xFF151D55),
            ),
          ),
        ),
        Container(
          height: 39,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: const Color(0xFFE6F6E9),
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.circle, size: 13, color: Color(0xFF16833B)),
              SizedBox(width: 8),
              Text(
                'Tersedia',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF16833B),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 20),
        IconButton(
          onPressed: onClose,
          icon: const Icon(Icons.close, size: 30),
          color: const Color(0xFF9A9FAF),
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints.tightFor(width: 30, height: 39),
        ),
      ],
    );
  }

  Widget _buildOpportunityTitle() {
    return Row(
      children: [
        Container(
          width: 84,
          height: 84,
          decoration: BoxDecoration(
            color: const Color(0xFFEAF1FF),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(
            Icons.laptop_mac_rounded,
            size: 52,
            color: Color(0xFF5B63E8),
          ),
        ),
        const SizedBox(width: 20),
        const Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pengembangan Website',
                style: TextStyle(
                  fontSize: 28,
                  height: 1.2,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF151D55),
                ),
              ),
              SizedBox(height: 7),
              Text(
                'Mitra Teknologi  ·  Informatika',
                style: TextStyle(
                  fontSize: 18,
                  height: 1.2,
                  color: Color(0xFF687084),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildInformationCards() {
    return Row(
      children: [
        Expanded(
          child: _infoCard(Icons.location_on_outlined, 'Lokasi', 'Surakarta'),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _infoCard(Icons.calendar_month_outlined, 'Durasi', '3 Bulan'),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _infoCard(Icons.groups_outlined, 'Kuota', '5 Mahasiswa'),
        ),
      ],
    );
  }

  Widget _infoCard(IconData icon, String label, String value) {
    return Container(
      height: 75,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F5FE),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, size: 27, color: const Color(0xFF5B63E8)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 15,
                    height: 1.15,
                    color: Color(0xFF4E5572),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 18,
                    height: 1.1,
                    color: Color(0xFF151D55),
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescription() {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            width: 58,
            child: Icon(
              Icons.assignment_outlined,
              size: 31,
              color: Color(0xFF5B63E8),
            ),
          ),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Deskripsi',
                  style: TextStyle(
                    fontSize: 20,
                    height: 1.2,
                    color: Color(0xFF151D55),
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Kesempatan magang untuk mahasiswa yang ingin mengembangkan kemampuan dalam pembuatan dan pengelolaan website.',
                  style: TextStyle(
                    fontSize: 17,
                    height: 1.35,
                    color: Color(0xFF292F48),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQualifications() {
    return _bulletSection(
      icon: Icons.person_outline_rounded,
      title: 'Kualifikasi',
      bullets: const [
        'Mahasiswa aktif.',
        'Memahami dasar pemrograman.',
        'Mampu bekerja sama dalam tim.',
      ],
    );
  }

  Widget _buildTasks() {
    return _bulletSection(
      icon: Icons.business_center_outlined,
      title: 'Tugas',
      bullets: const [
        'Mengembangkan halaman website.',
        'Menguji fitur aplikasi.',
        'Membuat dokumentasi.',
      ],
    );
  }

  Widget _buildDocuments() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(
            width: 58,
            child: Icon(
              Icons.attach_file_rounded,
              size: 31,
              color: Color(0xFF5B63E8),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Dokumen Persyaratan',
                  style: TextStyle(
                    fontSize: 20,
                    height: 1.2,
                    color: Color(0xFF151D55),
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                _bulletList(const ['CV.', 'Surat pengantar magang.']),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bulletSection({
    required IconData icon,
    required String title,
    required List<String> bullets,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 58,
            child: Icon(icon, size: 31, color: const Color(0xFF5B63E8)),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    height: 1.2,
                    color: Color(0xFF151D55),
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 7),
                _bulletList(bullets),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _bulletList(List<String> bullets) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: bullets
          .map(
            (text) => Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 8, right: 10),
                    child: Icon(
                      Icons.circle,
                      size: 8,
                      color: Color(0xFF5B63E8),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      text,
                      style: const TextStyle(
                        fontSize: 17,
                        height: 1.25,
                        color: Color(0xFF292F48),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildDivider() {
    return const Divider(height: 1, thickness: 1, color: Color(0xFFE3E6EF));
  }

  Widget _buildApplyButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton.icon(
        onPressed: onApply,
        icon: const Icon(Icons.send_rounded, size: 29),
        label: const Text(
          'Ajukan Magang',
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
        ),
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: const Color(0xFF5B57E6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(11),
          ),
          elevation: 0,
        ),
      ),
    );
  }
}
