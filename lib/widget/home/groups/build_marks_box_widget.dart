import 'package:flutter/material.dart';
import 'package:my_college/core/colors/app_colors.dart';

class EditableBox extends StatefulWidget {
  final TextEditingController controller;
  final VoidCallback? onChanged;

  const EditableBox({super.key, required this.controller, this.onChanged});

  @override
  State<EditableBox> createState() => _EditableBoxState();
}

class _EditableBoxState extends State<EditableBox> {
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode();
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 45,
      height: 50,
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.lightWitheGrey,
        borderRadius: BorderRadius.circular(8),
        border: _focusNode.hasFocus
            ? Border.all(color: Colors.blue, width: 2)
            : null,
      ),
      child: Center(
        child: TextField(
          controller: widget.controller,
          onChanged: (_) => widget.onChanged?.call(),
          focusNode: _focusNode,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          textAlignVertical: TextAlignVertical.center,
          style: const TextStyle(
              fontSize: 23,
              color: AppColors.borderContainerBlueL,
              fontWeight: FontWeight.bold),
          decoration: const InputDecoration(
            filled: true,
            fillColor: AppColors.lightWitheGrey,
            border: InputBorder.none,
            focusedBorder: InputBorder.none,
            enabledBorder: InputBorder.none,
            disabledBorder: InputBorder.none,
            isCollapsed: true,
            contentPadding: EdgeInsets.zero,
          ),
        ),
      ),
    );
  }
}
