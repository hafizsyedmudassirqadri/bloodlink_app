import 'package:bloodlink/constants/app_colors.dart';
import 'package:bloodlink/core/responsive.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bloodlink/controllers/create_blood_request_controller.dart';

class CreateBloodRequest extends StatelessWidget {
  CreateBloodRequest({super.key});

  final CreateBloodRequestController controller = Get.put(
    CreateBloodRequestController(),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Get.back();
          },
          icon: Icon(Icons.arrow_back),
        ),
        title: Text("Create Blood Request"),
        titleTextStyle: theme.textTheme.titleLarge,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: Responsive.h(context, 28)),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Responsive.w(context, 24),
                ),
                child: Obx(() {
                  return Row(
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            controller.selectRequestType(false);
                          },
                          child: Container(
                            height: Responsive.h(context, 36),
                            decoration: BoxDecoration(
                              color: controller.isEmergency.value
                                  ? theme.colorScheme.surface
                                  : AppColors.primary,
                              border: Border.all(
                                color: controller.isEmergency.value
                                    ? theme.colorScheme.outlineVariant
                                    : AppColors.primary,
                              ),
                              borderRadius: BorderRadius.circular(
                                Responsive.w(context, 25),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "Normal Request",
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: controller.isEmergency.value
                                      ? theme.colorScheme.onSurface
                                      : Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: Responsive.w(context, 12)),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            controller.selectRequestType(true);
                          },
                          child: Container(
                            height: Responsive.h(context, 36),
                            decoration: BoxDecoration(
                              color: controller.isEmergency.value
                                  ? AppColors.primary
                                  : theme.colorScheme.surface,
                              border: Border.all(
                                color: controller.isEmergency.value
                                    ? AppColors.primary
                                    : theme.colorScheme.outlineVariant,
                              ),

                              borderRadius: BorderRadius.circular(
                                Responsive.w(context, 25),
                              ),
                            ),
                            child: Center(
                              child: Text(
                                "Emergency (SOS)",
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: controller.isEmergency.value
                                      ? Colors.white
                                      : theme.colorScheme.onSurface,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ),

              SizedBox(height: Responsive.h(context, 24)),

              // Blood Selection
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Responsive.w(context, 24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Required Blood Group",
                      style: theme.textTheme.titleSmall,
                    ),

                    SizedBox(height: Responsive.h(context, 8)),
                    PopupMenuButton<String>(
                      onSelected: (group) {
                        controller.selectBloodGroup(group);
                      },
                      itemBuilder: (context) {
                        return [
                          for (final group in controller.bloodGroups)
                            PopupMenuItem<String>(
                              value: group,
                              child: Text(group),
                            ),
                        ];
                      },
                      child: Container(
                        width: double.infinity,
                        height: Responsive.h(context, 52),
                        padding: EdgeInsets.symmetric(
                          horizontal: Responsive.w(context, 16),
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface,
                          border: Border.all(
                            color: theme.colorScheme.outlineVariant,
                          ),
                          borderRadius: BorderRadius.circular(
                            Responsive.w(context, 12),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Obx(
                              () => Text(
                                controller.selectedBloodGroup.value,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onSurface,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Icon(Icons.keyboard_arrow_down),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: Responsive.h(context, 20)),

              // Units Selection
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Responsive.w(context, 24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Units Required", style: theme.textTheme.titleSmall),

                    SizedBox(height: Responsive.h(context, 8)),

                    PopupMenuButton<int>(
                      onSelected: (units) {
                        controller.selectUnits(units);
                      },
                      itemBuilder: (context) {
                        return [
                          for (final units in controller.unitOptions)
                            PopupMenuItem<int>(
                              value: units,
                              child: Text(
                                "$units ${units == 1 ? 'Unit' : 'Units'}",
                              ),
                            ),
                        ];
                      },
                      child: Container(
                        width: double.infinity,
                        height: Responsive.h(context, 52),
                        padding: EdgeInsets.symmetric(
                          horizontal: Responsive.w(context, 16),
                        ),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface,
                          border: Border.all(
                            color: theme.colorScheme.outlineVariant,
                          ),
                          borderRadius: BorderRadius.circular(
                            Responsive.w(context, 12),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Obx(() {
                              final units = controller.selectedUnits.value;

                              return Text(
                                "$units ${units == 1 ? 'Unit' : 'Units'}",
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.onSurface,
                                  fontWeight: FontWeight.w500,
                                ),
                              );
                            }),
                            Icon(
                              Icons.keyboard_arrow_down,
                              color: theme.colorScheme.onSurface,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Hospital Location
              SizedBox(height: Responsive.h(context, 20)),

              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Responsive.w(context, 24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Hospital / Location",
                      style: theme.textTheme.titleSmall,
                    ),

                    SizedBox(height: Responsive.h(context, 8)),

                    TextField(
                      controller: controller.hospitalController,
                      textInputAction: TextInputAction.done,

                      onSubmitted: (value) {
                        debugPrint("Selected Hospital: ${value.trim()}");
                      },
                      style: theme.textTheme.bodyMedium,
                      decoration: InputDecoration(
                        hintText: "Enter hospital name or location",
                        prefixIcon: Icon(Icons.location_on_outlined),
                        filled: true,
                        fillColor: theme.colorScheme.surface,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            Responsive.w(context, 12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: Responsive.h(context, 20)),

              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Responsive.w(context, 24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "City",
                      style: theme.textTheme.titleSmall,
                    ),

                    SizedBox(height: Responsive.h(context, 8)),

                    TextField(
                      controller: controller.cityController,
                      textCapitalization: TextCapitalization.words,
                      maxLength: 120,
                      style: theme.textTheme.bodyMedium,
                      decoration: InputDecoration(
                        hintText: "Enter city name",
                        prefixIcon: const Icon(Icons.location_city),
                        filled: true,
                        fillColor: theme.colorScheme.surface,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            Responsive.w(context, 12),
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: Responsive.h(context, 20)),
                    Text("Need Before", style: theme.textTheme.titleSmall),

                    SizedBox(height: Responsive.h(context, 8)),

                    Row(
                      children: [
                        // Date Container
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              controller.pickDate(context);
                            },
                            child: Container(
                              height: Responsive.h(context, 52),
                              padding: EdgeInsets.symmetric(
                                horizontal: Responsive.w(context, 12),
                              ),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.surface,
                                border: Border.all(
                                  color: theme.colorScheme.outlineVariant,
                                ),
                                borderRadius: BorderRadius.circular(
                                  Responsive.w(context, 12),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.calendar_today_outlined,
                                    size: Responsive.w(context, 18),
                                    color: theme.colorScheme.onSurface,
                                  ),
                                  SizedBox(width: Responsive.w(context, 8)),
                                  Expanded(
                                    child: Obx(() {
                                      final date =
                                          controller.selectedDate.value;

                                      return Text(
                                        date == null
                                            ? "Select Date"
                                            : "${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}",
                                        overflow: TextOverflow.ellipsis,
                                        style: theme.textTheme.bodyMedium,
                                      );
                                    }),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        // Gap Between Date & Time
                        SizedBox(width: Responsive.w(context, 12)),

                        // Time Container
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              controller.pickTime(context);
                            },
                            child: Container(
                              height: Responsive.h(context, 52),
                              padding: EdgeInsets.symmetric(
                                horizontal: Responsive.w(context, 12),
                              ),
                              decoration: BoxDecoration(
                                color: theme.colorScheme.surface,
                                border: Border.all(
                                  color: theme.colorScheme.outlineVariant,
                                ),
                                borderRadius: BorderRadius.circular(
                                  Responsive.w(context, 12),
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.access_time_outlined,
                                    size: Responsive.w(context, 18),
                                    color: theme.colorScheme.onSurface,
                                  ),
                                  SizedBox(width: Responsive.w(context, 8)),
                                  Expanded(
                                    child: Obx(() {
                                      final time =
                                          controller.selectedTime.value;

                                      if (time == null) {
                                        return Text(
                                          "Select Time",
                                          overflow: TextOverflow.ellipsis,
                                          style: theme.textTheme.bodyMedium,
                                        );
                                      }

                                      final hour = time.hourOfPeriod == 0
                                          ? 12
                                          : time.hourOfPeriod;

                                      final minute = time.minute
                                          .toString()
                                          .padLeft(2, '0');

                                      final period = time.period == DayPeriod.am
                                          ? "AM"
                                          : "PM";

                                      return Text(
                                        "${hour.toString().padLeft(2, '0')}:$minute $period",
                                        overflow: TextOverflow.ellipsis,
                                        style: theme.textTheme.bodyMedium,
                                      );
                                    }),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: Responsive.h(context, 20)),

              // Patient Details
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Responsive.w(context, 24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Patient Details", style: theme.textTheme.titleSmall),

                    SizedBox(height: Responsive.h(context, 8)),

                    TextField(
                      controller: controller.patientDetailsController,
                      maxLines: 3,
                      minLines: 3,
                      keyboardType: TextInputType.multiline,
                      textInputAction: TextInputAction.newline,
                      style: theme.textTheme.bodyMedium,
                      decoration: InputDecoration(
                        hintText: "Enter patient name and relevant details...",
                        filled: true,
                        fillColor: theme.colorScheme.surface,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            Responsive.w(context, 12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: Responsive.h(context, 20)),

              // Contact Information
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Responsive.w(context, 24),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Contact Information",
                      style: theme.textTheme.titleSmall,
                    ),

                    SizedBox(height: Responsive.h(context, 8)),

                    TextField(
                      controller: controller.contactController,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.done,
                      style: theme.textTheme.bodyMedium,
                      decoration: InputDecoration(
                        hintText: "03XX XXXXXXX",
                        prefixIcon: Icon(Icons.phone_outlined),
                        filled: true,
                        fillColor: theme.colorScheme.surface,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            Responsive.w(context, 12),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: Responsive.h(context, 28)),

              // Create Blood Request Button
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: Responsive.w(context, 24),
                ),
                child: SizedBox(
                  width: double.infinity,
                  height: Responsive.h(context, 52),
                  child: Obx(() {
                    return ElevatedButton(
                      onPressed: controller.isSubmitting.value
                          ? null
                          : controller.createRequest,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(
                            Responsive.w(context, 12),
                          ),
                        ),
                      ),

                      child: controller.isSubmitting.value
                          ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                        ),
                      )
                          : Text(
                        "Create Blood Request",
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    );
                  }),
                ),
              ),

              SizedBox(height: Responsive.h(context, 24)),
            ],
          ),
        ),
      ),
    );
  }
}
