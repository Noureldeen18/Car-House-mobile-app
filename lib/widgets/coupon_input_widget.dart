import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../models/schema_models.dart';
import '../services/supabase_service.dart';

/// Widget for coupon input and validation
class CouponInputWidget extends StatefulWidget {
  final double cartTotal;
  final Function(Coupon? coupon, double discount) onCouponApplied;

  const CouponInputWidget({
    super.key,
    required this.cartTotal,
    required this.onCouponApplied,
  });

  @override
  State<CouponInputWidget> createState() => _CouponInputWidgetState();
}

class _CouponInputWidgetState extends State<CouponInputWidget> {
  final SupabaseService _service = SupabaseService();
  final _couponController = TextEditingController();

  bool _isValidating = false;
  Coupon? _appliedCoupon;
  double _discount = 0;
  String? _errorMessage;

  @override
  void dispose() {
    _couponController.dispose();
    super.dispose();
  }

  Future<void> _applyCoupon() async {
    final code = _couponController.text.trim();

    if (code.isEmpty) {
      setState(() => _errorMessage = "Please enter a coupon code");
      return;
    }

    setState(() {
      _isValidating = true;
      _errorMessage = null;
    });

    try {
      final coupon = await _service.validateCoupon(code, widget.cartTotal);

      if (coupon == null) {
        setState(() {
          _errorMessage = "Invalid or expired coupon code";
          _appliedCoupon = null;
          _discount = 0;
        });
        widget.onCouponApplied(null, 0);
      } else {
        final discount = coupon.calculateDiscount(widget.cartTotal);
        setState(() {
          _appliedCoupon = coupon;
          _discount = discount;
          _errorMessage = null;
        });
        widget.onCouponApplied(coupon, discount);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.white),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "Coupon applied! You save ${discount.toStringAsFixed(0)} EGP",
                    ),
                  ),
                ],
              ),
              backgroundColor: AppColors.successGreen,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          );
        }
      }
    } catch (e) {
      setState(() {
        _errorMessage = "Error validating coupon";
        _appliedCoupon = null;
        _discount = 0;
      });
      widget.onCouponApplied(null, 0);
    } finally {
      setState(() => _isValidating = false);
    }
  }

  void _removeCoupon() {
    setState(() {
      _couponController.clear();
      _appliedCoupon = null;
      _discount = 0;
      _errorMessage = null;
    });
    widget.onCouponApplied(null, 0);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.local_offer_outlined,
                color: AppColors.primaryBlue,
                size: 20,
              ),
              SizedBox(width: 8),
              Text(
                "Have a coupon?",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ],
          ),
          const SizedBox(height: 12),

          if (_appliedCoupon != null)
            // Applied coupon display
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.successGreen.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: AppColors.successGreen.withOpacity(0.3),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.check_circle,
                    color: AppColors.successGreen,
                    size: 20,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _appliedCoupon!.code,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.successGreen,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _appliedCoupon!.discountType == 'percentage'
                              ? "${_appliedCoupon!.discountValue.toStringAsFixed(0)}% off"
                              : "${_appliedCoupon!.discountValue.toStringAsFixed(0)} EGP off",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    "-${_discount.toStringAsFixed(0)} EGP",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.successGreen,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _removeCoupon,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: AppColors.errorRed.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Icon(
                        Icons.close,
                        color: AppColors.errorRed,
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
            )
          else
            // Coupon input field
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _couponController,
                    textCapitalization: TextCapitalization.characters,
                    decoration: InputDecoration(
                      hintText: "Enter coupon code",
                      filled: true,
                      fillColor: const Color(0xFFF5F6F8),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      errorText: _errorMessage,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                SizedBox(
                  height: 48,
                  child: ElevatedButton(
                    onPressed: _isValidating ? null : _applyCoupon,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primaryBlue,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                    ),
                    child: _isValidating
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Text("Apply"),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
