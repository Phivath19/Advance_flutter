
import 'package:blabla/ui/theme/theme.dart';
import 'package:blabla/ui/widgets/display/bla_divider.dart';
import 'package:flutter/material.dart';
import 'package:blabla/utils/date_time_utils.dart';
import '../../../../model/ride/locations.dart';
import '../../../../model/ride_pref/ride_pref.dart';
import 'ride_location_picker.dart';


/// Form for selecting ride preferences
class RidePrefForm extends StatefulWidget {
  final RidePref? initRidePref;

  const RidePrefForm({super.key, this.initRidePref});

  @override
  State<RidePrefForm> createState() => _RidePrefFormState();
}

class _RidePrefFormState extends State<RidePrefForm> {
  Location? departure;
  Location? arrival;
  late DateTime travelDate;
  late int seats;

  @override
  void initState() {
    super.initState();
    departure = widget.initRidePref?.departure;
    arrival = widget.initRidePref?.arrival;
    travelDate = widget.initRidePref?.departureDate ?? DateTime.now();
    seats = widget.initRidePref?.requestedSeats ?? 1;
  }


  void chooseDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: travelDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );

    if (picked != null && picked != travelDate) {
      setState(() => travelDate = picked);
    }
  }

  void pickLocation(bool isDeparture) async {
    final result = await Navigator.push<Location>(
      context,
      MaterialPageRoute(
        builder: (_) => RideLocationPicker(
          title: isDeparture ? 'Select departure' : 'Select arrival',
        ),
      ),
    );

    if (result != null) {
      setState(() {
        if (isDeparture) {
          departure = result;
        } else {
          arrival = result;
        }
      });
    }
  }

  void swapLocations() {
    if (departure == null || arrival == null) return;

    setState(() {
      final temp = departure;
      departure = arrival;
      arrival = temp;
    });
  }

  //ui

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: EdgeInsets.all(BlaSpacings.s),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _buildField(
                icon: Icons.circle_outlined,
                text: departure?.name ?? 'Leaving from',
                onPressed: () => pickLocation(true),
              ),
              const BlaDivider(),
              _buildField(
                icon: Icons.circle_outlined,
                text: arrival?.name ?? 'Going to',
                onPressed: () => pickLocation(false),
              ),
              const BlaDivider(),
              _buildField(
                icon: Icons.calendar_month,
                text: DateTimeUtils.formatDateTime(travelDate),
                onPressed: chooseDate,
              ),
              const BlaDivider(),
              _buildField(
                icon: Icons.people_alt,
                text: '$seats',
              ),
            ],
          ),
        ),
        Positioned(
          right: 10,
          top: 15,
          child: InkWell(
            onTap: swapLocations,
            child: Icon(
              Icons.swap_vert,
              color: BlaColors.primary,
              size: 22,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildField({
    required IconData icon,
    required String text,
    VoidCallback? onPressed,
  }) {
    return TextButton(
      onPressed: onPressed ?? () {},
      style: TextButton.styleFrom(padding: EdgeInsets.zero),
      child: ListTile(
        leading: Icon(icon, color: BlaColors.primary),
        title: Text(text, style: BlaTextStyles.body),
        contentPadding: EdgeInsets.zero,
      ),
    );
  }
}
