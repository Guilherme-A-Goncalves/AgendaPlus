import 'package:flutter/material.dart';

import '../models/tarefa.dart';

class TarefaItem extends StatelessWidget {
  final Tarefa tarefa;

  final VoidCallback onToggle;

  final VoidCallback onDelete;

  const TarefaItem({
    super.key,

    required this.tarefa,

    required this.onToggle,

    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      decoration: BoxDecoration(
        color: const Color(0xFF1B1D35),

        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),

            blurRadius: 12,

            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,

          vertical: 10,
        ),

        leading: GestureDetector(
          onTap: onToggle,

          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),

            width: 28,

            height: 28,

            decoration: BoxDecoration(
              shape: BoxShape.circle,

              color: tarefa.concluida ? Colors.green : Colors.transparent,

              border: Border.all(
                color: tarefa.concluida ? Colors.green : Colors.white54,

                width: 2,
              ),
            ),

            child: tarefa.concluida
                ? const Icon(Icons.check, size: 18, color: Colors.white)
                : null,
          ),
        ),

        title: Text(
          tarefa.titulo,

          style: TextStyle(
            fontSize: 17,

            fontWeight: FontWeight.w500,

            decoration: tarefa.concluida ? TextDecoration.lineThrough : null,

            color: tarefa.concluida ? Colors.white54 : Colors.white,
          ),
        ),

        trailing: IconButton(
          onPressed: onDelete,

          icon: const Icon(Icons.delete_outline_rounded),

          color: Colors.redAccent,
        ),
      ),
    );
  }
}
