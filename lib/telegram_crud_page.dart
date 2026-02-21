import 'package:flutter/material.dart';

class TelegramCrudPage extends StatefulWidget {
  const TelegramCrudPage({super.key});

  @override
  State<TelegramCrudPage> createState() => _TelegramCrudPageState();
}

class _TelegramCrudPageState extends State<TelegramCrudPage> {
  List<Map<String, String>> contacts = [
    {"name": "Ali", "subtitle": "Do‘sti"},
    {"name": "Vali", "subtitle": "Qo‘shnisi"},
    {"name": "Sami", "subtitle": "Sinfdoshi"},
    {"name": "Asad", "subtitle": "Ukasi"},
  ];
  List<Map<String, String>> groups = [
    {"name": "Flutter Uzbekistan", "subtitle": "120 a'zo"},
    {"name": "IELTS Guruh", "subtitle": "45 a'zo"},
  ];
  List<Map<String, String>> channels = [
    {"name": "Dasturlash News", "subtitle": "Kanal"},
    {"name": "IT Jobs", "subtitle": "Vakansiyalar"},
  ];
  List<Map<String, String>> filteredContacts = [];
  TextEditingController nameController = TextEditingController();
  TextEditingController subtitleController = TextEditingController();
  TextEditingController searchController = TextEditingController();

  ///Groups
  List<Map<String, String>> filteredGroups = [];
  TextEditingController nameControllerG = TextEditingController();
  TextEditingController subtitleControllerG = TextEditingController();
  TextEditingController searchControllerG = TextEditingController();

  ///Channels
  List<Map<String, String>> filteredChannels = [];
  TextEditingController nameControllerC = TextEditingController();
  TextEditingController subtitleControllerC = TextEditingController();
  TextEditingController searchControllerC = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredContacts = contacts;
    filteredGroups = groups;
    filteredChannels = channels;
  }

  void addContact(String name, String subtitle) {
    setState(() {
      contacts.add({"name": name, "subtitle": subtitle});
      filteredContacts = contacts;
    });
  }

  void editContact(int index, String newName, String newSubtitle) {
    setState(() {
      contacts[index] = {"name": newName, "subtitle": newSubtitle};
      filteredContacts = contacts;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Telegram"),
          centerTitle: true,
          bottom: TabBar(
            tabs: [
              Tab(
                text: "contacts",
              ),
              Tab(
                text: "groups",
              ),
              Tab(
                text: "channels",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
