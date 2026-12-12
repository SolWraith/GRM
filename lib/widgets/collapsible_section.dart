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
      margin: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      child: Column(
        children: [
          ListTile(
            title: Text(widget.title),
            trailing: Icon(
              expanded
                  ? Icons.expand_less
                  : Icons.expand_more,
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
                  const EdgeInsets.all(16),
              child: widget.child,
            ),
        ],
      ),
    );
  }
}