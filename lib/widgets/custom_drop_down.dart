import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:somali_web/data/model/region_clan_model.dart';

import '../core/app_color.dart';

class CustomDropDown extends StatelessWidget {
  const CustomDropDown({
    super.key,
    required this.hintText,
    required this.selectedValue,
    required this.onChanged,
    required this.item,
    this.searchController,
    this.borderColor,
    this.borderRadius,
    this.verticalPadding,
    this.fillColor,
  });

  final String hintText;
  final RegionClanModel? selectedValue;
  final Function(RegionClanModel?)? onChanged;
  final TextEditingController? searchController;
  final List<RegionClanModel?> item;
  final Color? borderColor;
  final double? borderRadius;
  final double? verticalPadding;
  final Color? fillColor;

  @override
  Widget build(BuildContext context) {
    return DropdownButton2<RegionClanModel?>(
      isExpanded: true,
      underline: const SizedBox(),
      buttonStyleData: ButtonStyleData(
        padding: EdgeInsets.symmetric(
          horizontal: 10,
          vertical: verticalPadding ?? 0,
        ),
        decoration: BoxDecoration(
          color: fillColor,
          borderRadius: BorderRadius.circular(borderRadius ?? 10),
          border: Border.all(color: borderColor ?? AppColors.kPrimaryColor),
        ),
      ),
      hint: Text(
        hintText,
        style: TextStyle(fontSize: 14, color: Theme.of(context).hintColor),
      ),
      value: selectedValue,
      onChanged: onChanged,

      dropdownSearchData: DropdownSearchData(
        searchController: searchController,
        searchInnerWidgetHeight: 50,
        searchInnerWidget: Container(
          height: 50,
          padding: const EdgeInsets.only(top: 8, bottom: 4, right: 8, left: 8),
          child: TextFormField(
            expands: true,
            maxLines: null,
            controller: searchController,
            decoration: InputDecoration(
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 8,
              ),
              hintText: 'Search for an item...',
              hintStyle: const TextStyle(fontSize: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
        ),
        searchMatchFn: (item, searchValue) {
          return item.value.toString().contains(searchValue);
        },
      ),
      items: item
          .map(
            (item) => DropdownMenuItem(
              value: item,
              child: Text(
                item?.name ?? "",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}
