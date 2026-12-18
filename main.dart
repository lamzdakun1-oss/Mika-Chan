import 'package:flutter/material.dart';

void main() => runApp(const MikaApp());

class MikaApp extends StatelessWidget {
  const MikaApp({super.key});

  @override
  Widget build(BuildContext context) {
    const lavender = Color(0xFF8B6CE8);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mika-Chan',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: lavender),
        scaffoldBackgroundColor: const Color(0xFFF8F5FF),
        fontFamily: 'Roboto',
      ),
      home: const MikaHome(),
    );
  }
}

class MikaHome extends StatelessWidget {
  const MikaHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text('Mika-Chan', style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.settings_outlined))],
      ),
      body: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 18),
            Container(
              height: 270,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFFE8DDFF), Color(0xFFFFE6F1)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.face_3_rounded, size: 112, color: Color(0xFF8B6CE8)),
                  SizedBox(height: 12),
                  Text('Mika', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Color(0xFF514078))),
                  Text('Your little AI companion', style: TextStyle(color: Color(0xFF75678F))),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('Mau ngapain hari ini?', style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
            const SizedBox(height: 14),
            _MenuTile(icon: Icons.chat_bubble_outline, title: 'Chat dengan Mika', subtitle: 'Temani ngobrol setiap saat', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ChatPage()))),
            _MenuTile(icon: Icons.checkroom_outlined, title: 'Wardrobe', subtitle: 'Atur pakaian dan penampilan Mika', onTap: () {}),
            _MenuTile(icon: Icons.photo_library_outlined, title: 'Galeri', subtitle: 'Lihat koleksi momen Mika', onTap: () {}),
          ],
        ),
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  const _MenuTile({required this.icon, required this.title, required this.subtitle, required this.onTap});
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(
    elevation: 0,
    color: Colors.white,
    margin: const EdgeInsets.only(bottom: 10),
    child: ListTile(leading: CircleAvatar(backgroundColor: const Color(0xFFF0EAFE), child: Icon(icon, color: const Color(0xFF8062D8))), title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)), subtitle: Text(subtitle), trailing: const Icon(Icons.chevron_right), onTap: onTap),
  );
}

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});
  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final controller = TextEditingController();
  final messages = <String>['Haii! Mika di sini~ Mau ngobrol apa hari ini?'];
  @override
  void dispose() { controller.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Chat Mika')),
    body: Column(children: [
      Expanded(child: ListView.builder(padding: const EdgeInsets.all(16), itemCount: messages.length, itemBuilder: (_, i) => Align(alignment: i == 0 ? Alignment.centerLeft : Alignment.centerRight, child: Container(margin: const EdgeInsets.only(bottom: 10), padding: const EdgeInsets.all(14), constraints: const BoxConstraints(maxWidth: 290), decoration: BoxDecoration(color: i == 0 ? Colors.white : const Color(0xFFE9DFFF), borderRadius: BorderRadius.circular(18)), child: Text(messages[i]))))),
      SafeArea(child: Padding(padding: const EdgeInsets.all(12), child: Row(children: [Expanded(child: TextField(controller: controller, decoration: const InputDecoration(hintText: 'Tulis pesan...', filled: true, border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(24)), borderSide: BorderSide.none)))), IconButton(onPressed: () { if (controller.text.trim().isEmpty) return; setState(() { messages.add(controller.text.trim()); controller.clear(); }); }, icon: const Icon(Icons.send_rounded, color: Color(0xFF8062D8))) ])))
    ]),
  );
}
