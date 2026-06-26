import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:io' show File;

// ─────────────────────────────────────────
// MAIN
// ─────────────────────────────────────────
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  final prefs = await SharedPreferences.getInstance();
  final savedEmail = prefs.getString('saved_email') ?? '';
  final savedPass = prefs.getString('saved_pass') ?? '';
  final rememberMe = prefs.getBool('remember_me') ?? false;
  runApp(
    MyApp(savedEmail: savedEmail, savedPass: savedPass, rememberMe: rememberMe),
  );
}

// ─────────────────────────────────────────
// LOCALE STRINGS
// ─────────────────────────────────────────
class L {
  final bool ar;
  const L(this.ar);

  String get appName => ar ? 'الأحساء للديكور والمقاولات' : 'Al-Ahsa Decor';
  String get login => ar ? 'تسجيل الدخول' : 'Sign In';
  String get register => ar ? 'إنشاء حساب' : 'Register';
  String get email => ar ? 'البريد الإلكتروني' : 'Email';
  String get password => ar ? 'كلمة المرور' : 'Password';
  String get rememberMe => ar ? 'تذكرني' : 'Remember me';
  String get forgotPass => ar ? 'نسيت كلمة المرور؟' : 'Forgot password?';
  String get guestEntry => ar ? 'دخول كزائر' : 'Guest Entry';
  String get dashboard => ar ? 'لوحة التحكم' : 'Dashboard';
  String get contracts => ar ? 'العقود' : 'Contracts';
  String get logout => ar ? 'خروج' : 'Logout';
  String get totalIncome => ar ? 'إجمالي العقود' : 'Total Contracts';
  String get totalPaid => ar ? 'المحصّل' : 'Collected';
  String get totalExpenses => ar ? 'المصاريف' : 'Expenses';
  String get netProfit => ar ? 'الربح الصافي' : 'Net Profit';
  String get payments => ar ? 'الدفعات' : 'Payments';
  String get expenses => ar ? 'المصاريف' : 'Expenses';
  String get workers => ar ? 'العمال' : 'Workers';
  String get photos => ar ? 'الصور' : 'Photos';
  String get exportPdf => ar ? 'تصدير PDF' : 'Export PDF';
  String get newContract => ar ? 'عقد جديد' : 'New Contract';
  String get clientName => ar ? 'اسم العميل' : 'Client Name';
  String get contractVal => ar ? 'قيمة العقد (ريال)' : 'Contract Value (SAR)';
  String get save => ar ? 'حفظ' : 'Save';
  String get cancel => ar ? 'إلغاء' : 'Cancel';
  String get edit => ar ? 'تعديل' : 'Edit';
  String get delete => ar ? 'حذف' : 'Delete';
  String get confirmDel => ar ? 'تأكيد الحذف' : 'Confirm Delete';
  String get confirmDelMsg => ar ? 'هل أنت متأكد من الحذف؟' : 'Are you sure?';
  String get addPayment => ar ? 'إضافة دفعة' : 'Add Payment';
  String get addExpense => ar ? 'إضافة مصروف' : 'Add Expense';
  String get addWorker => ar ? 'إضافة عامل' : 'Add Worker';
  String get description => ar ? 'البيان' : 'Description';
  String get amount => ar ? 'المبلغ (ريال)' : 'Amount (SAR)';
  String get item => ar ? 'الصنف' : 'Item';
  String get cost => ar ? 'التكلفة (ريال)' : 'Cost (SAR)';
  String get workerName => ar ? 'اسم العامل' : 'Worker Name';
  String get wage => ar ? 'الأجر (ريال)' : 'Wage (SAR)';
  String get paid => ar ? 'مدفوع' : 'Paid';
  String get pending => ar ? 'معلق' : 'Pending';
  String get sar => ar ? 'ريال' : 'SAR';
  String get noData => ar ? 'لا توجد بيانات' : 'No data yet';
  String get camera => ar ? 'الكاميرا' : 'Camera';
  String get gallery => ar ? 'المعرض' : 'Gallery';
  String get uploading => ar ? 'جاري الرفع...' : 'Uploading...';
  String get language => ar ? 'English' : 'عربي';
  String get guestNote => ar ? 'أنت تصفح كزائر' : 'Browsing as guest';
  String get hasAccount => ar ? 'لدي حساب - تسجيل دخول' : 'I have an account';
  String get createAccount => ar ? 'إنشاء حساب جديد' : 'Create new account';
  String get resetSent =>
      ar ? 'تم إرسال رابط الاسترداد ✅' : 'Reset link sent ✅';
  String get fillAll =>
      ar ? 'الرجاء تعبئة جميع الحقول' : 'Please fill all fields';
  String get contractReport => ar ? 'كشف حساب عقد' : 'Contract Statement';
  String get financialSummary => ar ? 'الملخص المالي' : 'Financial Summary';
  String get paymentsDetails => ar ? 'تفاصيل الدفعات' : 'Payment Details';
  String get siteExpenses => ar ? 'مصاريف الموقع' : 'Site Expenses';
  String get workersAccounts => ar ? 'حسابات العمال' : 'Workers Accounts';
  String get finalSummary => ar ? 'الملخص الختامي' : 'Final Summary';
  String get contractValue => ar ? 'قيمة العقد' : 'Contract Value';
  String get totalCosts => ar ? 'إجمالي التكاليف' : 'Total Costs';
  String get collected => ar ? 'المحصّل' : 'Collected';
  String get remaining => ar ? 'المتبقي' : 'Remaining';
  String get expectedProfit => ar ? 'الربح المتوقع' : 'Expected Profit';
  String get generatedBy => ar
      ? 'صدر بواسطة تطبيق الأحساء للديكور'
      : 'Generated by Al-Ahsa Decor App';
  String get status => ar ? 'الحالة' : 'Status';
  String get date => ar ? 'التاريخ' : 'Date';
  String get client => ar ? 'العميل' : 'Client';
}

