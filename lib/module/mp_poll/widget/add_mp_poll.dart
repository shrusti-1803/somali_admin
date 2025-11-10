import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:somali_web/data/model/mp_model.dart';
import 'package:somali_web/widgets/section_body.dart';

import '../../../core/utils.dart';
import '../../../data/model/president_model.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/custom_drop_down.dart';
import '../../../widgets/custom_image.dart';
import '../../../widgets/custom_text_field.dart';
import '../../../widgets/shadow_widget.dart';
import '../controller/mp_poll_controller.dart';

class AddMPPoll extends GetView<MpPollController> {
  const AddMPPoll({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionBody(
      title: controller.isEditActive.value ? "Edit MP Poll" : "Add MP Poll",
      hintTitle: "",
      onChange: (p0) {},
      leading: Padding(
        padding: const EdgeInsets.only(right: 10),
        child: IconButton(
          onPressed: () {
            controller.isEditActive.value = false;
            controller.activePage.value = 0;
          },
          icon: Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    flex: 3,
                    child: ShadowWidget(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            "Poll Information",
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 6),
                          Divider(
                            height: 1,
                            color: Colors.grey.withValues(alpha: 0.2),
                          ),
                          SizedBox(height: 20),
                          _infoItem(
                            title: "Hop No",
                            child: CustomTextField(
                              controller: controller.hopNoController,
                              hintText: "Enter hop no",
                              borderColor: Colors.grey.withValues(alpha: 0.2),
                              fillColor: Colors.white,
                              isShadow: true,
                              shadowColor: Colors.grey.withValues(alpha: 0.2),
                              hintColor: Colors.grey,
                            ),
                          ),

                          ///select region
                          SizedBox(height: 20),
                          Text(
                            "Select Region",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              color: Colors.black.withValues(alpha: 0.6),
                            ),
                          ),
                          SizedBox(height: 4),
                          Obx(
                            () => CustomDropDown(
                              hintText: "Select Region",
                              selectedValue: controller.selectedRegion.value,
                              onChanged: (value) {
                                controller.selectedRegion.value = value;
                              },
                              item: controller.regionList.value,
                              borderColor: Colors.grey.withValues(alpha: 0.2),
                            ),
                          ),

                          ///select clan
                          SizedBox(height: 20),
                          Text(
                            "Select Clan",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              color: Colors.black.withValues(alpha: 0.6),
                            ),
                          ),
                          SizedBox(height: 4),
                          Obx(
                            () => CustomDropDown(
                              hintText: "Select Clan",
                              selectedValue: controller.selectedClan.value,
                              onChanged: (value) {
                                controller.selectedClan.value = value;
                              },
                              item: controller.clanList.value,
                              borderColor: Colors.grey.withValues(alpha: 0.2),
                            ),
                          ),

                          ///select mp section
                          SizedBox(height: 20),
                          Text(
                            "Select MP",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              color: Colors.black.withValues(alpha: 0.6),
                            ),
                          ),
                          SizedBox(height: 4),
                          Obx(
                            () => DropdownButton2<MpModel?>(
                              isExpanded: true,
                              underline: const SizedBox(),
                              buttonStyleData: ButtonStyleData(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 0,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: Colors.grey.withValues(alpha: 0.4),
                                  ),
                                ),
                              ),
                              hint: Text(
                                "Select MP",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Theme.of(context).hintColor,
                                ),
                              ),
                              value: null,
                              onChanged: (value) {
                                if (value == null) return;
                                var data = controller.selectedMpList
                                    .where((item) => item.id == value.id)
                                    .toList();
                                if (data.isEmpty) {
                                  controller.selectedMpList.add(value);
                                } else {
                                  Utils.showSnackBar(
                                    message: "This mp already selected",
                                  );
                                }
                              },
                              dropdownSearchData: DropdownSearchData(
                                searchController: controller.searchController,
                                searchInnerWidgetHeight: 50,
                                searchInnerWidget: Container(
                                  height: 50,
                                  padding: const EdgeInsets.only(
                                    top: 8,
                                    bottom: 4,
                                    right: 8,
                                    left: 8,
                                  ),
                                  child: TextFormField(
                                    expands: true,
                                    maxLines: null,
                                    controller: controller.searchController,
                                    decoration: InputDecoration(
                                      isDense: true,
                                      contentPadding:
                                          const EdgeInsets.symmetric(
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
                                  return item.value!.name
                                      .toLowerCase()
                                      .contains(searchValue.toLowerCase());
                                },
                              ),
                              items: controller.mpList
                                  .map(
                                    (item) => DropdownMenuItem(
                                      value: item,
                                      child: Text(
                                        item.name,
                                        style: const TextStyle(fontSize: 14),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),

                          SizedBox(height: 40),
                          CustomButton(
                            onTap: () {
                              controller.addPoll();
                            },
                            title: "Save Data",
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(width: 14),
                  Expanded(
                    flex: 2,
                    child: ShadowWidget(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Selected MP List",
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 6),
                          Divider(
                            height: 1,
                            color: Colors.grey.withValues(alpha: 0.2),
                          ),
                          SizedBox(height: 20),
                          Obx(
                            () => GridView.builder(
                              itemCount: controller.selectedMpList.length,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    mainAxisSpacing: 10,
                                    crossAxisSpacing: 10,
                                    childAspectRatio: 1.0,
                                  ),
                              itemBuilder: (context, index) {
                                var item = controller.selectedMpList[index];
                                return Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    ShadowWidget(
                                      child: SizedBox(
                                        width: double.infinity,
                                        child: Padding(
                                          padding: const EdgeInsets.all(6.0),
                                          child: Column(
                                            children: <Widget>[
                                              CustomImage(
                                                path: item.image,
                                                height: 100,
                                              ),
                                              Text(
                                                item.name,
                                                maxLines: 3,
                                                textAlign: TextAlign.center,
                                                style: TextStyle(
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                              SizedBox(height: 10),
                                              Text(
                                                "Clan : ${item.clan}",
                                                textAlign: TextAlign.center,
                                              ),
                                              Text(
                                                "Party : ${item.party}",
                                                textAlign: TextAlign.center,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),

                                    Positioned(
                                      right: -4,
                                      top: -4,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: Colors.grey.withValues(
                                              alpha: 0.2,
                                            ),
                                          ),
                                        ),
                                        child: IconButton(
                                          onPressed: () {
                                            controller.selectedMpList
                                                .removeWhere(
                                                  (e) => e.id == item.id,
                                                );
                                          },
                                          icon: Icon(
                                            Icons.close,
                                            color: Colors.black54,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoItem({required String title, required Widget child}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 13,
            color: Colors.black.withValues(alpha: 0.6),
          ),
        ),
        SizedBox(height: 4),
        child,
      ],
    );
  }
}
