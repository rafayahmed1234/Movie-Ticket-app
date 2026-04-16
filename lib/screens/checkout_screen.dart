import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:movie_ticket_app/models/movie_model.dart';
import 'package:movie_ticket_app/screens/ticket_detail_screen.dart';
import 'package:movie_ticket_app/widgets/custom_button.dart';
import 'package:movie_ticket_app/utils/responsive_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CheckoutScreen extends StatefulWidget {
  final double totalAmount;
  final List<String> selectedSeats;
  final Movie movie;
  final String date;
  final String time;

  const CheckoutScreen({
    super.key,
    required this.totalAmount,
    required this.selectedSeats,
    required this.movie,
    required this.date,
    required this.time,
  });

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _selectedPaymentIndex = 0;

  List<Map<String, dynamic>> _paymentMethods = [
    {
      'iconType': 'wallet',
      'label': 'Wallet',
    },
    {
      'iconType': 'card',
      'label': 'Mastercard ******0312',
    },
    {
      'iconType': 'bank',
      'label': 'BIDV ******4544',
    },
  ];

  @override
  void initState() {
    super.initState();
    _loadSavedCards();
  }

  Future<void> _loadSavedCards() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? cardsJson = prefs.getString('movie_ticket_app_saved_cards');
      
      if (cardsJson != null) {
        final List<dynamic> decoded = jsonDecode(cardsJson);
        final List<Map<String, dynamic>> loadedCards = decoded.map((item) {
          return Map<String, dynamic>.from(item);
        }).toList();

        if (loadedCards.isNotEmpty) {
          setState(() {
            _paymentMethods = loadedCards;
            _selectedPaymentIndex = prefs.getInt('movie_ticket_app_selected_payment_index') ?? 0;
            
            if (_selectedPaymentIndex >= _paymentMethods.length) {
              _selectedPaymentIndex = 0;
            }
          });
        }
      }
    } catch (e) {
      debugPrint('Error loading saved cards: $e');
    }
  }

  Future<void> _saveCards() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String cardsJson = jsonEncode(_paymentMethods);
      
      await prefs.setString('movie_ticket_app_saved_cards', cardsJson);
      await prefs.setInt('movie_ticket_app_selected_payment_index', _selectedPaymentIndex);
    } catch (e) {
      debugPrint('Error saving cards: $e');
    }
  }

  IconData _getIconFromType(String type) {
    switch (type) {
      case 'wallet':
        return Icons.account_balance_wallet_outlined;
      case 'bank':
        return Icons.account_balance_outlined;
      case 'card':
      default:
        return Icons.credit_card;
    }
  }

  @override
  Widget build(BuildContext context) {
        final hPad = ResponsiveHelper.horizontalPadding(context);

    return Scaffold(
      backgroundColor: const Color(0xFF15181D),
      body: ResponsiveWrapper(
        backgroundColor: const Color(0xFF15181D),
        child: Stack(
          children: [
            // Background
            Positioned.fill(
              child: Image.asset(
                'assets/images/background.png',
                fit: BoxFit.cover,
              ),
            ),

            SafeArea(
              child: Column(
                children: [
                  _buildHeader(context),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: ResponsiveHelper.h(context, 20)),

                          // Customer Information
                          _buildSectionTitle('Customer infomation'),
                          SizedBox(height: ResponsiveHelper.h(context, 14)),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: hPad),
                            child: _buildCustomerInfoCard(),
                          ),
                          SizedBox(height: ResponsiveHelper.h(context, 30)),

                          // Select Payment Method
                          _buildSectionTitle('Select payment method'),
                          SizedBox(height: ResponsiveHelper.h(context, 14)),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: hPad),
                            child: _buildPaymentMethodsCard(),
                          ),
                          SizedBox(height: ResponsiveHelper.h(context, 30)),

                          // Transaction
                          _buildSectionTitle('Transaction'),
                          SizedBox(height: ResponsiveHelper.h(context, 14)),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: hPad),
                            child: _buildTransactionCard(),
                          ),
                          SizedBox(height: ResponsiveHelper.h(context, 30)),
                        ],
                      ),
                    ),
                  ),

                  // Confirm Button
                  _buildConfirmButton(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── Header ──────────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
        return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: ResponsiveHelper.horizontalPadding(context),
          vertical: ResponsiveHelper.h(context, 12)),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                height: ResponsiveHelper.w(context, 42),
                width: ResponsiveHelper.w(context, 42),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                  size: ResponsiveHelper.w(context, 18),
                ),
              ),
            ),
          ),
          Text(
            'Check Out',
            style: GoogleFonts.kanit(
              color: Colors.white,
              fontSize: ResponsiveHelper.sp(context, 22),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  // ─── Section Title ───────────────────────────────────────
  Widget _buildSectionTitle(String title) {
        return Padding(
      padding: EdgeInsets.symmetric(horizontal: ResponsiveHelper.horizontalPadding(context)),
      child: Text(
        title,
        style: GoogleFonts.kanit(
          color: Colors.white,
          fontSize: ResponsiveHelper.sp(context, 18),
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // ─── Customer Information Card ───────────────────────────
  Widget _buildCustomerInfoCard() {
        return Container(
      padding: EdgeInsets.all(ResponsiveHelper.w(context, 18)),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2128).withOpacity(0.85),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFF6B027).withOpacity(0.35),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildInfoField('FULL NAME', 'Pham Huynh Tho'),
          _buildFieldDivider(),
          _buildInfoField('PHONE', '0869 913 869'),
          _buildFieldDivider(),
          _buildInfoField('EMAIL', 'thouxir@gmail.com'),
        ],
      ),
    );
  }

  Widget _buildInfoField(String label, String value) {
        return Padding(
      padding: EdgeInsets.symmetric(vertical: ResponsiveHelper.h(context, 8)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.kanit(
              color: Colors.white.withOpacity(0.4),
              fontSize: ResponsiveHelper.sp(context, 12),
              fontWeight: FontWeight.w400,
              letterSpacing: 0.5,
            ),
          ),
          SizedBox(height: ResponsiveHelper.h(context, 4)),
          Text(
            value,
            style: GoogleFonts.kanit(
              color: Colors.white,
              fontSize: ResponsiveHelper.sp(context, 15),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFieldDivider() {
    return Divider(
      color: Colors.white.withOpacity(0.08),
      height: 1,
      thickness: 1,
    );
  }

  // ─── Payment Methods ─────────────────────────────────────
  Widget _buildPaymentMethodsCard() {
        return Container(
      padding: EdgeInsets.all(ResponsiveHelper.w(context, 6)),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2128).withOpacity(0.85),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          // Payment method options
          ...List.generate(_paymentMethods.length, (index) {
            bool isSelected = _selectedPaymentIndex == index;
            return GestureDetector(
              onTap: () {
                setState(() => _selectedPaymentIndex = index);
                _saveCards();
              },
              child: Container(
                margin: EdgeInsets.symmetric(vertical: ResponsiveHelper.h(context, 3)),
                padding: EdgeInsets.symmetric(
                    horizontal: ResponsiveHelper.w(context, 16),
                    vertical: ResponsiveHelper.h(context, 14)),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFFF6B027)
                        : Colors.white.withOpacity(0.08),
                    width: isSelected ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      _getIconFromType(_paymentMethods[index]['iconType'] as String),
                      color: isSelected
                          ? const Color(0xFFF6B027)
                          : Colors.white.withOpacity(0.5),
                      size: ResponsiveHelper.w(context, 22),
                    ),
                    SizedBox(width: ResponsiveHelper.w(context, 14)),
                    Expanded(
                      child: Text(
                        _paymentMethods[index]['label'] as String,
                        style: GoogleFonts.kanit(
                          color: Colors.white,
                          fontSize: ResponsiveHelper.sp(context, 14),
                          fontWeight: FontWeight.w400,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    // Radio indicator
                    Container(
                      width: ResponsiveHelper.w(context, 22),
                      height: ResponsiveHelper.w(context, 22),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFFF6B027)
                              : Colors.white.withOpacity(0.3),
                          width: 2,
                        ),
                      ),
                      child: isSelected
                          ? Center(
                              child: Container(
                                width: ResponsiveHelper.w(context, 12),
                                height: ResponsiveHelper.w(context, 12),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFFF6B027),
                                ),
                              ),
                            )
                          : null,
                    ),
                  ],
                ),
              ),
            );
          }),

          SizedBox(height: ResponsiveHelper.h(context, 4)),

          // Add new card button
          GestureDetector(
            onTap: () {
              _showAddNewCardSheet(context);
            },
            child: Container(
              margin: EdgeInsets.symmetric(vertical: ResponsiveHelper.h(context, 3)),
              padding: EdgeInsets.symmetric(
                  horizontal: ResponsiveHelper.w(context, 16),
                  vertical: ResponsiveHelper.h(context, 14)),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Colors.white.withOpacity(0.08),
                  width: 1,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add,
                    color: Colors.white.withOpacity(0.6),
                    size: ResponsiveHelper.w(context, 18),
                  ),
                  SizedBox(width: ResponsiveHelper.w(context, 8)),
                  Text(
                    'Add new card',
                    style: GoogleFonts.kanit(
                      color: Colors.white.withOpacity(0.6),
                      fontSize: ResponsiveHelper.sp(context, 14),
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: ResponsiveHelper.h(context, 4)),
        ],
      ),
    );
  }

  // ─── Add New Card Bottom Sheet ───────────────────────────
  void _showAddNewCardSheet(BuildContext context) {
    final cardholderController = TextEditingController();
    final cardNumberController = TextEditingController();
    final validDateController = TextEditingController();
    final cvvController = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
                        // Format card number display for the preview
            String displayCardNumber = _formatCardPreview(cardNumberController.text);
            String displayExpiry = validDateController.text.isEmpty
                ? '-- / --'
                : validDateController.text;

            return Container(
              height: MediaQuery.of(context).size.height * 0.82,
              decoration: const BoxDecoration(
                color: Color(0xFF1A1D23),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  // Drag Handle
                  Padding(
                    padding: EdgeInsets.only(top: ResponsiveHelper.h(context, 12), bottom: ResponsiveHelper.h(context, 6)),
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),

                  // Title Row
                  Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: ResponsiveHelper.horizontalPadding(context),
                        vertical: ResponsiveHelper.h(context, 10)),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Center(
                          child: Text(
                            'Add New Card',
                            style: GoogleFonts.kanit(
                              color: Colors.white,
                              fontSize: ResponsiveHelper.sp(context, 20),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: Container(
                              width: ResponsiveHelper.w(context, 32),
                              height: ResponsiveHelper.w(context, 32),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.1),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.close,
                                color: Colors.white.withOpacity(0.6),
                                size: ResponsiveHelper.w(context, 18),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Scrollable Content
                  Expanded(
                    child: SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                          horizontal: ResponsiveHelper.horizontalPadding(context)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: ResponsiveHelper.h(context, 16)),

                          // Credit Card Preview
                          _buildCardPreview(displayCardNumber, displayExpiry),
                          SizedBox(height: ResponsiveHelper.h(context, 24)),

                          // Scan Your Card Button
                          Center(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: ResponsiveHelper.w(context, 22),
                                vertical: ResponsiveHelper.h(context, 10),
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.08),
                                borderRadius: BorderRadius.circular(25),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    Icons.credit_card_outlined,
                                    color: const Color(0xFFF6B027),
                                    size: ResponsiveHelper.w(context, 18),
                                  ),
                                  SizedBox(width: ResponsiveHelper.w(context, 10)),
                                  Text(
                                    'Scan Your Card',
                                    style: GoogleFonts.kanit(
                                      color: const Color(0xFFF6B027),
                                      fontSize: ResponsiveHelper.sp(context, 14),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: ResponsiveHelper.h(context, 22)),

                          // OR Divider
                          _buildOrDivider(),
                          SizedBox(height: ResponsiveHelper.h(context, 22)),

                          // Form Fields
                          _buildFormLabel('CARDHOLDER NAME'),
                          SizedBox(height: ResponsiveHelper.h(context, 8)),
                          _buildFormField(
                            controller: cardholderController,
                            hint: 'FULL NAME',
                            onChanged: (_) => setSheetState(() {}),
                          ),
                          SizedBox(height: ResponsiveHelper.h(context, 20)),

                          _buildFormLabel('CARD NUMBER'),
                          SizedBox(height: ResponsiveHelper.h(context, 8)),
                          _buildFormField(
                            controller: cardNumberController,
                            hint: '**** **** **** ****',
                            keyboardType: TextInputType.number,
                            inputFormatters: [
                              _CardNumberFormatter(),
                            ],
                            onChanged: (_) => setSheetState(() {}),
                          ),
                          SizedBox(height: ResponsiveHelper.h(context, 20)),

                          // Valid Date & CVV row
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildFormLabel('VALID DATE'),
                                    SizedBox(height: ResponsiveHelper.h(context, 8)),
                                    _buildFormField(
                                      controller: validDateController,
                                      hint: 'MM / YY',
                                      keyboardType: TextInputType.number,
                                      inputFormatters: [
                                        _ExpiryDateFormatter(),
                                      ],
                                      onChanged: (_) => setSheetState(() {}),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: ResponsiveHelper.w(context, 16)),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildFormLabel('CVV'),
                                    SizedBox(height: ResponsiveHelper.h(context, 8)),
                                    _buildFormField(
                                      controller: cvvController,
                                      hint: '***',
                                      keyboardType: TextInputType.number,
                                      obscureText: true,
                                      inputFormatters: [
                                        FilteringTextInputFormatter.digitsOnly,
                                        LengthLimitingTextInputFormatter(3),
                                      ],
                                      onChanged: (_) => setSheetState(() {}),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: ResponsiveHelper.h(context, 30)),
                        ],
                      ),
                    ),
                  ),

                  // Add New Card Button
                  Padding(
                    padding: EdgeInsets.fromLTRB(
                        ResponsiveHelper.horizontalPadding(context), 10,
                        ResponsiveHelper.horizontalPadding(context), 20),
                    child: CustomButton(
                      text: 'Add New Card',
                      onPressed: () {
                        if (cardNumberController.text.isNotEmpty &&
                            cardholderController.text.isNotEmpty) {
                          String rawNumber = cardNumberController.text
                              .replaceAll(' ', '');
                          String maskedNumber = rawNumber.length >= 4
                              ? '******${rawNumber.substring(rawNumber.length - 4)}'
                              : rawNumber;

                          final scaffoldMessenger = ScaffoldMessenger.of(context);

                          Navigator.pop(context);

                          setState(() {
                            _paymentMethods.add({
                              'iconType': 'card',
                              'label': '${cardholderController.text} $maskedNumber',
                            });
                            _selectedPaymentIndex = _paymentMethods.length - 1;
                          });

                          _saveCards();

                          scaffoldMessenger.showSnackBar(
                            SnackBar(
                              content: Text(
                                'Card added successfully!',
                                style: GoogleFonts.kanit(),
                              ),
                              backgroundColor: const Color(0xFF2A2D35),
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // ─── Card Preview Widget ─────────────────────────────────
  Widget _buildCardPreview(String cardNumber, String expiry) {
        return Container(
      width: double.infinity,
      height: ResponsiveHelper.h(context, 190),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [
            Color(0xFFB06AB3),
            Color(0xFFD4A76A),
            Color(0xFFC97B8B),
            Color(0xFF8B6FC0),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          stops: [0.0, 0.35, 0.65, 1.0],
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFB06AB3).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Padding(
        padding: EdgeInsets.all(ResponsiveHelper.w(context, 22)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Top row: Debit + Mastercard logo
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Debit',
                  style: GoogleFonts.kanit(
                    color: Colors.white,
                    fontSize: ResponsiveHelper.sp(context, 16),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                // Mastercard logo (two overlapping circles)
                SizedBox(
                  width: ResponsiveHelper.w(context, 44),
                  height: ResponsiveHelper.w(context, 28),
                  child: Stack(
                    children: [
                      Positioned(
                        left: 0,
                        child: Container(
                          width: ResponsiveHelper.w(context, 28),
                          height: ResponsiveHelper.w(context, 28),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.red.withOpacity(0.85),
                          ),
                        ),
                      ),
                      Positioned(
                        left: ResponsiveHelper.w(context, 16),
                        child: Container(
                          width: ResponsiveHelper.w(context, 28),
                          height: ResponsiveHelper.w(context, 28),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.orange.withOpacity(0.75),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // Bottom row: Card number + Expiry
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Flexible(
                  child: Text(
                    cardNumber,
                    style: GoogleFonts.kanit(
                      color: Colors.white,
                      fontSize: ResponsiveHelper.sp(context, 18),
                      fontWeight: FontWeight.w600,
                      letterSpacing: 2,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  expiry,
                  style: GoogleFonts.kanit(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: ResponsiveHelper.sp(context, 14),
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ─── OR Divider ──────────────────────────────────────────
  Widget _buildOrDivider() {
        return Row(
      children: [
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Row(
                children: List.generate(
                  (constraints.maxWidth / 8).floor(),
                  (index) => Container(
                    width: 4,
                    height: 1,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    color: Colors.white.withOpacity(0.2),
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: ResponsiveHelper.w(context, 16)),
          child: Text(
            'OR',
            style: GoogleFonts.kanit(
              color: Colors.white.withOpacity(0.5),
              fontSize: ResponsiveHelper.sp(context, 14),
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return Row(
                children: List.generate(
                  (constraints.maxWidth / 8).floor(),
                  (index) => Container(
                    width: 4,
                    height: 1,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    color: Colors.white.withOpacity(0.2),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ─── Form Helpers ────────────────────────────────────────
  Widget _buildFormLabel(String label) {
        return Text(
      label,
      style: GoogleFonts.kanit(
        color: Colors.white.withOpacity(0.5),
        fontSize: ResponsiveHelper.sp(context, 12),
        fontWeight: FontWeight.w400,
        letterSpacing: 0.5,
      ),
    );
  }

  Widget _buildFormField({
    required TextEditingController controller,
    required String hint,
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
    List<TextInputFormatter>? inputFormatters,
    ValueChanged<String>? onChanged,
  }) {
        return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Colors.white.withOpacity(0.1),
            width: 1,
          ),
        ),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        inputFormatters: inputFormatters,
        onChanged: onChanged,
        style: GoogleFonts.kanit(
          color: Colors.white,
          fontSize: ResponsiveHelper.sp(context, 15),
          fontWeight: FontWeight.w400,
        ),
        cursorColor: const Color(0xFFF6B027),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: GoogleFonts.kanit(
            color: Colors.white.withOpacity(0.25),
            fontSize: ResponsiveHelper.sp(context, 15),
            fontWeight: FontWeight.w400,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(vertical: ResponsiveHelper.h(context, 10)),
          isDense: true,
        ),
      ),
    );
  }

  String _formatCardPreview(String input) {
    String raw = input.replaceAll(' ', '');
    if (raw.isEmpty) return '1234 **** **** 0312';

    String padded = raw.padRight(16, '*');
    // Mask middle digits
    String display = '';
    for (int i = 0; i < 16; i++) {
      if (i > 0 && i % 4 == 0) display += ' ';
      if (i < raw.length) {
        if (i >= 4 && i < 12) {
          display += '*';
        } else {
          display += padded[i];
        }
      } else {
        display += '*';
      }
    }
    return display;
  }

  // ─── Transaction Details ─────────────────────────────────
  Widget _buildTransactionCard() {
        return Container(
      padding: EdgeInsets.all(ResponsiveHelper.w(context, 18)),
      decoration: BoxDecoration(
        color: const Color(0xFF1E2128).withOpacity(0.85),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          _buildTransactionRow('SERVICE', 'Theater Booking'),
          SizedBox(height: ResponsiveHelper.h(context, 14)),
          _buildTransactionRow('RESERVE CODE', 'MV/10020312'),
          SizedBox(height: ResponsiveHelper.h(context, 14)),
          _buildTransactionRow('TOTAL', _formatCurrency(widget.totalAmount)),
        ],
      ),
    );
  }

  Widget _buildTransactionRow(String label, String value) {
        return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.kanit(
            color: Colors.white.withOpacity(0.4),
            fontSize: ResponsiveHelper.sp(context, 13),
            fontWeight: FontWeight.w400,
            letterSpacing: 0.5,
          ),
        ),
        Flexible(
          child: Text(
            value,
            style: GoogleFonts.kanit(
              color: Colors.white,
              fontSize: ResponsiveHelper.sp(context, 14),
              fontWeight: FontWeight.w600,
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }

  String _formatCurrency(double amount) {
    if (amount == 0) return '0đ';
    String formatted = amount.toStringAsFixed(0);
    String result = '';
    int count = 0;
    for (int i = formatted.length - 1; i >= 0; i--) {
      result = formatted[i] + result;
      count++;
      if (count == 3 && i != 0) {
        result = '.$result';
        count = 0;
      }
    }
    return '$resultđ';
  }

  // ─── Confirm Button ──────────────────────────────────────
  Widget _buildConfirmButton(BuildContext context) {
        return Padding(
      padding: EdgeInsets.fromLTRB(
          ResponsiveHelper.horizontalPadding(context), 10,
          ResponsiveHelper.horizontalPadding(context), 20),
      child: CustomButton(
        text: 'Confirm',
        onPressed: () async {
          try {
            // Save ticket locally
            final prefs = await SharedPreferences.getInstance();
            await prefs.reload();
            final String? existingTicketsJson = prefs.getString('movie_ticket_app_booked_tickets');
            List<dynamic> tickets = [];
            if (existingTicketsJson != null) {
              tickets = jsonDecode(existingTicketsJson);
            }

            final newTicket = {
              'movie': widget.movie.toJson(),
              'selectedSeats': widget.selectedSeats,
              'date': widget.date,
              'time': widget.time,
              'bookingTimestamp': DateTime.now().millisecondsSinceEpoch,
            };

            tickets.insert(0, newTicket); // Most recent first
            await prefs.setString('movie_ticket_app_booked_tickets', jsonEncode(tickets));
          } catch (e) {
            debugPrint('Error saving ticket: $e');
          }

          if (!mounted) return;

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => TicketDetailScreen(
                movie: widget.movie,
                selectedSeats: widget.selectedSeats,
                date: widget.date,
                time: widget.time,
              ),
            ),
          );
        },
      ),
    );
  }
}

// ─── Input Formatters ──────────────────────────────────────
class _CardNumberFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Strip non-digits
    String digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    // Limit to 16 digits
    if (digits.length > 16) digits = digits.substring(0, 16);
    // Add spaces every 4 digits
    StringBuffer buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && i % 4 == 0) buffer.write(' ');
      buffer.write(digits[i]);
    }
    String formatted = buffer.toString();
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

class _ExpiryDateFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // Strip non-digits
    String digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    // Limit to 4 digits
    if (digits.length > 4) digits = digits.substring(0, 4);
    // Format as MM / YY
    StringBuffer buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i == 2) buffer.write(' / ');
      buffer.write(digits[i]);
    }
    String formatted = buffer.toString();
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
