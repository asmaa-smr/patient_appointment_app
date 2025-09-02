import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/app_state.dart';
import '../app_router.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final q = TextEditingController();
  String filter = '';

  @override Widget build(BuildContext context) {
    final app = Provider.of<AppState>(context);
    final all = app.doctors;
    final results = all.where((d) {
      final text = q.text.trim().toLowerCase();
      final okQ = text.isEmpty || d.name.toLowerCase().contains(text) || d.specialty.toLowerCase().contains(text);
      final okS = filter.isEmpty || d.specialty.toLowerCase() == filter.toLowerCase();
      return okQ && okS;
    }).toList();
    final specs = all.map((e) => e.specialty).toSet().toList()..sort();

    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Column(children: [
        Padding(padding: const EdgeInsets.all(12), child: TextField(controller: q, decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search by name or specialty'), onChanged: (_) => setState(()=>{}))),
        SingleChildScrollView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 12), child: Row(children: [ChoiceChip(label: const Text('All'), selected: filter.isEmpty, onSelected: (_)=> setState(()=> filter='')), const SizedBox(width: 8), for (final s in specs) Padding(padding: const EdgeInsets.only(right:8.0), child: ChoiceChip(label: Text(s), selected: filter==s, onSelected: (_)=> setState(()=> filter = filter==s ? '' : s)))])),
        Expanded(child: results.isEmpty ? const Center(child: Text('No results')) : ListView.builder(itemCount: results.length, itemBuilder: (_,i){
          final d = results[i];
          return ListTile(
            leading: CircleAvatar(backgroundImage: AssetImage(d.avatarUrl)),
            title: Text(d.name),
            subtitle: Text(d.specialty),
            trailing: ElevatedButton(onPressed: ()=> Navigator.pushNamed(context, AppRouter.doctorProfile, arguments: d.id), child: const Text('View')),
          );
        })),
      ]),
    );
  }
}

