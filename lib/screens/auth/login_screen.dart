import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../config/app_colors.dart';
import '../../config/app_typography.dart';
import '../../config/app_routes.dart';
import '../../widgets/app_button.dart';
import '../../widgets/soft_background.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _mobileCtrl = TextEditingController();
  final _focusNode = FocusNode();
  bool _isLoading = false;
  String _countryCode = '+91';

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() {});
    });
  }

  void _sendOtp() async {
    if (_mobileCtrl.text.length < 10) return;
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(milliseconds: 1500));
    if (mounted) {
      setState(() => _isLoading = false);
      Navigator.pushNamed(context, AppRoutes.otp, arguments: {'mobile': '$_countryCode ${_mobileCtrl.text}'});
    }
  }

  @override
  void dispose() {
    _mobileCtrl.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size   = MediaQuery.of(context).size;
    final sh     = size.height; // screen height

    // ── Responsive scale helpers ─────────────────────────────
    final logoH     = sh < 640 ? 90.0  : sh < 750 ? 120.0 : 160.0;
    final topGap    = sh < 640 ? 12.0  : sh < 750 ? 20.0  : 30.0;
    final gap1      = sh < 640 ? 10.0  : sh < 750 ? 16.0  : 24.0;
    final gap2      = sh < 640 ? 12.0  : sh < 750 ? 20.0  : 32.0;
    final gap3      = sh < 640 ? 14.0  : sh < 750 ? 20.0  : 28.0;
    final titleSize = sh < 640 ? 20.0  : sh < 750 ? 22.0  : 26.0;
    final subSize   = sh < 640 ? 12.0  : sh < 750 ? 13.0  : 14.0;
    final cardPad   = sh < 640 ? 16.0  : sh < 750 ? 20.0  : 24.0;
    final inputH    = sh < 640 ? 44.0  : sh < 750 ? 48.0  : 52.0;
    final hPad      = sh < 640 ? 16.0  : sh < 750 ? 20.0  : 24.0;
    final vPad      = sh < 640 ? 8.0   : sh < 750 ? 12.0  : 16.0;

    return Scaffold(
      body: SoftBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: topGap),

                // VISTA Logo
                Image.asset(
                  'assets/images/vistalogo.png',
                  height: logoH,
                  fit: BoxFit.contain,
                ),

                SizedBox(height: gap1),

                // Login header
                Text(
                  'Login',
                  style: AppTypography.textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    fontSize: titleSize,
                    color: isDark ? Colors.white : AppColors.primary,
                  ),
                ),


                SizedBox(height: gap2),

                // Input card
                Container(
                  padding: EdgeInsets.all(cardPad),
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.surfaceDark : Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Merged phone input row ───────────────────
                      Builder(
                        builder: (context) {
                          final isFocused = _focusNode.hasFocus;
                          final borderColor = isFocused
                              ? (isDark ? AppColors.primaryLight : AppColors.primary)
                              : (isDark ? AppColors.border.withOpacity(0.15) : AppColors.textLight.withOpacity(0.25));
                          final borderWidth = isFocused ? 1.8 : 1.0;
                          final shadowColor = isFocused
                              ? (isDark ? AppColors.primaryLight.withOpacity(0.15) : AppColors.primary.withOpacity(0.12))
                              : Colors.black.withOpacity(0.02);
                          final shadowBlur = isFocused ? 8.0 : 4.0;
                          final shadowSpread = isFocused ? 1.0 : 0.0;
                          final iconColor = isFocused
                              ? (isDark ? AppColors.primaryLight : AppColors.primary)
                              : (isDark ? AppColors.textMuted : AppColors.textLight);

                          return Container(
                            height: inputH,
                            decoration: BoxDecoration(
                              color: isDark ? AppColors.backgroundDark : Colors.white,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: borderColor,
                                width: borderWidth,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: shadowColor,
                                  blurRadius: shadowBlur,
                                  spreadRadius: shadowSpread,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(13),
                              child: Row(
                                children: [
                                  // Phone icon prefix
                                  Padding(
                                    padding: const EdgeInsets.only(left: 12),
                                    child: Icon(
                                      Icons.phone_iphone_rounded,
                                      size: sh < 640 ? 16.0 : 20.0,
                                      color: iconColor,
                                    ),
                                  ),
                                  // Country code picker — no flag, just code
                                  GestureDetector(
                                    onTap: _showCountryPicker,
                                    child: Container(
                                      padding: const EdgeInsets.only(left: 8, right: 10),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            _countryCode,
                                            style: TextStyle(
                                              color: isFocused 
                                                  ? (isDark ? AppColors.primaryLight : AppColors.primary)
                                                  : (isDark ? Colors.white : AppColors.textDark),
                                              fontWeight: FontWeight.w700,
                                              fontSize: sh < 640 ? 13.0 : 15.0,
                                            ),
                                          ),
                                          const SizedBox(width: 2),
                                          Icon(Icons.keyboard_arrow_down_rounded,
                                            size: sh < 640 ? 14.0 : 16.0,
                                            color: isDark ? AppColors.textMuted : AppColors.textLight),
                                        ],
                                      ),
                                    ),
                                  ),
                                  // Vertical divider
                                  Container(
                                    width: 1,
                                    height: inputH * 0.5,
                                    color: isDark ? AppColors.border.withOpacity(0.15) : AppColors.border.withOpacity(0.3),
                                  ),
                                  // Phone number input — full width, full hint text
                                  Expanded(
                                    child: TextField(
                                      controller: _mobileCtrl,
                                      focusNode: _focusNode,
                                      keyboardType: TextInputType.phone,
                                      maxLength: 10,
                                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                                      onChanged: (_) => setState(() {}),
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: sh < 640 ? 13.0 : 15.0,
                                        color: isDark ? Colors.white : AppColors.textDark,
                                      ),
                                      decoration: InputDecoration(
                                        hintText: 'Enter Mobile Number',
                                        hintStyle: TextStyle(
                                          color: isDark ? AppColors.textMuted.withOpacity(0.6) : AppColors.textLight.withOpacity(0.7),
                                          fontSize: sh < 640 ? 12.0 : 13.5,
                                          fontWeight: FontWeight.w400,
                                        ),
                                        counterText: '',
                                        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: sh < 640 ? 8 : 12),
                                        isDense: true,
                                        border: InputBorder.none,
                                        focusedBorder: InputBorder.none,
                                        enabledBorder: InputBorder.none,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),


                      SizedBox(height: gap3),

                      // Get OTP button
                      AppButton(
                        label: 'Get OTP',
                        borderRadius: 28,
                        onPressed: _mobileCtrl.text.length == 10 ? _sendOtp : null,
                        isLoading: _isLoading,
                      ),
                    ],
                  ),
                ),

                
                const SizedBox(height: 20),

                // ── Simple terms ─────────────────────────────────
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 11, height: 1.6),
                    children: [
                      const TextSpan(text: 'By continuing, you agree to our '),
                      TextSpan(text: 'Terms of Service',
                        style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                      const TextSpan(text: ' & '),
                      TextSpan(text: 'Privacy Policy',
                        style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // ── Footer ───────────────────────────────────────
                Text(
                  'Govt. of Andhra Pradesh · VMRDA',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFFBDBDBD), fontSize: 10),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showCountryPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).cardColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(color: AppColors.border.withOpacity(0.5), borderRadius: BorderRadius.circular(2)),
            ),
            const SizedBox(height: 20),
            Text('Select Country Code', style: AppTypography.textTheme.headlineSmall),
            const SizedBox(height: 20),
            ...[
              ('+91', '🇮🇳', 'India'),
              ('+1', '🇺🇸', 'United States'),
              ('+44', '🇬🇧', 'United Kingdom'),
              ('+61', '🇦🇺', 'Australia')
            ].map(
              (e) => ListTile(
                leading: Text(e.$2, style: const TextStyle(fontSize: 22)),
                title: Text(e.$3, style: AppTypography.textTheme.bodyMedium),
                trailing: Text(e.$1, style: AppTypography.textTheme.titleSmall?.copyWith(color: AppColors.primary, fontWeight: FontWeight.bold)),
                onTap: () {
                  setState(() => _countryCode = e.$1);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Terms pill button ────────────────────────────────────────────────────────
class _TermsPill extends StatelessWidget {
  final String label;
  const _TermsPill({required this.label});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: () {},
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.07),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: AppColors.primary,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}
