import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:get/instance_manager.dart';
import 'package:searchfield/searchfield.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';
import '../../../../const/svg_images.dart';
import '../../controller/ecom_search_controller.dart';

class EcomDropDownSearch extends StatefulWidget {
  const EcomDropDownSearch({
    super.key,
  });

  @override
  State<EcomDropDownSearch> createState() => _EcomDropDownSearchState();
}

class _EcomDropDownSearchState extends State<EcomDropDownSearch> {
  final controller = Get.put(EcomSearchController());

  @override
  Widget build(BuildContext context) {
    return GetBuilder(
        init: controller,
        id: 'recentSearch',
        builder: (obj) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10),
            child: SearchField(
              marginColor: AppColor.white,
              onSearchTextChanged: (query) {
                controller.checkIsClear();
                final filter = obj.recentSearch
                    .where((element) => element.search?.toLowerCase().contains(query.toLowerCase()) == true)
                    .toList();
                return filter
                    .map((e) => SearchFieldListItem<String>(e.search ?? '',
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.history_toggle_off_rounded,
                                    color: AppColor.black.withOpacity(.15),
                                  ),
                                  const SizedBox(width: 18),
                                  text(
                                    text: e.search ?? '',
                                    size: 13,
                                    color: AppColor.black.withOpacity(.6),
                                    fontWeight: FontWeight.w300,
                                  ),
                                ],
                              ),
                              SvgPicture.string(SvgCodes.closeIconSvg)
                            ],
                          ),
                        )))
                    .toList();
              },
              textInputAction: TextInputAction.search,
              key: const Key('searchfield'),
              hint: "Find You Needed....",
              itemHeight: 50,
              controller: obj.searchController,
              searchInputDecoration: SearchInputDecoration(
                isCollapsed: false,
                prefixIcon: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: SvgPicture.string(
                    SvgCodes.searchSvg,
                    width: 20,
                    height: 20,
                  ),
                ),
                counterText: '',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: const BorderSide(
                    color: AppColor.white,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: const BorderSide(
                    color: AppColor.white,
                  ),
                ),
                disabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: const BorderSide(
                    color: AppColor.white,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                  borderSide: const BorderSide(
                    color: AppColor.white,
                  ),
                ),
                floatingLabelBehavior: FloatingLabelBehavior.never,

                fillColor: AppColor.white,
                filled: true,
                hintText: "Find You Needed....",
                hintStyle: TextStyle(
                  color: AppColor.black.withOpacity(.4),
                  fontWeight: FontWeight.w300,
                  fontSize: 14,
                ),
                // hintStyle: TextStyle(color: Colors.red)
              ),
              suggestionsDecoration: SuggestionDecoration(
                shadowColor: AppColor.transparent,
                color: AppColor.white,
                selectionColor: AppColor.white,
                padding: const EdgeInsets.all(16),
                border: Border.all(color: AppColor.white),
                borderRadius: const BorderRadius.all(
                  Radius.circular(10),
                ),
              ),
              suggestions: obj.recentSearch
                  .map((e) => SearchFieldListItem<String>(e.search ?? '',
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                // SvgPicture.string(SvgCodes.historySvg),
                                Icon(
                                  Icons.history_toggle_off_rounded,
                                  color: AppColor.black.withOpacity(.15),
                                ),
                                const SizedBox(width: 18),
                                text(
                                  text: e.search ?? '',
                                  size: 13,
                                  color: AppColor.black.withOpacity(.6),
                                  fontWeight: FontWeight.w300,
                                ),
                              ],
                            ),
                            SvgPicture.string(SvgCodes.closeIconSvg)
                          ],
                        ),
                      )))
                  .toList(),
              onSubmit: (p0) {
                controller.checkingSearch(context: context);
                FocusScope.of(context).unfocus();
              },
              onTapOutside: (p0) {
                FocusScope.of(context).unfocus();
              },
              suggestionState: Suggestion.expand,
              onSuggestionTap: (SearchFieldListItem<String> x) {
                controller.checkingSearch(context: context, value: x.searchKey);
                FocusScope.of(context).unfocus();
              },
            ),
          );
        });
  }
}
