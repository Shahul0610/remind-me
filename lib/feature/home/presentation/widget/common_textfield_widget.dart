// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';

// class CommonTextfield extends StatelessWidget {
//   const CommonTextfield({
//     super.key,
//     this.icon,
//     this.title,
//     this.hintText,
//     this.maxLines,
//   });
//   final IconData? icon;
//   final String? title;
//   final String? hintText;
//   final int? maxLines;

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         20.verticalSpace,
//         Row(
//           children: [
//             Icon(icon, color: Colors.purple, size: 16),
//             7.horizontalSpace,
//             Text(
//               title ?? '',
//               style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
//             ),
//           ],
//         ),
//         10.verticalSpace,
//         TextFormField(
//           maxLines: maxLines,
//           decoration: InputDecoration(
//             hintText: hintText ?? '',
//             focusColor: Colors.purple,
//             focusedBorder: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//               borderSide: const BorderSide(color: Colors.purple, width: 2),
//             ),
//             border: OutlineInputBorder(
//               borderRadius: BorderRadius.circular(10),
//               borderSide: BorderSide(color: Colors.blue, width: 2),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonTextfield extends StatelessWidget {
  const CommonTextfield({
    super.key,
    this.icon,
    this.title,
    this.hintText,
    this.maxLines = 1,
    this.trailingIcon,
    this.onTrailingTap,
    this.controller,
    this.validator,
    this.keyboardType,
    this.showCursor = false,
  });

  final IconData? icon;
  final String? title;
  final String? hintText;
  final int maxLines;
  final bool showCursor ;
  final IconData? trailingIcon;
  final VoidCallback? onTrailingTap;

  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        20.verticalSpace,
        if (title != null)
          Row(
            children: [
              if (icon != null) ...[
                Icon(icon, color: Colors.purple, size: 16),
                7.horizontalSpace,
              ],
              Text(
                title!,
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        10.verticalSpace,
        TextFormField(
          showCursor:showCursor ,
          controller: controller,
          validator: validator,
          keyboardType: keyboardType,
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hintText ?? '',
            suffixIcon: trailingIcon != null
                ? IconButton(
                    icon: Icon(trailingIcon, color: Colors.purple),
                    onPressed: onTrailingTap,
                  )
                : null,
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: const BorderSide(color: Colors.purple, width: 2),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: const BorderSide(color: Colors.blue, width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
