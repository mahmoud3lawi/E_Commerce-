// ignore_for_file: deprecated_member_use

import 'package:e_commerce/shared/custom_button.dart';
import 'package:e_commerce/shared/custom_text.dart';
import 'package:flutter/material.dart';

enum PaymentMethod { card, cash, applePay }

class PaymentView extends StatefulWidget {
  const PaymentView({super.key});

  @override
  State<PaymentView> createState() => _PaymentViewState();
}

class _PaymentViewState extends State<PaymentView> {
  PaymentMethod _selectedMethod = PaymentMethod.card;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // لون النص الذي يظهر فوق الخلفية العامة (أبيض في الداكن، أسود في الفاتح)
    final onBackground = theme.colorScheme.onBackground;
    // لون السطح (مثل البطاقات وحقول الإدخال)
    final surfaceColor = theme.colorScheme.surface;
    // لون النص الذي يظهر فوق السطح (أبيض في الداكن، أسود في الفاتح)
    final onSurface = theme.colorScheme.onSurface;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        // 💡 استخدام لون خلفية الثيم
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: AppBar(
          // 💡 استخدام لون شريط التطبيق من الثيم
          backgroundColor: theme.appBarTheme.backgroundColor,
          // 💡 استخدام لون أيقونات شريط التطبيق
          foregroundColor: theme.appBarTheme.foregroundColor,
          elevation: theme.appBarTheme.elevation,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          title: Center(
            child: CustomText(
              text: 'Checkout',
              textColor: theme.appBarTheme.foregroundColor,
              size: 20,
              weight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.notifications_none),
              onPressed: () {},
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 24.0,
              vertical: 16.0,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _buildDeliveryAddressSection(theme, onBackground),
                const SizedBox(height: 32),

                // 2. Payment Method Section
                _buildPaymentMethodSection(theme, onSurface),
                const SizedBox(height: 32),

                // 3. Order Summary Section
                _buildOrderSummarySection(theme, onBackground),
                const SizedBox(height: 32),

                // 4. Promo Code Section
                _buildPromoCodeSection(theme, onSurface, surfaceColor),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
        // 5. Place Order Button (fixed at the bottom)
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.all(16.0),
          child: CustomButton(text: 'Place Order'),
        ),
      ),
    );
  }

  // --- Helper Widgets for Sections ---

  // Standard Header for sections with optional 'Change' link
  Widget _buildSectionHeader(
    ThemeData theme,
    String title, {
    String? actionText,
    VoidCallback? onActionTap,
  }) {
    // 💡 لون النص الذي يظهر فوق الخلفية العامة (عادة onBackground)
    final onBackground = theme.colorScheme.onBackground;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: onBackground, // 💡 استخدام لون onBackground
            ),
          ),
          if (actionText != null && onActionTap != null)
            GestureDetector(
              onTap: onActionTap,
              child: Text(
                actionText,
                style: TextStyle(
                  // 💡 استخدام اللون الثانوي (secondary) للروابط والأفعال
                  color: theme.colorScheme.secondary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildDeliveryAddressSection(ThemeData theme, Color onBackground) {
    // 💡 لون النص الثانوي (أغمق قليلاً من onBackground)
    final secondaryTextColor = theme.textTheme.bodyMedium!.color;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(
          theme,
          'Delivery Address',
          actionText: 'Change',
          onActionTap: () {},
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 4.0, right: 8.0),
              child: Icon(
                Icons.location_on_outlined,
                size: 20,
                color: secondaryTextColor, // 💡 استخدام لون النص الثانوي
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Home',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: onBackground, // 💡 استخدام لون onBackground
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '925 S Chugach St #APT 10, Alaska 99645',
                    style: TextStyle(
                      color: secondaryTextColor, // 💡 استخدام لون النص الثانوي
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        // Divider line as seen in the image
        Padding(
          padding: const EdgeInsets.only(top: 16.0),
          child: Divider(
            // 💡 استخدام لون الفاصل من الثيم
            color: theme.dividerColor,
            thickness: 1,
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentMethodSection(ThemeData theme, Color onSurface) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(theme, 'Payment Method'),
        Row(
          children: [
            // Tabs for payment options
            _buildPaymentTab(
              theme,
              PaymentMethod.card,
              'Card',
              Icons.credit_card,
            ),
            const SizedBox(width: 8),
            _buildPaymentTab(
              theme,
              PaymentMethod.cash,
              'Cash',
              Icons.money_outlined,
            ),
            const SizedBox(width: 8),
            _buildPaymentTab(
              theme,
              PaymentMethod.applePay,
              'Apple Pay',
              Icons.apple,
            ),
          ],
        ),
        const SizedBox(height: 16),
        // Selected Card Detail View (visible only when 'Card' is selected)
        if (_selectedMethod == PaymentMethod.card)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            decoration: BoxDecoration(
              // 💡 استخدام لون السطح (surface) من الثيم لخلفية البطاقة المفصلة
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                // 💡 استخدام لون الفاصل/الحدود من الثيم
                color: theme.dividerColor,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                // Simplified VISA logo with text
                Text(
                  'VISA',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                    color: onSurface, // 💡 استخدام لون onSurface للنص
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '**** **** **** 2512',
                  style: TextStyle(fontSize: 16, color: onSurface),
                ),
                const Spacer(),
                Icon(Icons.edit_outlined, size: 20, color: onSurface),
              ],
            ),
          ),
      ],
    );
  }

  // Individual Payment Option Tab
  Widget _buildPaymentTab(
    ThemeData theme,
    PaymentMethod method,
    String label,
    IconData icon,
  ) {
    final bool isSelected = _selectedMethod == method;
    // 💡 لون التحديد هو اللون الأساسي (Primary)
    final selectedColor = theme.colorScheme.primary;
    // 💡 لون الخلفية غير المحددة هو لون الخلفية/السطح الفاتح (Surface)
    final unselectedColor = theme.colorScheme.surface;
    // 💡 لون النص والأيقونات غير المحددة هو لون onSurface/onPrimary
    final unselectedContentColor = theme.colorScheme.onSurface;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedMethod = method;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            // 💡 التحديد باللون الأساسي، غير ذلك بلون السطح
            color: isSelected ? selectedColor : unselectedColor,
            borderRadius: BorderRadius.circular(12),
            border: isSelected
                ? null
                : Border.all(
                    // 💡 استخدام لون الحدود من الثيم
                    color: theme.dividerColor,
                    width: 1,
                  ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 18,
                // 💡 اللون الأبيض/الأسود مقابل لون الخلفية الأساسي
                color: isSelected
                    ? theme.colorScheme.onPrimary
                    : unselectedContentColor,
              ),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: isSelected
                      ? theme
                            .colorScheme
                            .onPrimary // 💡 لون النص المختار
                      : unselectedContentColor, // 💡 لون النص غير المختار
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrderSummarySection(ThemeData theme, Color onBackground) {
    // 💡 لون العناصر (عادة onBackground)

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(theme, 'Order Summary'),
        _buildSummaryRow(theme, 'Sub-total', '\$5,870', color: onBackground),
        _buildSummaryRow(theme, 'VAT (%)', '\$0.00', color: onBackground),
        _buildSummaryRow(theme, 'Shipping fee', '\$80', color: onBackground),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Divider(
            color: theme.dividerColor, // 💡 استخدام لون الفاصل
            thickness: 1,
          ),
        ),
        _buildSummaryRow(
          theme,
          'Total',
          '\$5,950',
          color: theme.colorScheme.primary, // 💡 إجمالي السعر باللون الأساسي
          isTotal: true, // Applies bold font size/weight
        ),
      ],
    );
  }

  Widget _buildSummaryRow(
    ThemeData theme,
    String label,
    String value, {
    Color color = Colors.black,
    bool isTotal = false,
  }) {
    // لون النص الثانوي
    final secondaryTextColor = theme.textTheme.bodyMedium!.color;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 18 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
              // 💡 لون العنوان: onBackground أو secondaryTextColor
              color: isTotal ? color : secondaryTextColor,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 18 : 16,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPromoCodeSection(
    ThemeData theme,
    Color onSurface,
    Color surfaceColor,
  ) {
    // لون النص الثانوي
    final secondaryTextColor = theme.textTheme.bodyMedium!.color;
    // لون الحدود المعتدل
    final borderColor = theme.dividerColor;

    return Row(
      children: [
        Expanded(
          child: SizedBox(
            height: 60,
            child: TextField(
              style: TextStyle(color: onSurface), // 💡 لون نص الإدخال
              decoration: InputDecoration(
                fillColor: surfaceColor, // 💡 لون خلفية الحقل
                filled: true,
                prefixIcon: Icon(
                  Icons.sell_outlined,
                  color: secondaryTextColor, // 💡 لون أيقونة الـ prefix
                ),
                hintText: 'Enter promo code',
                hintStyle: TextStyle(
                  color: secondaryTextColor,
                ), // 💡 لون الـ hint
                // Styling the input field to match the image
                contentPadding: const EdgeInsets.symmetric(
                  vertical: 18,
                  horizontal: 16,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: borderColor, width: 1),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: borderColor, width: 1),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  // 💡 لون التركيز هو اللون الأساسي (Primary)
                  borderSide: BorderSide(
                    color: theme.colorScheme.primary,
                    width: 1.5,
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          height: 60,
          child: ElevatedButton(
            // 💡 استخدام ElevatedButtonThemeData المعرف في الثيم
            style: theme.elevatedButtonTheme.style!.copyWith(
              backgroundColor: MaterialStatePropertyAll(
                theme.colorScheme.primary,
              ),
              shape: MaterialStatePropertyAll(
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              padding: const MaterialStatePropertyAll(
                EdgeInsets.symmetric(horizontal: 24),
              ),
              elevation: const MaterialStatePropertyAll(0),
            ),
            onPressed: () {
              // Add Promo Code Action
            },
            child: Text(
              'Add',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                // 💡 لون النص على الزر الأساسي (onPrimary)
                color: theme.colorScheme.onPrimary,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
