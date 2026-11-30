import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/tarefa.dart';
import '../widgets/tarefa_item.dart';

class TarefasScreen extends StatefulWidget {
  final DateTime dataSelecionada;

  const TarefasScreen({super.key, required this.dataSelecionada});

  @override
  State<TarefasScreen> createState() => _TarefasScreenState();
}

class _TarefasScreenState extends State<TarefasScreen> {
  List<Tarefa> tarefas = [];

  String get chaveData {
    return "${widget.dataSelecionada.year}-"
        "${widget.dataSelecionada.month}-"
        "${widget.dataSelecionada.day}";
  }

  @override
  void initState() {
    super.initState();

    carregarTarefas();
  }

  Future<void> carregarTarefas() async {
    final prefs = await SharedPreferences.getInstance();

    final lista = prefs.getStringList(chaveData);

    if (lista == null) {
      return;
    }

    if (!mounted) return;

    setState(() {
      tarefas = lista.map((item) {
        return Tarefa.fromJson(jsonDecode(item));
      }).toList();
    });
  }

  Future<void> salvarTarefas() async {
    final prefs = await SharedPreferences.getInstance();

    if (tarefas.isEmpty) {
      await prefs.remove(chaveData);

      return;
    }

    final lista = tarefas.map((tarefa) {
      return jsonEncode(tarefa.toJson());
    }).toList();

    await prefs.setStringList(chaveData, lista);
  }

  void adicionarTarefa() {
    final controller = TextEditingController();

    showDialog(
      context: context,

      builder: (dialogContext) {
        return AlertDialog(
          title: const Text("Nova tarefa"),

          content: TextField(
            controller: controller,

            decoration: const InputDecoration(hintText: "Digite uma tarefa"),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },

              child: const Text("Cancelar"),
            ),

            ElevatedButton(
              onPressed: () async {
                if (controller.text.trim().isEmpty) {
                  return;
                }

                setState(() {
                  tarefas.add(
                    Tarefa(
                      titulo: controller.text.trim(),

                      data: widget.dataSelecionada,
                    ),
                  );
                });

                await salvarTarefas();

                if (!mounted) return;

                Navigator.pop(context);
              },

              child: const Text("Salvar"),
            ),
          ],
        );
      },
    );
  }

  Future<void> alternarConclusao(int index) async {
    setState(() {
      tarefas[index].concluida = !tarefas[index].concluida;
    });

    await salvarTarefas();
  }

  Future<void> excluirTarefa(int index) async {
    setState(() {
      tarefas.removeAt(index);
    });

    await salvarTarefas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "${widget.dataSelecionada.day}/"
          "${widget.dataSelecionada.month}/"
          "${widget.dataSelecionada.year}",
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: adicionarTarefa,

        backgroundColor: const Color(0xFF7C4DFF),

        icon: const Icon(Icons.add),

        label: const Text("Nova"),
      ),

      body: tarefas.isEmpty
          ? Center(
              child: Text(
                "Nenhuma tarefa cadastrada",

                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),

                  fontSize: 18,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),

              itemCount: tarefas.length,

              itemBuilder: (context, index) {
                return TarefaItem(
                  tarefa: tarefas[index],

                  onToggle: () => alternarConclusao(index),

                  onDelete: () => excluirTarefa(index),
                );
              },
            ),
    );
  }
}
