import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:my_college/blocs/theme_blocs/theme_blocs_bloc.dart';
import 'package:my_college/blocs/theme_blocs/theme_blocs_event.dart';
import 'package:my_college/core/colors/app_colors.dart';
import 'package:my_college/core/theme/app_theme.dart';
import 'package:my_college/main.dart';
import 'package:my_college/model/form/form_operation_model.dart';
import 'package:my_college/model/profile/get_profile_info/profile_response_model.dart';
import 'package:my_college/model/profile/update_profile/update_profile_info_model.dart';
import 'package:my_college/pages/groups/info_interviews_page.dart';
import 'package:my_college/services/profile_service.dart';
import 'package:my_college/widget/profile/inquiry_textfiled_widget.dart';
import 'package:my_college/widget/show_overlay_message.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  ProfileResponseModel? profileResponseModel;
  bool isEditing = false;
  final ImagePicker _picker = ImagePicker();
  final token = prefs.getString('token') ?? '';
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController phoneController;
  late TextEditingController birthDateController;
  String? selectedGovernorate;
  ProfileResponseModel? profileData;
  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    emailController = TextEditingController();
    phoneController = TextEditingController();
    birthDateController = TextEditingController();
    _loadProfile();
  }

  void _loadProfile() async {
    final profile = await ProfileService().getProfileInfo(token);

    setState(() {
      profileData = profile;
      nameController.text = profile.main.name;
      emailController.text = profile.main.email;
      phoneController.text = profile.main.phoneNumber;
      birthDateController.text = profile.main.birthDate;
      selectedGovernorate = profile.main.governorate;
    });
  }

  final List<String> governorates = const [
    'دمشق',
    'ريف دمشق',
    'حلب',
    'حمص',
    'حماة',
    'اللاذقية',
    'طرطوس',
    'درعا',
    'السويداء',
    'القنيطرة',
    'الرقة',
    'دير الزور',
    'الحسكة',
    'إدلب',
  ];
  //String selectedGovernorate = "السويداء";

  final TextEditingController _msgCtrl = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inputTheme = Theme.of(context).inputDecorationTheme;
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 29),
            child: Container(
              decoration: BoxDecoration(
                color: isDark ? AppColors.textLightBlack : AppColors.lightWithe,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    spreadRadius: 1,
                    blurRadius: 3,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                textDirection: TextDirection.rtl,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 12, bottom: 14),
                    child: Text(
                      "الملف الشخصي",
                      style: TextStyle(
                          fontSize: 38,
                          fontWeight: FontWeight.bold,
                          color: isDark
                              ? AppColors.textDarkTheme
                              : AppColors.textLightBlack),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Row(
                        textDirection: TextDirection.rtl,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Expanded(
                            flex: 1,
                            child: Align(
                              alignment: Alignment.topRight,
                              child: SizedBox(
                                height: 140,
                                child: Stack(
                                  alignment: Alignment.bottomRight,
                                  children: [
                                    Builder(
                                      builder: (context) {
                                        final img =
                                            profileData?.head.profileImage;
                                        if (img == null) {
                                          return ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            child: SizedBox(
                                              height: 98,
                                              width: 100,
                                              child: Image.asset(
                                                isDark
                                                    ? "lib/assets/images/dark/non_photo_dark.jpg"
                                                    : "lib/assets/images/light/non_photo.jpg",
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          );
                                        } else if (img.startsWith("http")) {
                                          return ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            child: SizedBox(
                                              height: 98,
                                              width: 100,
                                              child: Image.network(
                                                img,
                                                fit: BoxFit.cover,
                                                errorBuilder: (context, error,
                                                    stackTrace) {
                                                  return const Icon(
                                                      Icons.broken_image,
                                                      color: Colors.red);
                                                },
                                              ),
                                            ),
                                          );
                                        } else {
                                          return ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            child: SizedBox(
                                              height: 98,
                                              width: 100,
                                              child: Image.file(
                                                File(img),
                                                fit: BoxFit.cover,
                                                errorBuilder: (context, error,
                                                    stackTrace) {
                                                  return const Icon(
                                                      Icons.broken_image,
                                                      color: Colors.red);
                                                },
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                    ),
                                    Positioned(
                                      child: GestureDetector(
                                        onTap: () async {
                                          final picked =
                                              await _picker.pickImage(
                                                  source: ImageSource.gallery);
                                          if (picked == null) return;

                                          try {
                                            // تحديث فوري بالصورة المحلية
                                            setState(() {
                                              profileData =
                                                  profileData?.copyWith(
                                                head:
                                                    profileData!.head.copyWith(
                                                  profileImage: picked.path,
                                                ),
                                              );
                                            });

                                            final res = await ProfileService()
                                                .updateProfilePicture(
                                                    picked.path, token);
                                            if (!mounted) return;

                                            if (res.statusCode == 200) {
                                              final updatedProfile =
                                                  await ProfileService()
                                                      .getProfileInfo(token);
                                              if (!mounted) return;

                                              setState(() {
                                                profileData = updatedProfile;
                                              });

                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                const SnackBar(
                                                    content: Text(
                                                        "تم تحديث الصورة بنجاح")),
                                              );
                                            } else {
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                SnackBar(
                                                    content: Text(
                                                        "فشل التحديث: ${res.body}")),
                                              );
                                            }
                                          } catch (e) {
                                            if (!mounted) return;
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              const SnackBar(
                                                  content: Text(
                                                      "حصل خطأ أثناء رفع الصورة")),
                                            );
                                          }
                                        },
                                        child: Image.asset(
                                            "lib/assets/images/Group 3162.png"),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 3,
                            child: Padding(
                              padding: const EdgeInsets.only(right: 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(top: 8),
                                    child: Text(
                                      profileData?.head.welcome ?? "مرحباً بك",
                                      style: TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                          color: isDark
                                              ? AppColors.textDarkTheme
                                              : AppColors.textLightBlack),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Image.asset(
                                        "lib/assets/images/calendar-clock.png",
                                        width: 16,
                                        height: 16,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        (profileData?.head.registeredAt ??
                                                "غير محدد") +
                                            " :تاريخ التسجيل",
                                        style: const TextStyle(
                                            fontSize: 16, color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 1),
                                  Row(
                                    children: [
                                      Image.asset(
                                        "lib/assets/images/dice-d6.png",
                                        width: 16,
                                        height: 16,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        profileData?.head.role ?? "غير محدد",
                                        style: const TextStyle(
                                            fontSize: 16, color: Colors.grey),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 1),
                                  if (profileData?.head.isInCommittee ==
                                      false) ...[
                                    Row(
                                      children: [
                                        SvgPicture.asset(
                                          "lib/assets/images/hexagon-check.png",
                                          width: 16,
                                          height: 16,
                                          fit: BoxFit.cover,
                                        ),
                                        const SizedBox(width: 4),
                                        const Text(
                                          "غير محدد ",
                                          style: TextStyle(
                                              fontSize: 16,
                                              color: AppColors.red),
                                        ),
                                      ],
                                    ),
                                  ],
                                  if (profileData?.head.isInCommittee ==
                                      true) ...[
                                    Row(
                                      children: [
                                        Image.asset(
                                          "lib/assets/images/hexagon-check.png",
                                          width: 16,
                                          height: 16,
                                          fit: BoxFit.cover,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          profileData?.head.status ??
                                              "غير محدد ",
                                          style: TextStyle(
                                              fontSize: 16,
                                              color: AppColors.green),
                                        ),
                                      ],
                                    ),
                                  ] else ...[
                                    Row(
                                      children: [
                                        Image.asset(
                                          "lib/assets/images/hexagon-check.png",
                                          width: 16,
                                          height: 16,
                                          fit: BoxFit.cover,
                                        ),
                                        const SizedBox(width: 4),
                                        Text(
                                          profileData?.head.status ??
                                              "غير محدد ",
                                          style: TextStyle(
                                              fontSize: 16,
                                              color: AppColors.red),
                                        ),
                                      ],
                                    ),
                                  ]
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    textDirection: TextDirection.rtl,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20, vertical: 1),
                            decoration: BoxDecoration(
                                color: AppColors.yellowLight,
                                borderRadius: BorderRadius.circular(8)),
                            child: Center(
                                child: Text(
                              "تسجيل الخروج",
                              style: TextStyle(
                                  fontSize: 20,
                                  color: isDark
                                      ? AppColors.backSvgDark
                                      : AppColors.lightWithe),
                            )),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Divider(
                    indent: 40.0,
                    endIndent: 40.0,
                    thickness: 1,
                    color:
                        isDark ? AppColors.primaryDarkGrey : Colors.grey[200],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 14, top: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      textDirection: TextDirection.rtl,
                      children: [
                        SmallContainer(text: "اساسي"),
                        BlocBuilder<ThemeBloc, ThemeData>(
                          builder: (context, state) {
                            return Padding(
                              padding: const EdgeInsets.only(left: 12),
                              child: Switch(
                                value: state == AppTheme.darkTheme,
                                onChanged: (newTheme) {
                                  context.read<ThemeBloc>().add(ChangeTheme());
                                },
                                inactiveTrackColor: AppColors.profileTextFiled,
                                activeTrackColor: AppColors.navDarkGrey,
                                thumbIcon:
                                    MaterialStateProperty.resolveWith<Icon?>(
                                        (states) {
                                  if (states.contains(MaterialState.selected)) {
                                    return const Icon(Icons.dark_mode,
                                        color: Colors.lightBlue);
                                  }
                                  return const Icon(Icons.light_mode,
                                      color: Colors.yellow);
                                }),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          Row(
                            textDirection: TextDirection.rtl,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(right: 18),
                                      child: Text(
                                        "الاسم",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: isDark
                                              ? AppColors.textDarkTheme
                                              : AppColors.textLightBlack,
                                        ),
                                      ),
                                    ),
                                    buildTextField(nameController),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(right: 16),
                                      child: Text(
                                        "مكان الاقامة",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: isDark
                                              ? AppColors.textDarkTheme
                                              : AppColors.textLightBlack,
                                        ),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 4),
                                      child: Container(
                                        decoration: BoxDecoration(
                                          // color: inputTheme.fillColor ??
                                          //     const Color(0xFFF1F1F1),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: DropdownButtonFormField<String>(
                                          icon: Icon(
                                            Icons.keyboard_arrow_down,
                                            color: isDark
                                                ? AppColors.textfielcolor
                                                : AppColors.iconColor,
                                          ),
                                          iconEnabledColor: Colors.grey,
                                          dropdownColor: isDark
                                              ? AppColors.primaryDarkGrey
                                              : Colors.white,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(fontSize: 14),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                          value: selectedGovernorate,
                                          isExpanded: true,
                                          items: governorates
                                              .map((gov) => DropdownMenuItem(
                                                    value: gov,
                                                    child: Text(gov),
                                                  ))
                                              .toList(),
                                          onChanged: isEditing
                                              ? (newValue) {
                                                  setState(() {
                                                    selectedGovernorate =
                                                        newValue!;
                                                  });
                                                }
                                              : null,
                                          decoration: InputDecoration(
                                            contentPadding:
                                                const EdgeInsets.symmetric(
                                                    vertical: 8,
                                                    horizontal: 12),
                                            // hintStyle: Theme.of(context)
                                            //     .textTheme
                                            //     .bodySmall
                                            //     ?.copyWith(fontSize: 14),
                                            fillColor: inputTheme.fillColor,
                                            border: OutlineInputBorder(
                                              borderSide: BorderSide.none,
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    //buildTextField(locationController),
                                  ],
                                ),
                              )
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 16),
                                child: Text(
                                  "البريد الالكتروني",
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: isDark
                                        ? AppColors.textDarkTheme
                                        : AppColors.textLightBlack,
                                  ),
                                ),
                              ),
                              buildTextField(emailController),
                            ],
                          ),
                          Row(
                            textDirection: TextDirection.rtl,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(right: 16),
                                      child: Text(
                                        "رقم الهاتف",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: isDark
                                              ? AppColors.textDarkTheme
                                              : AppColors.textLightBlack,
                                        ),
                                      ),
                                    ),
                                    buildTextField(phoneController),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.only(right: 16),
                                      child: Text(
                                        "تاريخ الميلاد",
                                        style: TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: isDark
                                              ? AppColors.textDarkTheme
                                              : AppColors.textLightBlack,
                                        ),
                                      ),
                                    ),
                                    buildTextField(birthDateController),
                                  ],
                                ),
                              )
                            ],
                          ),

                          const SizedBox(height: 20),

                          // أزرار ثابتة
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              InkWell(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 37),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                        width: 2,
                                        color: isDark
                                            ? AppColors.primaryDarkBlue
                                            : AppColors.borderContainerBlueL,
                                      )),
                                  child: Text(
                                    "تعديل",
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: isDark
                                          ? AppColors.primaryDarkBlue
                                          : AppColors.borderContainerBlueL,
                                    ),
                                  ),
                                ),
                                onTap: () {
                                  setState(() {
                                    isEditing = true;
                                  });
                                },
                              ),
                              const SizedBox(width: 10),
                              InkWell(
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 39, vertical: 1),
                                  decoration: BoxDecoration(
                                    color: isDark
                                        ? AppColors.primaryDarkBlue
                                        : AppColors.borderContainerBlueL,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    "حفظ",
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: isDark
                                          ? AppColors.textLightBlack
                                          : AppColors.lightWithe,
                                    ),
                                  ),
                                ),
                                onTap: () {
                                  setState(() {
                                    isEditing = false;
                                  });
                                  final request = UpdateProfileRequest(
                                    phoneNumber: phoneController.text,
                                    birthDate: birthDateController.text,
                                    governorate:
                                        selectedGovernorate ?? "غير محدد",
                                  );

                                  showDialog(
                                    context: context,
                                    builder: (_) {
                                      return FutureBuilder<FormOperationModel>(
                                        future: ProfileService()
                                            .updateProfile(request, token),
                                        builder: (context, snapshot) {
                                          if (snapshot.connectionState ==
                                              ConnectionState.waiting) {
                                            return AlertDialog(
                                              backgroundColor: isDark
                                                  ? AppColors.secondaryDarkGrey
                                                  : AppColors.lightWithe,
                                              content: const SizedBox(
                                                height: 60,
                                                child: Center(
                                                    child:
                                                        CircularProgressIndicator()),
                                              ),
                                            );
                                          } else if (snapshot.hasError) {
                                            return AlertDialog(
                                              title: const Text("خطأ"),
                                              content: Text(
                                                  snapshot.error.toString()),
                                            );
                                          } else if (snapshot.hasData) {
                                            final result = snapshot.data!;
                                            return AlertDialog(
                                              backgroundColor: isDark
                                                  ? AppColors.secondaryDarkGrey
                                                  : AppColors.lightWithe,
                                              title: Text(
                                                textAlign: TextAlign.right,
                                                result.title,
                                                style: TextStyle(
                                                    color: isDark
                                                        ? AppColors
                                                            .primaryDarkBlue
                                                        : AppColors
                                                            .primaryLightBlue),
                                              ),
                                              content: Text(
                                                  textAlign: TextAlign.right,
                                                  result.body,
                                                  style: TextStyle(
                                                      color: isDark
                                                          ? AppColors
                                                              .textDarkTheme
                                                          : AppColors
                                                              .textLightGrey)),
                                            );
                                          }
                                          return const SizedBox();
                                        },
                                      );
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTextField(
    TextEditingController controller,
  ) {
    final bool isLockedField =
        controller == nameController || controller == emailController;

    final bool canEdit = isEditing && !isLockedField;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        readOnly: !canEdit,
        enabled: canEdit,
        style: TextStyle(
          color: isDark
              ? canEdit
                  ? AppColors.textDarkTheme
                  : AppColors.lightfield
              : canEdit
                  ? AppColors.lightfield
                  : AppColors.lightfield,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        // style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 14),
        decoration: InputDecoration(
          contentPadding:
              const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(20),
          ),
          filled: true,
          fillColor: Theme.of(context).inputDecorationTheme.fillColor,
        ),
      ),
    );
  }
}
