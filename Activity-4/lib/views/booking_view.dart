import 'package:flutter/material.dart';

class BookingView extends StatefulWidget {
  @override
  _BookingViewState createState() => _BookingViewState();
}

class _BookingViewState extends State<BookingView> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();

  // Service checkboxes
  bool _soloPortrait = false;
  bool _groupPortrait = false;
  bool _eventCoverage = false;

  // Prices in PHP
  final Map<String, int> _servicePrices = {
    'Solo Portrait': 1500,
    'Group Portrait': 2500,
    'Event Coverage': 5000,
  };

  // Marketing switch
  bool _marketingOptIn = false;

  // Role dropdown
  String? _selectedRole;
  final List<String> _roles = ['Admin', 'Photographer', 'Client'];

  // Date and time picker
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  // Pay on-site checkbox (required)
  bool _payOnSite = false;

  // TextEditingController to display confirmation text
  final _confirmationController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _confirmationController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    DateTime now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 2),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  int _calculateTotal() {
    int total = 0;
    if (_soloPortrait) total += _servicePrices['Solo Portrait']!;
    if (_groupPortrait) total += _servicePrices['Group Portrait']!;
    if (_eventCoverage) total += _servicePrices['Event Coverage']!;
    return total;
  }

  void _submit() {
    if (!_soloPortrait && !_groupPortrait && !_eventCoverage) {
      _showSnackBar('Please select at least one service.');
      return;
    }

    if (_selectedRole == null) {
      _showSnackBar('Please select a role.');
      return;
    }

    if (_selectedDate == null) {
      _showSnackBar('Please pick a date.');
      return;
    }

    if (_selectedTime == null) {
      _showSnackBar('Please pick a time.');
      return;
    }

    if (!_payOnSite) {
      _showSnackBar('You must agree to pay on-site.');
      return;
    }

    if (_formKey.currentState!.validate()) {
      final booking = {
        'name': _nameController.text,
        'email': _emailController.text,
        'services': {
          'Solo Portrait': _soloPortrait,
          'Group Portrait': _groupPortrait,
          'Event Coverage': _eventCoverage,
        },
        'marketingOptIn': _marketingOptIn,
        'role': _selectedRole,
        'date': _selectedDate,
        'time': _selectedTime,
        'payOnSite': _payOnSite,
        'totalPrice': _calculateTotal(),
      };

      _generateReceipt(booking);
    }
  }

  void _generateReceipt(Map<String, dynamic> booking) {
    String servicesSelected = '';
    final services = booking['services'] as Map<String, bool>? ?? {};
    services.forEach((service, selected) {
      if (selected) servicesSelected += '   ✔️ $service\n';
    });

    final dateStr = booking['date'] != null
        ? '${booking['date'].month}/${booking['date'].day}/${booking['date'].year}'
        : 'N/A';
    final timeStr = booking['time'] != null
        ? (booking['time'] as TimeOfDay).format(context)
        : 'N/A';

    String receipt = '''
📸 Photography Booking Confirmation

Name:           ${booking['name']}
Email:          ${booking['email']}
Role:           ${booking['role']}

Selected Services:
$servicesSelected
Preferred Date:  $dateStr
Preferred Time:  $timeStr

Marketing Opt-in:  ${booking['marketingOptIn'] ? 'Yes' : 'No'}

Total Price (PHP): ₱${booking['totalPrice']}
Payment Method: Pay On-site
''';

    _confirmationController.text = receipt;
  }

  void _showSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Please enter your name.';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    if (value == null || !value.contains('@')) {
      return 'Please enter a valid email.';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final totalPrice = _calculateTotal();

    return Scaffold(
      appBar: AppBar(
        title: Text('Book a Photoshoot'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  // Name field
                  TextFormField(
                    controller: _nameController,
                    decoration: InputDecoration(labelText: 'Full Name'),
                    validator: _validateName,
                  ),
                  SizedBox(height: 12),

                  // Email field
                  TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(labelText: 'Email'),
                    validator: _validateEmail,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  SizedBox(height: 12),

                  // Services checkboxes with prices
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Select Services:',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  CheckboxListTile(
                    title: Text(
                        'Solo Portrait (₱${_servicePrices['Solo Portrait']})'),
                    value: _soloPortrait,
                    onChanged: (val) {
                      setState(() => _soloPortrait = val ?? false);
                    },
                  ),
                  CheckboxListTile(
                    title: Text(
                        'Group Portrait (₱${_servicePrices['Group Portrait']})'),
                    value: _groupPortrait,
                    onChanged: (val) {
                      setState(() => _groupPortrait = val ?? false);
                    },
                  ),
                  CheckboxListTile(
                    title: Text(
                        'Event Coverage (₱${_servicePrices['Event Coverage']})'),
                    value: _eventCoverage,
                    onChanged: (val) {
                      setState(() => _eventCoverage = val ?? false);
                    },
                  ),

                  // Pay On-site checkbox with total price display (required)
                  CheckboxListTile(
                    title: Row(
                      children: [
                        Text('Pay On-site'),
                        Spacer(),
                        Text(
                          'Total: ₱$totalPrice',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, color: Colors.green),
                        ),
                      ],
                    ),
                    value: _payOnSite,
                    onChanged: (val) {
                      setState(() => _payOnSite = val ?? false);
                    },
                  ),

                  // Marketing switch
                  SwitchListTile(
                    title: Text('Opt-in for marketing emails'),
                    value: _marketingOptIn,
                    onChanged: (val) {
                      setState(() => _marketingOptIn = val);
                    },
                  ),

                  // Role dropdown
                  DropdownButtonFormField<String>(
                    value: _selectedRole,
                    hint: Text('Select Role'),
                    items: _roles
                        .map((role) => DropdownMenuItem(
                              value: role,
                              child: Text(role),
                            ))
                        .toList(),
                    onChanged: (val) {
                      setState(() => _selectedRole = val);
                    },
                    validator: (val) =>
                        val == null ? 'Please select a role.' : null,
                  ),
                  SizedBox(height: 12),

                  // Date picker
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          _selectedDate == null
                              ? 'Pick a date'
                              : 'Date: ${_selectedDate!.month}/${_selectedDate!.day}/${_selectedDate!.year}',
                        ),
                      ),
                      TextButton(
                        onPressed: _pickDate,
                        child: Text('Select Date'),
                      ),
                    ],
                  ),

                  // Time picker
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          _selectedTime == null
                              ? 'Pick a time'
                              : 'Time: ${_selectedTime!.format(context)}',
                        ),
                      ),
                      TextButton(
                        onPressed: _pickTime,
                        child: Text('Select Time'),
                      ),
                    ],
                  ),

                  SizedBox(height: 24),

                  ElevatedButton(
                    onPressed: _submit,
                    child: Text('Reserve Booking'),
                  ),
                ],
              ),
            ),

            SizedBox(height: 24),

            // Confirmation / Receipt display
            if (_confirmationController.text.isNotEmpty)
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16),
                color: Colors.grey[200],
                child: SingleChildScrollView(
                  child: Text(
                    _confirmationController.text,
                    style: TextStyle(fontFamily: 'Courier', fontSize: 14),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
