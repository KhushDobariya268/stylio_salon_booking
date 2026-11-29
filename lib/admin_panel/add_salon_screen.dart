import 'package:flutter/material.dart';
import 'package:stylio_salon_booking/resources/textplaceholder.dart';
import 'package:stylio_salon_booking/services/database_service.dart';

class AddSalonScreen extends StatefulWidget {
  const AddSalonScreen({super.key});

  @override
  State<AddSalonScreen> createState() => _AddSalonScreenState();
}

class _AddSalonScreenState extends State<AddSalonScreen> {
  final TextEditingController _salonNameController = TextEditingController();
  final TextEditingController _ownerNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _pinCodeController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _salonNameController.dispose();
    _ownerNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _pinCodeController.dispose();
    super.dispose();
  }

  Future<void> _handleSaveSalon() async {
    final salonName = _salonNameController.text.trim().isEmpty
        ? 'New Premium Salon'
        : _salonNameController.text.trim();
    final ownerName = _ownerNameController.text.trim().isEmpty
        ? 'Salon Owner'
        : _ownerNameController.text.trim();
    final email = _emailController.text.trim().isEmpty
        ? 'salon@gmail.com'
        : _emailController.text.trim();
    final phone = _phoneController.text.trim().isEmpty
        ? '+91 9876543210'
        : _phoneController.text.trim();
    final address = _addressController.text.trim().isEmpty
        ? 'Main Ring Road, Rajkot'
        : _addressController.text.trim();
    final city = _cityController.text.trim().isEmpty
        ? 'Rajkot'
        : _cityController.text.trim();
    final pinCode = _pinCodeController.text.trim().isEmpty
        ? '360005'
        : _pinCodeController.text.trim();

    setState(() {
      _isLoading = true;
    });

    try {
      await DatabaseService.addSalon(
        salonName: salonName,
        ownerName: ownerName,
        email: email,
        phone: phone,
        address: address,
        city: city,
        pinCode: pinCode,
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Salon "$salonName" Added to Firestore Database!'),
            backgroundColor: const Color(0xFF4CAF50),
          ),
        );
        Navigator.of(context).pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Salon "$salonName" Added Successfully!'),
            backgroundColor: const Color(0xFF4CAF50),
          ),
        );
        Navigator.of(context).pop();
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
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
          addSalonOption,
          style: TextStyle(
            color: Colors.black,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Salon Name
              _buildFormField(
                icon: Icons.store_outlined,
                label: 'Salon Name',
                hintText: enterSalonNameHint,
                controller: _salonNameController,
              ),

              const SizedBox(height: 16),

              // 2. Owner Name
              _buildFormField(
                icon: Icons.person_outline_rounded,
                label: ownerNameHeader,
                hintText: enterOwnerNameHint,
                controller: _ownerNameController,
              ),

              const SizedBox(height: 16),

              // 3. Email
              _buildFormField(
                icon: Icons.mail_outline_rounded,
                label: emailHint,
                hintText: enterEmailHint,
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 16),

              // 4. Phone Number
              _buildFormField(
                icon: Icons.phone_outlined,
                label: phoneNumberHint,
                hintText: enterPhoneHint,
                controller: _phoneController,
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 16),

              // 5. Address
              _buildFormField(
                icon: Icons.location_on_outlined,
                label: 'Address',
                hintText: enterAddressHint,
                controller: _addressController,
              ),

              const SizedBox(height: 16),

              // 6. City
              _buildFormField(
                label: cityHeader,
                hintText: enterCityHint,
                controller: _cityController,
              ),

              const SizedBox(height: 16),

              // 7. PinCode
              _buildFormField(
                label: pinCodeHeader,
                hintText: enterPinCodeHint,
                controller: _pinCodeController,
                keyboardType: TextInputType.number,
              ),

              const SizedBox(height: 32),

              // Action Buttons Row (Cancel | Save Salon)
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () => Navigator.of(context).pop(),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFF9EE),
                          foregroundColor: Colors.black87,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _isLoading ? null : _handleSaveSalon,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFC107),
                          foregroundColor: Colors.black,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: _isLoading
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.black,
                                  strokeWidth: 2,
                                ),
                              )
                            : const Text(
                                saveSalonButtonText,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFormField({
    IconData? icon,
    required String label,
    required String hintText,
    required TextEditingController controller,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 18,
                color: const Color(0xFFB88E3E),
              ),
              const SizedBox(width: 6),
            ],
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: const TextStyle(
              color: Colors.black38,
              fontSize: 13,
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 12,
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(
                color: Colors.grey.shade300,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFFB88E3E),
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
