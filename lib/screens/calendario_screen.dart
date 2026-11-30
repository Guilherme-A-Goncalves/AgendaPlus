import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:table_calendar/table_calendar.dart';

import 'tarefas_screen.dart';

class CalendarioScreen extends StatefulWidget {
  const CalendarioScreen({super.key});

  @override
  State<CalendarioScreen> createState() => _CalendarioScreenState();
}

class _CalendarioScreenState extends State<CalendarioScreen> {
  DateTime diaSelecionado = DateTime.now();

  List<DateTime> diasComTarefas = [];

  @override
  void initState() {
    super.initState();

    carregarDiasComTarefas();
  }

  Future<void> carregarDiasComTarefas() async {
    final prefs = await SharedPreferences.getInstance();

    final chaves = prefs.getKeys();

    List<DateTime> dias = [];

    for (final chave in chaves) {
      final tarefas = prefs.getStringList(chave);

      if (tarefas != null && tarefas.isNotEmpty) {
        final partes = chave.split("-");

        if (partes.length == 3) {
          dias.add(
            DateTime(
              int.parse(partes[0]),

              int.parse(partes[1]),

              int.parse(partes[2]),
            ),
          );
        }
      }
    }

    if (!mounted) return;

    setState(() {
      diasComTarefas = dias;
    });
  }

  bool temTarefa(DateTime dia) {
    return diasComTarefas.any((item) => isSameDay(item, dia));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Agenda+")),

      body: Padding(
        padding: const EdgeInsets.all(18),

        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),

              decoration: BoxDecoration(
                color: const Color(0xFF1B1D35),

                borderRadius: BorderRadius.circular(24),
              ),

              child: TableCalendar(
                locale: 'pt_BR',

                focusedDay: diaSelecionado,

                firstDay: DateTime.utc(2020, 1, 1),

                lastDay: DateTime.utc(2030, 12, 31),

                selectedDayPredicate: (day) {
                  return isSameDay(diaSelecionado, day);
                },

                onDaySelected: (selectedDay, focusedDay) {
                  setState(() {
                    diaSelecionado = selectedDay;
                  });
                },

                calendarBuilders: CalendarBuilders(
                  markerBuilder: (context, day, events) {
                    if (temTarefa(day)) {
                      return Positioned(
                        bottom: 6,

                        child: Container(
                          width: 7,

                          height: 7,

                          decoration: const BoxDecoration(
                            color: Color(0xFF7C4DFF),

                            shape: BoxShape.circle,
                          ),
                        ),
                      );
                    }

                    return null;
                  },
                ),

                calendarStyle: CalendarStyle(
                  todayDecoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.15),

                    shape: BoxShape.circle,
                  ),

                  selectedDecoration: const BoxDecoration(
                    color: Color(0xFF7C4DFF),

                    shape: BoxShape.circle,
                  ),

                  outsideDaysVisible: false,
                ),

                headerStyle: const HeaderStyle(
                  formatButtonVisible: false,

                  titleCentered: true,
                ),
              ),
            ),

            const Spacer(),

            ElevatedButton.icon(
              icon: const Icon(Icons.task_alt),

              label: const Text("Ver tarefas do dia"),

              onPressed: () async {
                await Navigator.push(
                  context,

                  MaterialPageRoute(
                    builder: (context) =>
                        TarefasScreen(dataSelecionada: diaSelecionado),
                  ),
                );

                carregarDiasComTarefas();
              },
            ),
          ],
        ),
      ),
    );
  }
}