// ─────────────────────────────────────────
// APP ROOT
// ─────────────────────────────────────────
class MyApp extends StatefulWidget {
  final String savedEmail;
  final String savedPass;
  final bool rememberMe;
  const MyApp({
    super.key,
    required this.savedEmail,
    required this.savedPass,
    required this.rememberMe,
  });

  static _MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<_MyAppState>()!;

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isArabic = true;
  L get l => L(_isArabic);

  void toggleLanguage() => setState(() => _isArabic = !_isArabic);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Al-Ahsa Decor',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF5C4A1E),
          primary: const Color(0xFF5C4A1E),
          secondary: const Color(0xFFFFD700),
        ),
        useMaterial3: true,
        textTheme: GoogleFonts.cairoTextTheme(),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF5C4A1E),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Color(0xFFFFD700),
          foregroundColor: Color(0xFF5C4A1E),
        ),
        cardTheme: CardThemeData(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const _SplashScreen();
          }
          if (snapshot.hasData) {
            return HomePage(l: MyApp.of(context).l);
          }
          return LoginPage(
            l: MyApp.of(context).l,
            savedEmail: widget.savedEmail,
            savedPass: widget.savedPass,
            rememberMe: widget.rememberMe,
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────
// SPLASH
// ─────────────────────────────────────────
class _SplashScreen extends StatelessWidget {
  const _SplashScreen();
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF5C4A1E),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.home_repair_service, size: 80, color: Color(0xFFFFD700)),
            SizedBox(height: 20),
            CircularProgressIndicator(color: Color(0xFFFFD700)),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// FLASH BUTTON
// ─────────────────────────────────────────
class FlashButton extends StatefulWidget {
  final String label;
  final VoidCallback onPressed;
  final Color color;
  final Color textColor;
  final IconData? icon;

  const FlashButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color = const Color(0xFFFFD700),
    this.textColor = const Color(0xFF5C4A1E),
    this.icon,
  });

  @override
  State<FlashButton> createState() => _FlashButtonState();
}

