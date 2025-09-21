import 'package:diaryapp/viewModel/viewmodel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:provider/provider.dart';

class History extends StatefulWidget {
  const History({super.key});

  @override
  State<History> createState() => _HistoryState();
}

class _HistoryState extends State<History> {
  @override
  Widget build(BuildContext context) {
    final notes = context.watch<Viewmodel>().data;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor.withOpacity(.4),
        title: const Text("History", style: TextStyle(fontSize: 18)),
      ),
      body: notes.isEmpty
          ? const Center(
              child: Text("No history here", style: TextStyle(fontSize: 25)),
            )
          : ListView.builder(
              itemCount: notes.length,
              itemBuilder: (_, index) {
                final note = notes[index];
                return Slidable(
                  endActionPane: ActionPane(
                    extentRatio: .25,
                    motion: const StretchMotion(),
                    children: [
                      SlidableAction(
                        onPressed: (_) {
                          context.read<Viewmodel>().deleteList(index);
                        },
                        backgroundColor: Colors.red,
                        foregroundColor: Colors.white,
                        icon: Icons.delete,
                        label: "Delete",
                      ),
                    ],
                  ),
                  child: ListTile(
                    leading: const Icon(
                      Icons.history,
                      color: Colors.deepPurple,
                    ),
                    title: Text(
                      note.note,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                    subtitle: Text("${note.authorName} • ${note.note}"),
                  ),
                );
              },
            ),
    );
  }
}
