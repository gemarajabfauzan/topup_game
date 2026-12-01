import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/game_provider.dart';
import '../theme/app_colors.dart';

class GameSearchField extends StatefulWidget {
  const GameSearchField({super.key});

  @override
  State<GameSearchField> createState() => _GameSearchFieldState();
}

class _GameSearchFieldState extends State<GameSearchField> {
  final TextEditingController _controller = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    context.read<GameProvider>().setQuery('');
    _focusNode.unfocus();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      focusNode: _focusNode,
      cursorColor: AppColors.accent,
      style: const TextStyle(color: Colors.white),
      onTapOutside: (_) => _focusNode.unfocus(),
      onChanged: (value) {
        context.read<GameProvider>().setQuery(value);
        setState(() {});
      },
      decoration: InputDecoration(
        hintText: 'Cari game atau voucher',
        hintStyle: const TextStyle(color: AppColors.textMuted),
        prefixIcon: const Icon(Icons.search, color: AppColors.textMuted),
        suffixIcon: _controller.text.isEmpty
            ? null
            : IconButton(
                icon: const Icon(Icons.close, color: AppColors.textMuted),
                onPressed: _clear,
              ),
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(vertical: 0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
