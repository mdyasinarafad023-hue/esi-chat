
import 'package:flutter/material.dart';

void main() {
  runApp(const ESIChat());
}

const green = Color(0xFF18C995);
const dark = Color(0xFF0B1118);
const panel = Color(0xFF17232F);

class ESIChat extends StatelessWidget {
  const ESIChat({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: dark,
        colorScheme: const ColorScheme.dark(
          primary: green,
          surface: panel,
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
  final phone = TextEditingController();
  bool bangla = true;

  String t(String bn, String en) => bangla ? bn : en;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: TextButton(
                  onPressed: () {
                    setState(() => bangla = !bangla);
                  },
                  child: const Text('বাংলা / English'),
                ),
              ),
              const SizedBox(height: 35),
              const CircleAvatar(
                radius: 48,
                backgroundColor: green,
                child: Icon(Icons.forum,
                    color: Colors.black, size: 48),
              ),
              const SizedBox(height: 20),
              const Text(
                'ESI Chat',
                style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold),
              ),
              const Text(
                'Connect. Chat. Call.',
                style: TextStyle(color: Colors.white54),
              ),
              const SizedBox(height: 45),
              Text(
                t('মোবাইল নম্বর দিয়ে প্রবেশ করুন',
                    'Login with phone number'),
                style: const TextStyle(fontSize: 19),
              ),
              const SizedBox(height: 18),
              TextField(
                controller: phone,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: '+880 1XXXXXXXXX',
                  prefixIcon: const Icon(Icons.phone),
                  filled: true,
                  fillColor: panel,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: green,
                    foregroundColor: Colors.black,
                  ),
                  onPressed: () {
                    if (phone.text.trim().length < 7) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Enter a valid phone number'),
                        ),
                      );
                      return;
                    }
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => OTPPage(
                          bangla: bangla,
                        ),
                      ),
                    );
                  },
                  child: Text(
                    t('OTP পাঠান', 'Send OTP'),
                    style: const TextStyle(
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                t('নতুন ব্যবহারকারী? অ্যাকাউন্ট তৈরি করুন',
                    'New user? Create your account'),
                style: const TextStyle(color: green),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class OTPPage extends StatelessWidget {
  final bool bangla;
  const OTPPage({super.key, required this.bangla});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ESI Chat')),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.verified_user,
                color: green, size: 65),
            const SizedBox(height: 20),
            Text(
              bangla ? 'OTP কোড লিখুন' : 'Enter OTP code',
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),
            const TextField(
              keyboardType: TextInputType.number,
              maxLength: 6,
              decoration: InputDecoration(
                hintText: '000000',
                filled: true,
                fillColor: panel,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: green,
                foregroundColor: Colors.black,
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const HomePage(),
                  ),
                );
              },
              child: Text(
                  bangla ? 'প্রবেশ করুন (ডেমো)' : 'Continue (Demo)'),
            ),
            const SizedBox(height: 12),
            const Text(
              'Demo only: real OTP verification is not connected.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.orangeAccent),
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ESI Chat',
            style: TextStyle(fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: index == 0
          ? chatList()
          : index == 1
              ? calls()
              : profile(),
      bottomNavigationBar: NavigationBar(
        backgroundColor: panel,
        indicatorColor: green.withOpacity(0.2),
        selectedIndex: index,
        onDestinationSelected: (i) {
          setState(() => index = i);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.chat),
            label: 'Chats',
          ),
          NavigationDestination(
            icon: Icon(Icons.call),
            label: 'Calls',
          ),
          NavigationDestination(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget chatList() {
    final names = [
      'Rahim Ahmed',
      'Sadia',
      'Nafis',
      'Family Group',
    ];

    return ListView(
      children: names.map((name) {
        return ListTile(
          leading: const CircleAvatar(
            backgroundColor: green,
            child: Icon(Icons.person, color: Colors.black),
          ),
          title: Text(name),
          subtitle: const Text('Tap to open chat'),
          trailing: const Icon(Icons.circle,
              color: green, size: 9),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ChatPage(name: name),
              ),
            );
          },
        );
      }).toList(),
    );
  }

  Widget calls() {
    return const Center(
      child: Text('Audio & Video Calls'),
    );
  }

  Widget profile() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 45,
            backgroundColor: green,
            child: Icon(Icons.person,
                size: 50, color: Colors.black),
          ),
          SizedBox(height: 15),
          Text('ESI Chat User',
              style: TextStyle(fontSize: 22)),
          Text('My Profile'),
        ],
      ),
    );
  }
}

class ChatPage extends StatefulWidget {
  final String name;
  const ChatPage({super.key, required this.name});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final controller = TextEditingController();
  final messages = <String>[];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.name),
        actions: [
          IconButton(
            onPressed: () => call(false),
            icon: const Icon(Icons.call),
          ),
          IconButton(
            onPressed: () => call(true),
            icon: const Icon(Icons.videocam),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(15),
              children: messages.map((message) {
                return Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: green,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(
                      message,
                      style: const TextStyle(color: Colors.black),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          SafeArea(
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: const InputDecoration(
                      hintText: 'Type a message...',
                      filled: true,
                      fillColor: panel,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    if (controller.text.trim().isNotEmpty) {
                      setState(() {
                        messages.add(controller.text.trim());
                        controller.clear();
                      });
                    }
                  },
                  icon: const Icon(Icons.send, color: green),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void call(bool video) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: panel,
        title: Text(video ? 'Video Call' : 'Audio Call'),
        content: const Text(
          'Calling service will be connected in a future update.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
