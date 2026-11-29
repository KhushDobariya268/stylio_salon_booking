import 'package:flutter/material.dart';
import 'package:stylio_salon_booking/resources/textplaceholder.dart';
import 'package:stylio_salon_booking/services/database_service.dart';
import 'package:stylio_salon_booking/user_panel/booking_summary_screen.dart';
import 'package:stylio_salon_booking/user_panel/select_services_screen.dart';

class ChooseDateTimeScreen extends StatefulWidget {
  final List<ServiceModel> selectedServices;

  const ChooseDateTimeScreen({
    super.key,
    required this.selectedServices,
  });

  @override
  State<ChooseDateTimeScreen> createState() => _ChooseDateTimeScreenState();
}

class _ChooseDateTimeScreenState extends State<ChooseDateTimeScreen> {
  int _selectedDateIndex = 0;
  String _selectedTime = '10:00 AM';
  List<String> _bookedSlots = [];
  bool _isLoadingSlots = false;

  late final List<Map<String, String>> _dates;

  final List<String> _morningSlots = [
    '09:00 AM',
    '10:00 AM',
    '11:00 AM',
    '12:00 PM'
  ];
  final List<String> _afternoonSlots = [
    '01:00 PM',
    '02:00 PM',
    '03:00 PM',
    '04:00 PM'
  ];
  final List<String> _eveningSlots = [
    '05:00 PM',
    '06:00 PM',
    '07:00 PM',
    '08:00 PM'
  ];

  @override
  void initState() {
    super.initState();
    _dates = _generateDynamicDates();
    _fetchBookedSlotsForSelectedDate();
  }

  // Generate dynamic real-time dates starting from Today
  List<Map<String, String>> _generateDynamicDates() {
    final List<Map<String, String>> list = [];
    final now = DateTime.now();
    final dayNames = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    final monthNames = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];

    for (int i = 0; i < 7; i++) {
      final date = now.add(Duration(days: i));
      final dayStr = dayNames[date.weekday % 7];
      final dateNumStr = date.day.toString().padLeft(2, '0');
      final monthStr = monthNames[date.month - 1];
      final fullDate = '$dayStr,$dateNumStr $monthStr ${date.year}';

      list.add({
        'day': dayStr,
        'date': dateNumStr,
        'month': monthStr,
        'fullDate': fullDate,
      });
    }
    return list;
  }

  Future<void> _fetchBookedSlotsForSelectedDate() async {
    setState(() {
      _isLoadingSlots = true;
    });

    final selectedFullDate = _dates[_selectedDateIndex]['fullDate']!;
    final booked = await DatabaseService.getBookedSlots(
      salonName: stylioSalonName,
      date: selectedFullDate,
    );

    if (mounted) {
      setState(() {
        _bookedSlots = booked;
        _isLoadingSlots = false;

        // If currently selected time is full, reset selection to first available time slot
        if (_bookedSlots.contains(_selectedTime)) {
          final allSlots = [
            ..._morningSlots,
            ..._afternoonSlots,
            ..._eveningSlots
          ];
          final firstAvailable = allSlots.firstWhere(
            (s) => !_bookedSlots.contains(s),
            orElse: () => '',
          );
          _selectedTime = firstAvailable;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          chooseDateTimeTitle,
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Horizontal Dynamic Date Selector
                    SizedBox(
                      height: 76,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _dates.length,
                        separatorBuilder: (context, index) =>
                            const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final item = _dates[index];
                          final isSelected = index == _selectedDateIndex;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedDateIndex = index;
                              });
                              _fetchBookedSlotsForSelectedDate();
                            },
                            child: Container(
                              width: 58,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 6, horizontal: 2),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFFC79C52)
                                    : const Color(0xFFFFF9EE),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    item['day']!,
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w600,
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black87,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    item['date']!,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    item['month']!,
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.black87,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 24),

                    if (_isLoadingSlots)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(20.0),
                          child: CircularProgressIndicator(
                            color: Color(0xFFC79C52),
                          ),
                        ),
                      )
                    else ...[
                      // Morning Slots
                      _buildTimeSection(morningTitle, _morningSlots),

                      const SizedBox(height: 20),

                      // Afternoon Slots
                      _buildTimeSection(afternoonTitle, _afternoonSlots),

                      const SizedBox(height: 20),

                      // Evening Slots
                      _buildTimeSection(eveningTitle, _eveningSlots),
                    ],

                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            // Bottom Continue Button
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _selectedTime.isEmpty
                      ? null
                      : () {
                          final selectedFullDate =
                              _dates[_selectedDateIndex]['fullDate']!;
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => BookingSummaryScreen(
                                selectedServices: widget.selectedServices,
                                selectedDate: selectedFullDate,
                                selectedTime: _selectedTime,
                              ),
                            ),
                          );
                        },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFC79C52),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        continueButtonText,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeSection(String title, List<String> times) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: times.map((time) {
            final isFull = _bookedSlots.contains(time);
            final isSelected = time == _selectedTime;

            return GestureDetector(
              onTap: isFull
                  ? () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                              'This time slot is FULL! Please select another time.'),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    }
                  : () {
                      setState(() {
                        _selectedTime = time;
                      });
                    },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: isFull
                      ? Colors.grey.shade300
                      : (isSelected
                          ? const Color(0xFFC79C52)
                          : const Color(0xFFFFF9EE)),
                  borderRadius: BorderRadius.circular(8),
                  border: isFull
                      ? Border.all(color: Colors.grey.shade400)
                      : null,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      time,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.w500,
                        color: isFull
                            ? Colors.grey.shade600
                            : (isSelected ? Colors.white : Colors.black87),
                        decoration:
                            isFull ? TextDecoration.lineThrough : null,
                      ),
                    ),
                    if (isFull) ...[
                      const SizedBox(width: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 1),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'FULL',
                          style: TextStyle(
                            fontSize: 8,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
