
import 'package:flutter/material.dart';

import 'room_list_page.dart';
import 'room_type.dart';
import 'validators.dart';

class BookingFormPage extends StatefulWidget {
  const BookingFormPage({super.key});

  @override
  State<BookingFormPage> createState() => _BookingFormPageState();
}

class _BookingFormPageState extends State<BookingFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  DateTime? _checkIn;
  double _guests = 2;
  RoomPreference _room = RoomPreference.double;
  bool _breakfast = false;
  bool _accepted = false;

  String? _dateError;
  String? _policyError;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();

    final picked = await showDatePicker(
      context: context,
      initialDate: _checkIn ?? now,
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
    );

    if (!mounted || picked == null) return;

    setState(() {
      _checkIn = picked;
      _dateError = null;
    });
  }

  void _submit() {
    final formIsValid = _formKey.currentState!.validate();

    final dateError = validateCheckIn(_checkIn);
    final policyError = validateAgreement(_accepted);

    setState(() {
      _dateError = dateError;
      _policyError = policyError;
    });

    if (!formIsValid ||
        dateError != null ||
        policyError != null) {
      return;
    }

    final guest = _nameController.text.trim();

    final checkInText =
        MaterialLocalizations.of(context)
            .formatShortDate(_checkIn!);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Booking saved for $guest')),
    );

    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => RoomListPage(
          preferred: _room,
          guests: _guests.round(),
          checkIn: checkInText,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final errorStyle = TextStyle(
      color: Theme.of(context).colorScheme.error,
      fontSize: 12,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book a Room'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 28,
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 650,
            ),
            child: Card(
              elevation: 3,
              color: Colors.white,
              shadowColor: const Color(0x3317324D),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Form(
                  key: _formKey,

                  // AC5: Revalidate fields as the user edits them.
                  autovalidateMode:
                      AutovalidateMode.onUserInteraction,

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.stretch,
                    children: [
                      // Hotel header
                      const Icon(
                        Icons.hotel_rounded,
                        size: 48,
                        color: Color(0xFF16A6A1),
                      ),
                      const SizedBox(height: 12),

                      const Text(
                        'Welcome to Your Stay',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF17324D),
                        ),
                      ),
                      const SizedBox(height: 6),

                      Text(
                        'Complete the details below to reserve your room.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 28),

                      // Guest Information
                      const Text(
                        'Guest Information',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF17324D),
                        ),
                      ),
                      const SizedBox(height: 14),

                      TextFormField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: 'Guest name',
                          prefixIcon:
                              Icon(Icons.person_outline),
                          border: OutlineInputBorder(),
                        ),
                        validator: validateName,
                      ),
                      const SizedBox(height: 16),

                      TextFormField(
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        decoration: const InputDecoration(
                          labelText: 'Phone number',
                          prefixIcon:
                              Icon(Icons.phone_outlined),
                          border: OutlineInputBorder(),
                        ),
                        validator: validatePhone,
                      ),
                      const SizedBox(height: 28),

                      // Reservation Details
                      const Text(
                        'Reservation Details',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF17324D),
                        ),
                      ),
                      const SizedBox(height: 14),

                      OutlinedButton.icon(
                        onPressed: _pickDate,
                        icon: const Icon(
                          Icons.calendar_month,
                        ),
                        label: Text(
                          _checkIn == null
                              ? 'Choose check-in date'
                              : MaterialLocalizations.of(context)
                                  .formatShortDate(_checkIn!),
                        ),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(
                            double.infinity,
                            52,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(14),
                          ),
                        ),
                      ),

                      if (_dateError != null)
                        Padding(
                          padding: const EdgeInsets.only(
                            top: 6,
                            left: 12,
                          ),
                          child: Text(
                            _dateError!,
                            style: errorStyle,
                          ),
                        ),

                      const SizedBox(height: 22),

                      // Guest quantity
                      Text(
                        'Number of guests: ${_guests.round()}',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      Slider(
                        value: _guests,
                        min: 1,
                        max: 6,
                        divisions: 5,
                        label: _guests.round().toString(),
                        onChanged: (value) {
                          setState(() {
                            _guests = value;
                          });
                        },
                      ),

                      const SizedBox(height: 12),

                      // Room preference
                      const Text(
                        'Preferred Room Type',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 10),

                      SegmentedButton<RoomPreference>(
                        segments: const [
                          ButtonSegment(
                            value: RoomPreference.single,
                            label: Text('Single'),
                            icon: Icon(Icons.single_bed),
                          ),
                          ButtonSegment(
                            value: RoomPreference.double,
                            label: Text('Double'),
                            icon: Icon(Icons.king_bed),
                          ),
                          ButtonSegment(
                            value: RoomPreference.family,
                            label: Text('Family'),
                            icon: Icon(Icons.family_restroom),
                          ),
                        ],
                        selected: {_room},
                        onSelectionChanged: (selection) {
                          setState(() {
                            _room = selection.first;
                          });
                        },
                      ),

                      const SizedBox(height: 12),

                      // Animation 1: Room selection transition
                      AnimatedSwitcher(
                        duration:
                            const Duration(milliseconds: 300),
                        transitionBuilder: (child, animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: const Offset(0.0, 0.2),
                                end: Offset.zero,
                              ).animate(animation),
                              child: child,
                            ),
                          );
                        },
                        child: Text(
                          switch (_room) {
                            RoomPreference.single =>
                              'Selected: Single Room',
                            RoomPreference.double =>
                              'Selected: Double Room',
                            RoomPreference.family =>
                              'Selected: Family Room',
                          },
                          key: ValueKey(_room),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xFF16A6A1),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // Animation 2: Breakfast selection
                      AnimatedContainer(
                        duration:
                            const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _breakfast
                              ? const Color(0xFFE0F5F3)
                              : Colors.white,
                          borderRadius:
                              BorderRadius.circular(14),
                          border: Border.all(
                            color: _breakfast
                                ? const Color(0xFF16A6A1)
                                : const Color(0xFFDCE4EC),
                            width: 1.5,
                          ),
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: SwitchListTile(
                            title: const Text(
                              'Include breakfast',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Text(
                              _breakfast
                                  ? 'Breakfast included in your stay'
                                  : 'Breakfast not selected',
                            ),
                            secondary: const Icon(
                              Icons.free_breakfast_outlined,
                              color: Color(0xFF16A6A1),
                            ),
                            value: _breakfast,
                            onChanged: (value) {
                              setState(() {
                                _breakfast = value;
                              });
                            },
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),

                      // Hotel policy
                      CheckboxListTile(
                        title: const Text(
                          'I accept the hotel policy',
                        ),
                        value: _accepted,
                        controlAffinity:
                            ListTileControlAffinity.leading,
                        contentPadding: EdgeInsets.zero,
                        onChanged: (value) {
                          setState(() {
                            _accepted = value ?? false;
                            _policyError = null;
                          });
                        },
                      ),

                      if (_policyError != null)
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 12,
                          ),
                          child: Text(
                            _policyError!,
                            style: errorStyle,
                          ),
                        ),

                      const SizedBox(height: 20),

                      // Reserve button
                      FilledButton.icon(
                        onPressed: _submit,
                        icon: const Icon(
                          Icons.check_circle_outline,
                        ),
                        label: const Text('Reserve'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
