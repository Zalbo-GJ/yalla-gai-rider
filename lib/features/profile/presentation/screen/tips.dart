import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:yalla_gai_enduser/core/shared_widgets/custom_app_bar.dart';
import 'package:yalla_gai_enduser/core/utils/colors.dart';
import 'package:yalla_gai_enduser/core/utils/images.dart';

class TipsPage extends StatefulWidget {
  const TipsPage({super.key});

  @override
  State<TipsPage> createState() => _TipsPageState();
}

class _TipsPageState extends State<TipsPage> {
  List<Item> data = generateItems(5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: "Tips"),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(8.w),
          child: Container(
            child: _buildPanel(),
          ),
        ),
      ),
    );
  }

  Widget _buildPanel() {
    return ExpansionPanelList(
      materialGapSize: 0,
      expandedHeaderPadding: EdgeInsets.zero,
      expansionCallback: (int index, bool isExpanded) {
        setState(() {
          data[index].isExpanded = !data[index].isExpanded;
        });
      },
      children: data.map<ExpansionPanel>((Item item) {
        return ExpansionPanel(
          headerBuilder: (BuildContext context, bool isExpanded) {
            return ListTile(
              leading: Image.asset(
                tipsLeadingIcon,
              ),
              title: Text(item.headerValue,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context)
                      .textTheme
                      .bodyLarge!
                      .copyWith(fontWeight: FontWeight.w500)),
            );
          },
          body: ListTile(
            title: Text(item.expandedValue,
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall!
                    .copyWith(fontWeight: FontWeight.w500)),
          ),
          isExpanded: item.isExpanded,
          canTapOnHeader: true,
        );
      }).toList(),
    );
  }
}

class Item extends ChangeNotifier {
  Item({
    required this.expandedValue,
    required this.headerValue,
    bool isExpanded = false,
  }) : _isExpanded = isExpanded;

  String expandedValue;
  String headerValue;
  bool _isExpanded;

  bool get isExpanded => _isExpanded;

  set isExpanded(bool newValue) {
    _isExpanded = newValue;
    notifyListeners();
  }
}

List<Item> generateItems(int numberOfItems) {
  return List<Item>.generate(numberOfItems, (int index) {
    return Item(
      headerValue: 'lorem ipsum dolor sit amet $index',
      expandedValue: 'lorem ipsum dolor sit amet',
    );
  });
}
