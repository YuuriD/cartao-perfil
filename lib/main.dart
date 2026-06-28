import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meu Perfil Profissional',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.black,
          primary: Colors.black,
          secondary: const Color(0xFFF59E0B),
        ),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Meu Perfil'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  
  int _paginaAtual = 0;

  final List<Widget> paginas = const [
    SobrePage(),
    FormacaoPage(),
    ContatoPage(),
  ];

  void selecionarPagina(int indice) {
    setState(() {
      _paginaAtual = indice;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: Colors.black,
        title: const Text(
          "Minha Apresentação",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
        centerTitle: true,
      ),
      drawer: Drawer(
        backgroundColor: const Color(0xFFF8FAFC),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Colors.black),
              currentAccountPicture: ClipRRect(
                borderRadius: BorderRadius.zero,
                child: Image.asset(
                  'assets/images/perfil.jpeg',
                  fit: BoxFit.cover,
                ),
              ),
              accountName: const Text(
                'Yuri Duarte',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              accountEmail: const Text(
                'yuriplaygames7@gmail.com',
                style: TextStyle(color: Colors.white70),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.person_outline, color: Colors.black),
              title: const Text(
                'Sobre Mim',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              onTap: () {
                selecionarPagina(0);
                Navigator.pop(context); 
              },
            ),
            ListTile(
              leading: const Icon(Icons.school_outlined, color: Colors.black),
              title: const Text(
                'Formação',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              onTap: () {
                selecionarPagina(1);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.alternate_email, color: Colors.black),
              title: const Text(
                'Contato',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              onTap: () {
                selecionarPagina(2);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: paginas[_paginaAtual],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _paginaAtual,
        onTap: selecionarPagina,
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFFF59E0B),
        unselectedItemColor: const Color(0xFF64748B),
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.w600),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            activeIcon: Icon(Icons.info),
            label: 'Sobre',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.school_outlined),
            activeIcon: Icon(Icons.school),
            label: 'Formação',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            activeIcon: Icon(Icons.chat_bubble),
            label: 'Contato',
          ),
        ],
      ),
    );
  }
}

class SobrePage extends StatelessWidget {
  const SobrePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
      children: [
        const Center(
          child: Text(
            'QUEM EU SOU',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Color(0xFF0F172A),
              letterSpacing: 1.5,
            ),
          ),
        ),
        const SizedBox(height: 24),
        Center(
          child: SizedBox(
            width: 200,
            height: 200,
            child: Image.asset('assets/images/perfil.jpeg', fit: BoxFit.cover),
          ),
        ),
        const SizedBox(height: 30),
        _buildInforow(Icons.badge_outlined, 'Nome:', 'Yuri Duarte'),
        _buildInforow(Icons.cake_outlined, 'Idade:', '20 anos'),
        _buildInforow(Icons.work_outline, 'Profissão:', 'Estudante'),
        _buildInforow(Icons.account_balance_outlined, 'Instituição:', 'UESPI'),
      ],
    );
  }
}

class FormacaoPage extends StatelessWidget {
  const FormacaoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: const [
        Text(
          'Formação Acadêmica',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0F172A),
          ),
        ),
        SizedBox(height: 20),
        Card(
          elevation: 1,
          shadowColor: Colors.black12,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Color(0xFFE0E7FF),
              child: Icon(Icons.computer, color: Colors.black),
            ),
            title: Text(
              'Ciência da Computação',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text('Graduação Bacharelado'),
          ),
        ),
        SizedBox(height: 8),
        Card(
          elevation: 1,
          shadowColor: Colors.black12,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Color(0xFFFEF3C7),
              child: Icon(Icons.star_border, color: Color(0xFFF59E0B)),
            ),
            title: Text(
              'Especializações de Interesse',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            subtitle: Text('Python, Java, Flutter, Desenvolvimento Web'),
          ),
        ),
      ],
    );
  }
}

class ContatoPage extends StatelessWidget {
  const ContatoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: const [
        Text(
          'Vamos nos conectar?',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF0F172A),
          ),
        ),
        SizedBox(height: 20),
        Card(
          elevation: 1,
          child: ListTile(
            leading: Icon(Icons.mail_outline, color: Colors.black),
            title: Text('E-mail'),
            subtitle: Text('yuriplaygames7@gmail.com'),
          ),
        ),
        Card(
          elevation: 1,
          child: ListTile(
            leading: Icon(Icons.link, color: Colors.black),
            title: Text('GitHub'),
            subtitle: Text('https://github.com/YuuriD'),
          ),
        ),
        Card(
          elevation: 1,
          child: ListTile(
            leading: Icon(Icons.phone, color: Colors.black),
            title: Text('Número de Telefone'),
            subtitle: Text('(89) 99452-9203'),
          ),
        ),
      ],
    );
  }
}

Widget _buildInforow(IconData icon, String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 120,
          child: Row(
            children: [
              Icon(icon, size: 22, color: const Color(0xFF64748B)),
              const SizedBox(width: 10),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 0,
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF0F172A),
            ),
          ),
        ),
      ],
    ),
  );
}
