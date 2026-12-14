import 'package:flutter/material.dart';

class CollapsibleSection extends StatefulWidget {
  final String title;
  final Widget child;
  final bool initiallyExpanded;

  const CollapsibleSection({
    super.key,
    required this.title,
    required this.child,
    this.initiallyExpanded = false,
  });

  @override
  State<CollapsibleSection> createState() =>
      _CollapsibleSectionState();
}

class _CollapsibleSectionState
    extends State<CollapsibleSection> {

  late bool expanded;

  @override
  void initState() {
    super.initState();
    expanded = widget.initiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFC6C195),
      margin: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      child: Column(
        children: [
          ListTile(
            visualDensity:
                VisualDensity.compact,
            title: Text(
              widget.title,
              style: const TextStyle(
                color: Color(0xFF400000),
              ),
            ),
            trailing: Icon(
              expanded
                  ? Icons.expand_less
                  : Icons.expand_more,
              color: const Color(
                0xFF400000,
              ),
            ),
            onTap: () {
              setState(() {
                expanded = !expanded;
              });
            },
          ),

          if (expanded)
            Padding(
              padding:
                  const EdgeInsets.fromLTRB(
                12,
                0,
                12,
                8,
              ),
              child: widget.child,
            ),
        ],
      ),
    );
  }
}