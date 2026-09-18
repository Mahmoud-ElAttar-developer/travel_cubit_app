import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:travel_cubit_app/Core/Utilies/app_text.dart';
import 'package:travel_cubit_app/Core/Utilies/colors.dart';

class ResponsiveButton extends StatelessWidget {
  final bool? isResponsive;
  final double? width;

  const ResponsiveButton({super.key, this.width = 120, this.isResponsive = false});

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Container(
        width: isResponsive == true ? double.maxFinite : width,
        height: 60,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: AppColors.mainColor,
        ),
        child: Row(
          mainAxisAlignment: isResponsive == true
              ? MainAxisAlignment.spaceBetween
              : MainAxisAlignment.center,
          children: [
            isResponsive == true
                ? Container(
                  margin: const EdgeInsets.only(left: 9,),
                  child: AppText(
                      text: "Book Trip Now",
                      color: Colors.white,
                      size: 14,
                    ),
                )
                : Container(),
            Image.asset("assets/button-one.png"),
          ],
        ),
      ),
    );
  }
}
