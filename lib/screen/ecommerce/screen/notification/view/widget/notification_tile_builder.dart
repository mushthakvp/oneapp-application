import 'package:flutter/material.dart';

import '../../../../../../const/colors.dart';
import '../../../../../../const/common_widgets.dart';

class NotificationTileBuilder extends StatelessWidget {
  final int listLength;
  const NotificationTileBuilder({
    super.key,
    required this.listLength,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
        padding: EdgeInsets.zero,
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) => Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColor.bgWhitish,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const CircleAvatar(
                          radius: 30,
                          backgroundImage: NetworkImage(
                            'https://s3-alpha-sig.figma.com/img/7b0a/9afa/3c14b97e68fec70974e0386868d004de?Expires=1731888000&Key-Pair-Id=APKAQ4GOSFWCVNEHN3O4&Signature=nftbTS9UuabcKuMFD9sOcPs3a12Rv8~SH4c-rxNLLVIyFvmkMQg1R8hxaxi0g3zVry5EogVxRfHnK7Ytxhh46YkYOUjIN20QkiguWUVLtvjct0GBM6P5kzw-twS3TNlAN5eTXtN4tug-bfKmsaeVUihIcqAnRPpBsYuUfADDeQPO8ncA9WlcQorD3m~btlTXyDr7T7zcuV8LgFbQ5kesK6HZXVX29-bS4n7JCwcxJ0AUkGcpGjRy9Ab8xEGzLJXxq3IRr9ogCSYfs-EdYOaRrn2-QuPMOxTJShpPmRuJHwgjRyGCPXrXGyZ4ORxSSEzVUprLeELCONpf4jGpXKQmcQ__',
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: text(
                            text: 'Still Interested in your Purchase ? Complete your order and get 15 % Discount at.',
                            size: 14,
                            maxLines: 3,
                            textAlign: TextAlign.left,
                            overFlow: TextOverflow.ellipsis,
                            color: AppColor.black,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  text(
                    text: '9:30 AM',
                    size: 10,
                    textAlign: TextAlign.left,
                    overFlow: TextOverflow.ellipsis,
                    color: AppColor.black.withOpacity(.4),
                    fontWeight: FontWeight.w400,
                  ),
                ],
              ),
            ),
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemCount: listLength);
  }
}
