import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:somali_web/core/utils.dart';
import 'package:somali_web/data/model/president_model.dart';
import 'package:somali_web/module/add_poll/controller/add_poll_controller.dart';
import 'package:somali_web/widgets/custom_image.dart';
import '../../core/app_color.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_drop_down.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/section_body.dart';
import '../../widgets/shadow_widget.dart';

class AddPollPage extends GetView<AddPollController> {
  const AddPollPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SectionBody(
      title: "Add Poll",
      hintTitle: "Search here",

      onChange: (value) {},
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
                            title: "Poll Name",
                            child: CustomTextField(
                              controller: controller.pollNameController,
                              hintText: "Enter poll name",
                              borderColor: Colors.grey.withValues(alpha: 0.2),
                              fillColor: Colors.white,
                              isShadow: true,
                              shadowColor: Colors.grey.withValues(alpha: 0.2),
                              hintColor: Colors.grey,
                            ),
                          ),
                          SizedBox(height: 20),
                          Text(
                            "Select President",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              color: Colors.black.withValues(alpha: 0.6),
                            ),
                          ),
                          SizedBox(height: 4),
                          Obx(
                            () => DropdownButton2<PresidentModel?>(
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
                                "Select President",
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
                                    message: "This president already selected",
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
                                  return item.value.toString().contains(
                                    searchValue,
                                  );
                                },
                              ),
                              items: controller.presidentList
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
                            "Selected President List",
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
                                    childAspectRatio: 0.8,
                                  ),
                              itemBuilder: (context, index) {
                                var item = controller.selectedMpList[index];
                                return ShadowWidget(
                                  child: Padding(
                                    padding: const EdgeInsets.all(6.0),
                                    child: Column(
                                      children: <Widget>[
                                        CustomImage(path: null, height: 100),
                                        Text(
                                          item.name,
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
