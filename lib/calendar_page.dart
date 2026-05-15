import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:hijri/hijri_calendar.dart';
import 'package:intl/intl.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    // Tetapan bahasa kepada Arab (atau tempatan lain) untuk nama bulan Hijrah
    HijriCalendar.setLocal('ar');
  }

  @override
  Widget build(BuildContext context) {
    var selectedHijri = HijriCalendar.fromDate(_selectedDay ?? DateTime.now());
    var theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kalendar Masihi & Hijrah'),
        backgroundColor: const Color(0xFF12372A),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Tambah fungsi AR anda di sini
        },
        backgroundColor: const Color(0xFFF4B942), // Emas
        foregroundColor: const Color(0xFF12372A), // Emerald Green
        elevation: 4,
        shape: const CircleBorder(),
        child: const Icon(Icons.view_in_ar_rounded, size: 32),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomNavigationBar(context),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            decoration: const BoxDecoration(
              color: Color(0xFF12372A),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            width: double.infinity,
            child: Column(
              children: [
                Text(
                  DateFormat('dd MMMM yyyy', 'ms_MY').format(_selectedDay ?? DateTime.now()),
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${selectedHijri.hDay} ${selectedHijri.longMonthName} ${selectedHijri.hYear} H',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: const Color(0xFFF4B942),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: TableCalendar(
                  firstDay: DateTime(2000, 1, 1),
                  lastDay: DateTime(2050, 12, 31),
                  focusedDay: _focusedDay,
                  selectedDayPredicate: (day) {
                    return isSameDay(_selectedDay, day);
                  },
                  onDaySelected: (selectedDay, focusedDay) {
                    setState(() {
                      _selectedDay = selectedDay;
                      _focusedDay = focusedDay;
                    });
                  },
                  calendarFormat: CalendarFormat.month,
                  headerStyle: const HeaderStyle(
                    formatButtonVisible: false,
                    titleCentered: true,
                  ),
                  onPageChanged: (focusedDay) {
                    _focusedDay = focusedDay;
                  },
                  calendarBuilders: CalendarBuilders(
                    defaultBuilder: (context, day, focusedDay) {
                      return _buildCalendarCell(day, isSelected: false, isToday: false);
                    },
                    selectedBuilder: (context, day, focusedDay) {
                      return _buildCalendarCell(day, isSelected: true, isToday: false);
                    },
                    todayBuilder: (context, day, focusedDay) {
                      return _buildCalendarCell(day, isSelected: false, isToday: true);
                    },
                    outsideBuilder: (context, day, focusedDay) {
                      return _buildCalendarCell(day, isSelected: false, isToday: false, isOutside: true);
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCalendarCell(DateTime day, {required bool isSelected, required bool isToday, bool isOutside = false}) {
    final hijriDate = HijriCalendar.fromDate(day);
    return Container(
      margin: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isSelected 
            ? const Color(0xFF12372A) 
            : isToday 
                ? const Color(0xFF0F766E).withOpacity(0.2) 
                : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
        border: isToday && !isSelected ? Border.all(color: const Color(0xFF0F766E), width: 1.5) : null,
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${day.day}',
              style: TextStyle(
                color: isSelected ? Colors.white : (isOutside ? Colors.grey : Colors.black87),
                fontWeight: isSelected || isToday ? FontWeight.bold : FontWeight.normal,
                fontSize: 16,
              ),
            ),
            Text(
              '${hijriDate.hDay}',
              style: TextStyle(
                color: isSelected ? const Color(0xFFF4B942) : (isOutside ? Colors.grey.shade400 : const Color(0xFF0F766E)),
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      color: Colors.white,
      elevation: 10,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            icon: const Icon(Icons.home_rounded),
            color: Colors.grey.shade400, // Warna tidak aktif
            onPressed: () {
              Navigator.pop(context); // Kembali ke HomePage
            },
          ),
          IconButton(
            icon: const Icon(Icons.calendar_month_rounded),
            color: const Color(0xFF12372A), // Warna aktif
            onPressed: () {},
          ),
          const SizedBox(width: 48), // Ruang untuk FloatingActionButton
          IconButton(
            icon: const Icon(Icons.menu_book_rounded),
            color: Colors.grey.shade400,
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.person_rounded),
            color: Colors.grey.shade400,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}