import 'package:flutter/material.dart';

import '../widgets/collapsible_section.dart';
import '../widgets/currency_section.dart';

class GroupInventoryTab extends StatelessWidget {
  const GroupInventoryTab({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        CollapsibleSection(
          title: 'Currency',
          initiallyExpanded: true,
          child: CurrencySection(),
        ),
        CollapsibleSection(
          title: 'Gems',
          child: Text('Gems'),
        ),
        CollapsibleSection(
          title: 'Artworks',
          child: Text('Artworks'),
        ),
        CollapsibleSection(
          title: 'Common Items',
          child: Text('Common Items'),
        ),
        CollapsibleSection(
          title: 'Potions',
          child: Text('Potions'),
        ),
        CollapsibleSection(
          title: 'Scrolls',
          child: Text('Scrolls'),
        ),
        CollapsibleSection(
          title: 'Wands',
          child: Text('Wands'),
        ),
        CollapsibleSection(
          title: 'Weapons',
          child: Text('Weapons'),
        ),
        CollapsibleSection(
          title: 'Armors',
          child: Text('Armors'),
        ),
        CollapsibleSection(
          title: 'Wondrous Items',
          child: Text('Wondrous Items'),
        ),
        CollapsibleSection(
          title: 'Rings',
          child: Text('Rings'),
        ),
        CollapsibleSection(
          title: 'Rods',
          child: Text('Rods'),
        ),
        CollapsibleSection(
          title: 'Staves',
          child: Text('Staves'),
        ),
        CollapsibleSection(
          title: 'To Sell',
          initiallyExpanded: true,
          child: Text('To Sell'),
        ),
      ],
    );
  }
}