class _FlashButtonState extends State<FlashButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      duration: const Duration(milliseconds: 120),
      vsync: this,
    );
    _anim = Tween<double>(begin: 1.0, end: 0.93).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _tap() async {
    await _ctrl.forward();
    await _ctrl.reverse();
    widget.onPressed();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _anim,
      child: ElevatedButton.icon(
        onPressed: _tap,
        icon: widget.icon != null
            ? Icon(widget.icon, size: 18, color: widget.textColor)
            : const SizedBox.shrink(),
        label: Text(
          widget.label,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
            color: widget.textColor,
            fontFamily: 'Cairo',
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: widget.color,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 2,
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// LOGIN PAGE
// ─────────────────────────────────────────
class LoginPage extends StatefulWidget {
  final L l;
  final String savedEmail;
  final String savedPass;
  final bool rememberMe;
  const LoginPage({
    super.key,
    required this.l,
    required this.savedEmail,
    required this.savedPass,
    required this.rememberMe,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late TextEditingController _emailCtrl;
  late TextEditingController _passCtrl;
  bool _isLoading = false;
  bool _isRegister = false;
  bool _rememberMe = false;
  bool _obscure = true;

  @override
  void initState() {
    super.initState();
    _rememberMe = widget.rememberMe;
    _emailCtrl = TextEditingController(text: widget.savedEmail);
    _passCtrl = TextEditingController(
      text: widget.rememberMe ? widget.savedPass : '',
    );
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  L get l => widget.l;

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg, style: const TextStyle(fontFamily: 'Cairo')),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Future<void> _saveCredentials() async {
    final prefs = await SharedPreferences.getInstance();
    if (_rememberMe) {
      await prefs.setString('saved_email', _emailCtrl.text.trim());
      await prefs.setString('saved_pass', _passCtrl.text.trim());
      await prefs.setBool('remember_me', true);
    } else {
      await prefs.remove('saved_email');
      await prefs.remove('saved_pass');
      await prefs.setBool('remember_me', false);
    }
  }

  void _login() async {
    if (_emailCtrl.text.isEmpty || _passCtrl.text.isEmpty) {
      _snack(l.fillAll);
      return;
    }
    setState(() => _isLoading = true);
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailCtrl.text.trim(),
        password: _passCtrl.text.trim(),
      );
      await _saveCredentials();
    } on FirebaseAuthException catch (e) {
      final msgs = {
        'user-not-found': l.ar ? 'المستخدم غير موجود' : 'User not found',
        'wrong-password': l.ar ? 'كلمة المرور خاطئة' : 'Wrong password',
        'invalid-email': l.ar ? 'بريد غير صحيح' : 'Invalid email',
        'invalid-credential': l.ar ? 'بيانات غير صحيحة' : 'Invalid credentials',
      };
      _snack(msgs[e.code] ?? (l.ar ? 'حدث خطأ' : 'An error occurred'));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _register() async {
    if (_emailCtrl.text.isEmpty || _passCtrl.text.isEmpty) {
      _snack(l.fillAll);
      return;
    }
    if (_passCtrl.text.trim().length < 6) {
      _snack(l.ar ? 'كلمة المرور قصيرة جداً' : 'Password too short');
      return;
    }
    setState(() => _isLoading = true);
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailCtrl.text.trim(),
        password: _passCtrl.text.trim(),
      );
      if (mounted) {
        _snack(l.ar ? 'تم إنشاء الحساب ✅' : 'Account created ✅');
        setState(() => _isRegister = false);
      }
    } on FirebaseAuthException catch (e) {
      final msgs = {
        'email-already-in-use': l.ar
            ? 'البريد مستخدم مسبقاً'
            : 'Email already in use',
        'weak-password': l.ar ? 'كلمة المرور ضعيفة' : 'Weak password',
      };
      _snack(msgs[e.code] ?? (l.ar ? 'حدث خطأ' : 'An error occurred'));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _forgotPassword() async {
    if (_emailCtrl.text.isEmpty) {
      _snack(l.ar ? 'أدخل بريدك أولاً' : 'Enter your email first');
      return;
    }
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: _emailCtrl.text.trim(),
      );
      _snack(l.resetSent);
    } catch (_) {
      _snack(l.ar ? 'تحقق من البريد الإلكتروني' : 'Check your email');
    }
  }

  @override
  Widget build(BuildContext context) {
    final dir = l.ar ? TextDirection.rtl : TextDirection.ltr;
    return Directionality(
      textDirection: dir,
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF5C4A1E), Color(0xFF8B6914)],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: l.ar ? Alignment.topLeft : Alignment.topRight,
                    child: TextButton.icon(
                      onPressed: () => MyApp.of(context).toggleLanguage(),
                      icon: const Icon(
                        Icons.language,
                        color: Color(0xFFFFD700),
                      ),
                      label: Text(
                        l.language,
                        style: const TextStyle(
                          color: Color(0xFFFFD700),
                          fontFamily: 'Cairo',
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: Container(
                      width: 100,
                      height: 100,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFD700),
                        borderRadius: BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.3),
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.home_repair_service,
                        size: 56,
                        color: Color(0xFF5C4A1E),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l.appName,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  const SizedBox(height: 32),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.15),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          _isRegister ? l.register : l.login,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF5C4A1E),
                            fontFamily: 'Cairo',
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: _emailCtrl,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          style: const TextStyle(fontFamily: 'Cairo'),
                          decoration: InputDecoration(
                            labelText: l.email,
                            prefixIcon: const Icon(Icons.email_outlined),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: Color(0xFF5C4A1E),
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        TextField(
                          controller: _passCtrl,
                          obscureText: _obscure,
                          textInputAction: TextInputAction.done,
                          style: const TextStyle(fontFamily: 'Cairo'),
                          onSubmitted: (_) =>
                              _isRegister ? _register() : _login(),
                          decoration: InputDecoration(
                            labelText: l.password,
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscure
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                              onPressed: () =>
                                  setState(() => _obscure = !_obscure),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                              borderSide: const BorderSide(
                                color: Color(0xFF5C4A1E),
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Checkbox(
                              value: _rememberMe,
                              activeColor: const Color(0xFF5C4A1E),
                              onChanged: (v) =>
                                  setState(() => _rememberMe = v ?? false),
                            ),
                            Text(
                              l.rememberMe,
                              style: const TextStyle(fontFamily: 'Cairo'),
                            ),
                            const Spacer(),
                            if (!_isRegister)
                              TextButton(
                                onPressed: _forgotPassword,
                                child: Text(
                                  l.forgotPass,
                                  style: const TextStyle(
                                    color: Color(0xFF8B6914),
                                    fontFamily: 'Cairo',
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (_isLoading)
                          const Center(
                            child: CircularProgressIndicator(
                              color: Color(0xFF5C4A1E),
                            ),
                          )
                        else ...[
                          FlashButton(
                            label: _isRegister ? l.register : l.login,
                            onPressed: _isRegister ? _register : _login,
                            icon: _isRegister ? Icons.person_add : Icons.login,
                          ),
                          const SizedBox(height: 10),
                          FlashButton(
                            label: _isRegister ? l.hasAccount : l.createAccount,
                            onPressed: () =>
                                setState(() => _isRegister = !_isRegister),
                            color: const Color(0xFFF5F0E8),
                            textColor: const Color(0xFF5C4A1E),
                          ),
                          const SizedBox(height: 10),
                          OutlinedButton.icon(
                            onPressed: () => Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => HomePage(l: l, isGuest: true),
                              ),
                            ),
                            icon: const Icon(Icons.person_outline),
                            label: Text(
                              l.guestEntry,
                              style: const TextStyle(fontFamily: 'Cairo'),
                            ),
                            style: OutlinedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              side: const BorderSide(color: Color(0xFF5C4A1E)),
                              foregroundColor: const Color(0xFF5C4A1E),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// HOME PAGE (DASHBOARD)
// ─────────────────────────────────────────
class HomePage extends StatelessWidget {
  final L l;
  final bool isGuest;
  const HomePage({super.key, required this.l, this.isGuest = false});

  String get _uid => FirebaseAuth.instance.currentUser?.uid ?? 'guest';

  @override
  Widget build(BuildContext context) {
    final currentL = MyApp.of(context).l;
    final dir = currentL.ar ? TextDirection.rtl : TextDirection.ltr;

    return Directionality(
      textDirection: dir,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            currentL.dashboard,
            style: const TextStyle(fontFamily: 'Cairo'),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.language),
              tooltip: currentL.language,
              onPressed: () => MyApp.of(context).toggleLanguage(),
            ),
            IconButton(
              icon: const Icon(Icons.logout),
              tooltip: currentL.logout,
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
              },
            ),
          ],
        ),
        body: Column(
          children: [
            if (isGuest)
              Container(
                color: Colors.orange.shade100,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                child: Row(
                  children: [
                    const Icon(Icons.info_outline, color: Colors.orange),
                    const SizedBox(width: 8),
                    Text(
                      currentL.guestNote,
                      style: const TextStyle(fontFamily: 'Cairo'),
                    ),
                  ],
                ),
              ),
            if (!isGuest) _DashboardSummary(uid: _uid, l: currentL),
            Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  _MenuCard(
                    icon: Icons.description_outlined,
                    label: currentL.contracts,
                    color: const Color(0xFFFFF8E1),
                    iconColor: const Color(0xFF5C4A1E),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ContractsPage(l: currentL, isGuest: isGuest),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// DASHBOARD SUMMARY CARDS
// ─────────────────────────────────────────
class _DashboardSummary extends StatelessWidget {
  final String uid;
  final L l;
  const _DashboardSummary({required this.uid, required this.l});

  @override
  Widget build(BuildContext context) {
    final db = FirebaseFirestore.instance;
    return StreamBuilder<QuerySnapshot>(
      stream: db
          .collection('users')
          .doc(uid)
          .collection('contracts')
          .snapshots(),
      builder: (context, snap) {
        double totalContracts = 0;
        if (snap.hasData) {
          for (var doc in snap.data!.docs) {
            final d = doc.data() as Map<String, dynamic>;
            totalContracts += (d['totalValue'] ?? 0).toDouble();
          }
        }

        return Container(
          margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF5C4A1E), Color(0xFF8B6914)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l.financialSummary,
                style: const TextStyle(
                  color: Color(0xFFFFD700),
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  fontFamily: 'Cairo',
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _SummaryItem(
                    label: l.totalIncome,
                    value: '${totalContracts.toStringAsFixed(0)} ${l.sar}',
                    icon: Icons.trending_up,
                    color: Colors.greenAccent,
                  ),
                  const SizedBox(width: 12),
                  _SummaryItem(
                    label: l.contracts,
                    value: '${snap.data?.docs.length ?? 0}',
                    icon: Icons.description,
                    color: const Color(0xFFFFD700),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  const _SummaryItem({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                color: color,
                fontSize: 16,
                fontWeight: FontWeight.bold,
                fontFamily: 'Cairo',
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 11,
                fontFamily: 'Cairo',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color iconColor;
  final VoidCallback onTap;
  const _MenuCard({
    required this.icon,
    required this.label,
    required this.color,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, size: 32, color: iconColor),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: iconColor,
                fontFamily: 'Cairo',
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────
// CONTRACTS PAGE
// ─────────────────────────────────────────
class ContractsPage extends StatelessWidget {
  final L l;
  final bool isGuest;
  const ContractsPage({super.key, required this.l, required this.isGuest});

  String get _uid => FirebaseAuth.instance.currentUser?.uid ?? 'guest';

  void _showAddContract(BuildContext context) {
    final nameCtrl = TextEditingController();
    final valCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.newContract, style: const TextStyle(fontFamily: 'Cairo')),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: InputDecoration(labelText: l.clientName),
              style: const TextStyle(fontFamily: 'Cairo'),
            ),
            TextField(
              controller: valCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: l.contractVal),
              style: const TextStyle(fontFamily: 'Cairo'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () async {
              if (nameCtrl.text.isEmpty || valCtrl.text.isEmpty) return;

              // 1. إغلاق القائمة فوراً عند الضغط دون انتظار الفايربيس
              Navigator.pop(context);

              // 2. استمرار حفظ البيانات في الخلفية
              await FirebaseFirestore.instance
                  .collection('users')
                  .doc(_uid)
                  .collection('contracts')
                  .add({
                    'clientName': nameCtrl.text.trim(),
                    'totalValue': double.tryParse(valCtrl.text) ?? 0.0,
                    'date': Timestamp.now(),
                  });
            },
            child: Text(l.save),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentL = MyApp.of(context).l;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          currentL.contracts,
          style: const TextStyle(fontFamily: 'Cairo'),
        ),
      ),
      floatingActionButton: isGuest
          ? null
          : FloatingActionButton(
              onPressed: () => _showAddContract(context),
              child: const Icon(Icons.add),
            ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(_uid)
            .collection('contracts')
            .orderBy('date', descending: true)
            .snapshots(),
        builder: (context, snap) {
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.data!.docs.isEmpty) {
            return Center(
              child: Text(
                currentL.noData,
                style: const TextStyle(fontFamily: 'Cairo'),
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: snap.data!.docs.length,
            itemBuilder: (context, index) {
              final doc = snap.data!.docs[index];
              final d = doc.data() as Map<String, dynamic>;
              return Card(
                child: ListTile(
                  title: Text(
                    d['clientName'] ?? '',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontFamily: 'Cairo',
                    ),
                  ),
                  subtitle: Text(
                    '${d['totalValue']} ${currentL.sar}',
                    style: const TextStyle(fontFamily: 'Cairo'),
                  ),
                  // زر الحذف الأحمر مكفول الأقواس
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      await FirebaseFirestore.instance
                          .collection('users')
                          .doc(_uid)
                          .collection('contracts')
                          .doc(doc.id)
                          .delete();
                    },
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ContractDetailPage(
                        contractId: doc.id,
                        clientName: d['clientName'] ?? '',
                        totalValue: (d['totalValue'] ?? 0).toDouble(),
                        l: currentL,
                        isGuest: isGuest,
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

// ─────────────────────────────────────────
// CONTRACT DETAIL PAGE
// ─────────────────────────────────────────
class ContractDetailPage extends StatefulWidget {
  final String contractId;
  final String clientName;
  final double totalValue;
  final L l;
  final bool isGuest;

  const ContractDetailPage({
    super.key,
    required this.contractId,
    required this.clientName,
    required this.totalValue,
    required this.l,
    required this.isGuest,
  });

  @override
  State<ContractDetailPage> createState() => _ContractDetailPageState();
}

class _ContractDetailPageState extends State<ContractDetailPage> {
  String get _uid => FirebaseAuth.instance.currentUser?.uid ?? 'guest';

  // تصدير كشف الحساب كـ PDF
  Future<void> _exportPdfReport(
    double collected,
    double expenses,
    double workers,
  ) async {
    final pdf = pw.Document();
    final fontData = await rootBundle.load("assets/fonts/Cairo-Regular.ttf");
    final ttf = pw.Font.ttf(fontData);

    pdf.addPage(
      pw.Page(
        theme: pw.ThemeData.withFont(base: ttf),
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Directionality(
            textDirection: pw.TextDirection.rtl,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Center(
                  child: pw.Text(
                    widget.l.contractReport,
                    style: pw.TextStyle(
                      fontSize: 24,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ),
                pw.SizedBox(height: 20),
                pw.Text(
                  '${widget.l.client}: ${widget.clientName}',
                  style: const pw.TextStyle(fontSize: 16),
                ),
                pw.Text(
                  '${widget.l.contractValue}: ${widget.totalValue} ${widget.l.sar}',
                  style: const pw.TextStyle(fontSize: 16),
                ),
                pw.Divider(),
                pw.SizedBox(height: 10),
                pw.Text(
                  widget.l.finalSummary,
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text('${widget.l.collected}: $collected ${widget.l.sar}'),
                pw.Text(
                  '${widget.l.totalCosts}: ${expenses + workers} ${widget.l.sar}',
                ),
                pw.Text(
                  '${widget.l.remaining}: ${widget.totalValue - collected} ${widget.l.sar}',
                ),
                pw.Text(
                  '${widget.l.expectedProfit}: ${widget.totalValue - (expenses + workers)} ${widget.l.sar}',
                ),
                pw.Spacer(),
                pw.Center(
                  child: pw.Text(
                    widget.l.generatedBy,
                    style: const pw.TextStyle(
                      fontSize: 10,
                      color: PdfColors.grey,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );

    final output = await getTemporaryDirectory();
    final file = File("${output.path}/report.pdf");
    await file.writeAsBytes(await pdf.save());
    await Share.shareXFiles([XFile(file.path)]);
  }

  void _addTabDialog(String collection, List<String> fields) {
    final ctrls = fields.map((e) => TextEditingController()).toList();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          widget.l.appName,
          style: const TextStyle(fontFamily: 'Cairo'),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(fields.length, (idx) {
            return TextField(
              controller: ctrls[idx],
              keyboardType:
                  fields[idx] == 'amount' ||
                      fields[idx] == 'cost' ||
                      fields[idx] == 'wage'
                  ? TextInputType.number
                  : TextInputType.text,
              decoration: InputDecoration(labelText: fields[idx]),
              style: const TextStyle(fontFamily: 'Cairo'),
            );
          }),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(widget.l.cancel),
          ),
          TextButton(
            onPressed: () async {
              final data = <String, dynamic>{'date': Timestamp.now()};
              for (int i = 0; i < fields.length; i++) {
                final val = ctrls[i].text.trim();
                final numVal = double.tryParse(val);
                data[fields[i]] = numVal ?? val;
              }
              await FirebaseFirestore.instance
                  .collection('users')
                  .doc(_uid)
                  .collection('contracts')
                  .doc(widget.contractId)
                  .collection(collection)
                  .add(data);
              if (mounted) Navigator.pop(ctx);
            },
            child: Text(widget.l.save),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final db = FirebaseFirestore.instance
        .collection('users')
        .doc(_uid)
        .collection('contracts')
        .doc(widget.contractId);

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.clientName,
            style: const TextStyle(fontFamily: 'Cairo'),
          ),
          bottom: TabBar(
            isScrollable: true,
            labelColor: const Color(0xFFFFD700),
            unselectedLabelColor: Colors.white,
            tabs: [
              Tab(text: widget.l.financialSummary),
              Tab(text: widget.l.payments),
              Tab(text: widget.l.expenses),
              Tab(text: widget.l.workers),
            ],
          ),
        ),
        body: StreamBuilder<QuerySnapshot>(
          stream: db.collection('payments').snapshots(),
          builder: (context, paySnap) {
            return StreamBuilder<QuerySnapshot>(
              stream: db.collection('expenses').snapshots(),
              builder: (context, expSnap) {
                return StreamBuilder<QuerySnapshot>(
                  stream: db.collection('workers').snapshots(),
                  builder: (context, workSnap) {
                    double col = 0, exp = 0, wrk = 0;
                    if (paySnap.hasData) {
                      for (var d in paySnap.data!.docs) {
                        col += (d['amount'] ?? 0).toDouble();
                      }
                    }
                    if (expSnap.hasData) {
                      for (var d in expSnap.data!.docs) {
                        exp += (d['cost'] ?? 0).toDouble();
                      }
                    }
                    if (workSnap.hasData) {
                      for (var d in workSnap.data!.docs) {
                        wrk += (d['wage'] ?? 0).toDouble();
                      }
                    }

                    return TabBarView(
                      children: [
                        // ملخص مالي وطباعة الـ PDF
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Card(
                                color: const Color(0xFFFFF8E1),
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Column(
                                    children: [
                                      Text(
                                        '${widget.l.contractValue}: ${widget.totalValue}',
                                        style: const TextStyle(
                                          fontFamily: 'Cairo',
                                          fontSize: 16,
                                        ),
                                      ),
                                      Text(
                                        '${widget.l.collected}: $col',
                                        style: const TextStyle(
                                          fontFamily: 'Cairo',
                                          fontSize: 16,
                                        ),
                                      ),
                                      Text(
                                        '${widget.l.totalCosts}: ${exp + wrk}',
                                        style: const TextStyle(
                                          fontFamily: 'Cairo',
                                          fontSize: 16,
                                        ),
                                      ),
                                      Text(
                                        '${widget.l.remaining}: ${widget.totalValue - col}',
                                        style: const TextStyle(
                                          fontFamily: 'Cairo',
                                          fontSize: 16,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),
                              FlashButton(
                                label: widget.l.exportPdf,
                                icon: Icons.picture_as_pdf,
                                onPressed: () =>
                                    _exportPdfReport(col, exp, wrk),
                              ),
                            ],
                          ),
                        ),
                        // الدفعات
                        _DetailTabList(
                          snap: paySnap,
                          labelKey: 'amount',
                          l: widget.l,
                          onAdd: () => _addTabDialog('payments', ['amount']),
                        ),
                        // المصاريف
                        _DetailTabList(
                          snap: expSnap,
                          labelKey: 'cost',
                          extraKey: 'description',
                          l: widget.l,
                          onAdd: () => _addTabDialog('expenses', [
                            'description',
                            'cost',
                          ]),
                        ),
                        // العمال
                        _DetailTabList(
                          snap: workSnap,
                          labelKey: 'wage',
                          extraKey: 'workerName',
                          l: widget.l,
                          onAdd: () =>
                              _addTabDialog('workers', ['workerName', 'wage']),
                        ),
                      ],
                    );
                  },
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _DetailTabList extends StatelessWidget {
  final AsyncSnapshot<QuerySnapshot> snap;
  final String labelKey;
  final String? extraKey;
  final L l;
  final VoidCallback onAdd;

  const _DetailTabList({
    required this.snap,
    required this.labelKey,
    this.extraKey,
    required this.l,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    if (!snap.hasData) return const Center(child: CircularProgressIndicator());

    final docs = snap.data!.docs;

    return Scaffold(
      floatingActionButton: FloatingActionButton(
        onPressed: onAdd,
        mini: true,
        child: const Icon(Icons.add),
      ),
      body: docs.isEmpty
          ? Center(
              child: Text(
                l.noData,
                style: const TextStyle(fontFamily: 'Cairo'),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: docs.length,
              itemBuilder: (context, idx) {
                final d = docs[idx].data() as Map<String, dynamic>? ?? {};

                return Card(
                  child: ListTile(
                    title: Text(
                      '${d[labelKey] ?? 0} ${l.sar}',
                      style: const TextStyle(
                        fontFamily: 'Cairo',
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: extraKey != null && d[extraKey] != null
                        ? Text(
                            '${d[extraKey]}',
                            style: const TextStyle(fontFamily: 'Cairo'),
                          )
                        : null,
                  ),
                );
              },
            ),
    );
  }
}

Future<pw.Document> generateInvoicePdf() async {
  final pdf = pw.Document();

  // 1. تحميل ملف الخط العربي من الـ assets لحل مشكلة المربعات
  final fontData = await rootBundle.load("assets/fonts/Cairo-Regular.ttf");
  final cairoFont = pw.Font.ttf(fontData);

  // 2. بناء الصفحة وتطبيق الخط والاتجاه العربي
  pdf.addPage(
    pw.Page(
      pageFormat: PdfPageFormat.a4,
      theme: pw.ThemeData.withFont(base: cairoFont), // تطبيق الخط على المستند
      build: (pw.Context context) {
        return pw.Directionality(
          textDirection:
              pw.TextDirection.rtl, // توجيه النص من اليمين إلى اليسار
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Center(
                child: pw.Text(
                  'مؤسسة الأحساء للديكور والمقاولات',
                  style: pw.TextStyle(
                    fontSize: 24,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
              ),
              pw.SizedBox(height: 20),
              pw.Text(
                'تفاصيل الفاتورة / العقد:',
                style: pw.TextStyle(fontSize: 18),
              ),
              // أضف بقية نصوص الفاتورة هنا
            ],
          ),
        );
      },
    ),
  );

  return pdf;
}
