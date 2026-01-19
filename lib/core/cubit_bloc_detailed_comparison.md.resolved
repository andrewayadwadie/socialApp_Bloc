# 📘 دليل مفصل: Cubit vs Bloc - كود جنب بعض مع شرح كامل

## 📋 المحتويات
1. [الأساسيات](#basics)
2. [States - الحالات](#states)
3. [Cubit - الكود الكامل](#cubit-full)
4. [Bloc - الكود الكامل](#bloc-full)
5. [المقارنة المباشرة](#direct-comparison)
6. [Models و Lists](#models-lists)
7. [الخلاصة](#summary)

---

## 🎯 الأساسيات {#basics}

### ما هي إدارة الحالة؟

**المشكلة:**
- عندك تطبيق Flutter
- المستخدم يسجل دخول → البيانات تتغير
- رسالة جديدة توصل → الشاشة محتاجة تتحدث
- **إزاي الـ UI يعرف إن حاجة اتغيرت؟**

**الحل:**
استخدام **State Management** - نظام يخلي الـ UI يسمع للتغييرات ويتحدث تلقائياً.

### الفرق الأساسي:

```
Cubit:  UI → Function → emit(State) → UI Updates
Bloc:   UI → Event → Bloc → emit(State) → UI Updates
```

**Cubit** = تنادي على دالة مباشرة  
**Bloc** = ترسل حدث (Event) والـ Bloc يعالجه

---

## 📦 States - الحالات {#states}

> **مهم:** الـ States **متشابهة تماماً** في Cubit و Bloc

### الكود:

```dart
// ============================================
// States - نفس الكود للاثنين
// ============================================

// الأب لكل الحالات
// abstract = مينفعش نعمل منه object
abstract class AuthStates {}

// ============================================
// الحالة الأولية - أول ما التطبيق يفتح
// ============================================
class AuthInitialState extends AuthStates {}

// ============================================
// حالة التحميل - لما نستنى رد من Firebase
// ============================================
class AuthLoadingState extends AuthStates {}

// ============================================
// حالة النجاح - لما العملية تنجح
// ============================================
class AuthSuccessState extends AuthStates {}

// ============================================
// حالة الخطأ - لما يحصل مشكلة
// ============================================
class AuthErrorState extends AuthStates {
  // رسالة الخطأ اللي هنعرضها للمستخدم
  String message;
  
  // Constructor يستقبل الرسالة
  AuthErrorState(this.message);
}
```

### 💡 ملاحظات مهمة:

1. **abstract class** = كلاس أب، مش هنعمل منه objects
2. **extends** = كل حالة بترث من `AuthStates`
3. **لو State فيها بيانات** (زي `message`) → نحطها في constructor
4. **نفس الـ States** تستخدم مع Cubit و Bloc

---

## 🧊 Cubit - الكود الكامل {#cubit-full}

### الفكرة:
Cubit = كلاس فيه **دوال (Functions)** كل دالة بتعمل حاجة معينة وبتغير الحالة.

### الكود الكامل مع الشرح:

```dart
// ============================================
// IMPORTS
// ============================================
import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'AuthStates.dart';

// ============================================
// CUBIT CLASS
// ============================================
class AuthCubit extends Cubit<AuthStates> {
  
  // ==========================================
  // CONSTRUCTOR - البداية
  // ==========================================
  // super(AuthInitialState()) = ابدأ بالحالة الأولية
  AuthCubit() : super(AuthInitialState());
  
  // ==========================================
  // GETTER - عشان نوصل للـ Cubit بسهولة
  // ==========================================
  // بدل ما نكتب: BlocProvider.of<AuthCubit>(context)
  // نكتب: AuthCubit.get(context)
  static AuthCubit get(context) => BlocProvider.of(context);
  
  // ==========================================
  // REGISTER FUNCTION - تسجيل حساب جديد
  // ==========================================
  Future<void> registerUser(String email, String password) async {
    
    // ========== STEP 1: Loading ==========
    // قول للـ UI: استنى شوية، أنا بشتغل
    emit(AuthLoadingState());
    
    try {
      // ========== STEP 2: Firebase Call ==========
      // حاول تعمل حساب جديد في Firebase
      UserCredential user = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // ========== STEP 3: Success ==========
      // لو وصلت هنا يبقى نجح
      emit(AuthSuccessState());
      
      // للتجربة - اطبع البيانات
      print('Email: $email');
      print('Password: $password');
      
    } on FirebaseAuthException catch (ex) {
      // ========== STEP 4: Firebase Errors ==========
      // لو Firebase رجع خطأ معين
      
      if (ex.code == 'email-already-in-use') {
        // الإيميل موجود قبل كده
        emit(AuthErrorState('هذا الإيميل مسجل بالفعل'));
        
      } else if (ex.code == 'weak-password') {
        // الباسورد ضعيف
        emit(AuthErrorState('كلمة المرور ضعيفة جداً'));
        
      } else if (ex.code == 'invalid-email') {
        // الإيميل غلط
        emit(AuthErrorState('الإيميل غير صحيح'));
        
      } else {
        // أي خطأ تاني من Firebase
        emit(AuthErrorState('فشل التسجيل: ${ex.message}'));
      }
      
    } catch (e) {
      // ========== STEP 5: Unknown Errors ==========
      // أي خطأ مش متوقع
      emit(AuthErrorState('حدث خطأ. حاول مرة أخرى'));
    }
  }
  
  // ==========================================
  // LOGIN FUNCTION - تسجيل الدخول
  // ==========================================
  Future<void> loginUser(String email, String password) async {
    
    // ========== STEP 1: Loading ==========
    emit(AuthLoadingState());
    
    try {
      // ========== STEP 2: Firebase Login ==========
      UserCredential user = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // ========== STEP 3: Success ==========
      emit(AuthSuccessState());
      
    } on FirebaseAuthException catch (ex) {
      // ========== STEP 4: Firebase Errors ==========
      
      if (ex.code == 'user-not-found') {
        // المستخدم مش موجود
        emit(AuthErrorState('لا يوجد مستخدم بهذا الإيميل'));
        
      } else if (ex.code == 'wrong-password') {
        // الباسورد غلط
        emit(AuthErrorState('كلمة المرور خاطئة'));
        
      } else if (ex.code == 'invalid-email') {
        // الإيميل غلط
        emit(AuthErrorState('الإيميل غير صحيح'));
        
      } else if (ex.code == 'user-disabled') {
        // الحساب متعطل
        emit(AuthErrorState('هذا الحساب معطل'));
        
      } else {
        // أي خطأ تاني
        emit(AuthErrorState('فشل تسجيل الدخول: ${ex.message}'));
      }
      
    } catch (e) {
      // ========== STEP 5: Unknown Errors ==========
      emit(AuthErrorState('حدث خطأ. حاول مرة أخرى'));
    }
  }
}
```

### 📌 النقاط المهمة في Cubit:

1. **`emit()`** = الدالة اللي بتغير الحالة
2. **`try-catch`** = للتعامل مع الأخطاء
3. **`on FirebaseAuthException`** = أخطاء Firebase المحددة
4. **الدوال مباشرة** = `loginUser()`, `registerUser()`
5. **بدون `required`** = الكود أبسط للمبتدئين

---

## 🎛️ Bloc - الكود الكامل {#bloc-full}

### الفكرة:
Bloc = **Events** (أحداث) تدخل → **Handlers** (معالجات) تشتغل → **States** (حالات) تخرج

### 1️⃣ Events - الأحداث:

```dart
// ============================================
// EVENTS - الأحداث اللي ممكن تحصل
// ============================================

// الأب لكل الأحداث
abstract class AuthEvent {}

// ============================================
// حدث تسجيل الدخول
// ============================================
class LoginEvent extends AuthEvent {
  // البيانات المطلوبة للـ Login
  String email;
  String password;
  
  // Constructor يستقبل البيانات
  LoginEvent(this.email, this.password);
}

// ============================================
// حدث تسجيل حساب جديد
// ============================================
class RegisterEvent extends AuthEvent {
  String email;
  String password;
  
  RegisterEvent(this.email, this.password);
}

// ============================================
// حدث تسجيل الخروج
// ============================================
class LogoutEvent extends AuthEvent {}

// ============================================
// حدث التحقق من حالة المستخدم
// ============================================
class CheckAuthEvent extends AuthEvent {}
```

### 2️⃣ Bloc Class - المعالج الرئيسي:

```dart
// ============================================
// IMPORTS
// ============================================
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'AuthEvents.dart';
import 'AuthStates.dart';

// ============================================
// BLOC CLASS
// ============================================
class AuthBloc extends Bloc<AuthEvent, AuthStates> {
  
  // ==========================================
  // CONSTRUCTOR - تسجيل المعالجات
  // ==========================================
  AuthBloc() : super(AuthInitialState()) {
    
    // ================= LOGIN EVENT =================
    // معالج تسجيل الدخول - مباشرة بدون دالة منفصلة
    on<LoginEvent>((event, emit) async {
      
      // ========== STEP 1: Loading ==========
      emit(AuthLoadingState());
      
      try {
        // ========== STEP 2: Firebase Login ==========
        // استخدم البيانات من الـ Event
        UserCredential credential = await FirebaseAuth.instance
            .signInWithEmailAndPassword(
          email: event.email,      // من الـ Event
          password: event.password, // من الـ Event
        );
        
        // ========== STEP 3: Success ==========
        emit(AuthSuccessState());
        
      } on FirebaseAuthException catch (ex) {
        // ========== STEP 4: Firebase Errors ==========
        
        if (ex.code == 'user-not-found') {
          emit(AuthErrorState('لا يوجد مستخدم بهذا الإيميل'));
        } else if (ex.code == 'wrong-password') {
          emit(AuthErrorState('كلمة المرور خاطئة'));
        } else if (ex.code == 'invalid-email') {
          emit(AuthErrorState('الإيميل غير صحيح'));
        } else {
          emit(AuthErrorState('فشل تسجيل الدخول: ${ex.message}'));
        }
        
      } catch (e) {
        // ========== STEP 5: Unknown Errors ==========
        emit(AuthErrorState('حدث خطأ. حاول مرة أخرى'));
      }
    });
    
    // ================= REGISTER EVENT =================
    // معالج التسجيل - مباشرة بدون دالة منفصلة
    on<RegisterEvent>((event, emit) async {
      
      emit(AuthLoadingState());
      
      try {
        UserCredential credential = await FirebaseAuth.instance
            .createUserWithEmailAndPassword(
          email: event.email,
          password: event.password,
        );
        
        emit(AuthSuccessState());
        
      } on FirebaseAuthException catch (ex) {
        
        if (ex.code == 'email-already-in-use') {
          emit(AuthErrorState('هذا الإيميل مسجل بالفعل'));
        } else if (ex.code == 'weak-password') {
          emit(AuthErrorState('كلمة المرور ضعيفة جداً'));
        } else if (ex.code == 'invalid-email') {
          emit(AuthErrorState('الإيميل غير صحيح'));
        } else {
          emit(AuthErrorState('فشل التسجيل: ${ex.message}'));
        }
        
      } catch (e) {
        emit(AuthErrorState('حدث خطأ. حاول مرة أخرى'));
      }
    });
    
    // ================= LOGOUT EVENT =================
    // معالج تسجيل الخروج
    on<LogoutEvent>((event, emit) async {
      
      try {
        // تسجيل خروج من Firebase
        await FirebaseAuth.instance.signOut();
        
        // رجوع للحالة الأولية
        emit(AuthInitialState());
        
      } catch (e) {
        emit(AuthErrorState('فشل تسجيل الخروج'));
      }
    });
    
    // ================= CHECK AUTH EVENT =================
    // معالج التحقق من حالة المستخدم
    on<CheckAuthEvent>((event, emit) async {
      
      // جيب المستخدم الحالي
      User? user = FirebaseAuth.instance.currentUser;
      
      if (user != null) {
        // المستخدم مسجل دخول
        emit(AuthSuccessState());
      } else {
        // مفيش مستخدم
        emit(AuthInitialState());
      }
    });
  }
}
```

### 📌 النقاط المهمة في Bloc:

1. **Events** = كل حدث في كلاس لوحده
2. **`on<EventType>((event, emit) async { })`** = معالج مباشر inline
3. **`event`** = الحدث اللي جاي مع البيانات
4. **`emit`** = الأداة اللي بتطلع States
5. **كل المعالجات جوه Constructor** = أبسط وأوضح
6. **بدون دوال منفصلة** = كود أقل للمبتدئين


---

## ⚖️ المقارنة المباشرة {#direct-comparison}

### 📊 جدول المقارنة الشامل:

| المعيار | Cubit | Bloc |
|--------|-------|------|
| **الكود** | أقل | أكثر |
| **البساطة** | ⭐⭐⭐⭐⭐ | ⭐⭐⭐ |
| **التنظيم** | ⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| **Events** | ❌ مفيش | ✅ موجودة |
| **الاستدعاء** | `cubit.function()` | `bloc.add(Event())` |
| **التتبع** | صعب | سهل جداً |
| **للمبتدئين** | مثالي | صعب شوية |
| **للمشاريع الكبيرة** | مش مناسب | ممتاز |

### 🔄 مثال مقارنة: إرسال رسالة

#### مع Cubit:

```dart
// ========== في الـ Cubit ==========
void sendMessage(String text) async {
  emit(ChatLoadingState());
  
  try {
    await FirebaseFirestore.instance
        .collection('messages')
        .add({'text': text});
    
    emit(ChatSuccessState());
  } catch (e) {
    emit(ChatErrorState('فشل الإرسال'));
  }
}

// ========== في الـ UI ==========
ElevatedButton(
  onPressed: () {
    // استدعاء مباشر للدالة
    context.read<ChatCubit>().sendMessage('مرحباً');
  },
  child: Text('إرسال'),
)
```

#### مع Bloc:

```dart
// ========== Event ==========
class SendMessageEvent extends ChatEvent {
  String text;
  SendMessageEvent(this.text);
}

// ========== في الـ Bloc ==========
on<SendMessageEvent>((event, emit) async {
  emit(ChatLoadingState());
  
  try {
    await FirebaseFirestore.instance
        .collection('messages')
        .add({'text': event.text});
    
    emit(ChatSuccessState());
  } catch (e) {
    emit(ChatErrorState('فشل الإرسال'));
  }
});

// ========== في الـ UI ==========
ElevatedButton(
  onPressed: () {
    // إرسال Event
    context.read<ChatBloc>().add(
      SendMessageEvent('مرحباً'),
    );
  },
  child: Text('إرسال'),
)
```

### 💡 الفرق الجوهري:

```
Cubit: cubit.sendMessage('مرحباً')     ← دالة مباشرة
Bloc:  bloc.add(SendMessageEvent(...)) ← إرسال حدث
```

---

## 📦 Models و Lists {#models-lists}

### القاعدة الذهبية:

```
Model     → ملف منفصل
Data      → داخل Cubit/Bloc
State     → ينقل الداتا
UI        → يعرض فقط
```

### مثال: Model + Cubit

```dart
// ============================================
// 📁 models/user_model.dart
// ============================================
class UserModel {
  String uid;
  String email;
  
  UserModel(this.uid, this.email);
}

// ============================================
// State مع Model
// ============================================
class AuthSuccessState extends AuthStates {
  UserModel user;  // الموديل هنا
  AuthSuccessState(this.user);
}

// ============================================
// Cubit مع Model
// ============================================
class AuthCubit extends Cubit<AuthStates> {
  
  // تخزين الموديل هنا
  UserModel? currentUser;
  
  Future<void> loginUser(String email, String password) async {
    emit(AuthLoadingState());
    
    try {
      UserCredential result = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      
      // إنشاء الموديل
      currentUser = UserModel(
        result.user!.uid,
        result.user!.email!,
      );
      
      // إرسال State مع الموديل
      emit(AuthSuccessState(currentUser!));
      
    } catch (e) {
      emit(AuthErrorState('فشل'));
    }
  }
}

// ============================================
// UI - استقبال الموديل
// ============================================
BlocConsumer<AuthCubit, AuthStates>(
  listener: (context, state) {
    if (state is AuthSuccessState) {
      // استخدام الموديل
      print('User: ${state.user.email}');
    }
  },
  builder: (context, state) {
    if (state is AuthSuccessState) {
      return Text('مرحباً ${state.user.email}');
    }
    return LoginForm();
  },
)
```

### مثال: List + Cubit

```dart
// ============================================
// State مع List
// ============================================
class MessagesLoadedState extends ChatStates {
  List<MessageModel> messages;
  MessagesLoadedState(this.messages);
}

// ============================================
// Cubit مع List
// ============================================
class ChatCubit extends Cubit<ChatStates> {
  
  // تخزين الليست هنا
  List<MessageModel> messages = [];
  
  Future<void> loadMessages() async {
    emit(ChatLoadingState());
    
    try {
      QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('messages')
          .get();
      
      // تحويل لـ Models
      messages = snapshot.docs
          .map((doc) => MessageModel.fromJson(doc.data()))
          .toList();
      
      // ⚠️ مهم: استخدم List.from()
      emit(MessagesLoadedState(List.from(messages)));
      
    } catch (e) {
      emit(ChatErrorState('فشل'));
    }
  }
}
```

### ⚠️ نصيحة مهمة: `List.from()`

```dart
// ❌ خطأ - نفس المرجع
emit(MessagesLoadedState(messages));

// ✅ صح - نسخة جديدة
emit(MessagesLoadedState(List.from(messages)));
```

**السبب:** Bloc بيقارن States، لو نفس المرجع مش هيعتبرها State جديد.

---

## 🎨 الاستخدام في UI

> **مهم:** الاستخدام في UI **متشابه تماماً** للاثنين

### 1️⃣ BlocProvider - توفير الـ Cubit/Bloc

```dart
// ========== مع Cubit ==========
BlocProvider(
  create: (context) => AuthCubit(),
  child: MyApp(),
)

// ========== مع Bloc ==========
BlocProvider(
  create: (context) => AuthBloc(),
  child: MyApp(),
)
```

### 2️⃣ BlocBuilder - بناء الـ UI

```dart
BlocBuilder<AuthCubit, AuthStates>(
  builder: (context, state) {
    
    // حسب الحالة
    if (state is AuthLoadingState) {
      return CircularProgressIndicator();
    }
    
    if (state is AuthSuccessState) {
      return HomePage();
    }
    
    if (state is AuthErrorState) {
      return Text(state.message);
    }
    
    // الحالة الأولية
    return LoginPage();
  },
)
```

### 3️⃣ BlocListener - الاستماع للتغييرات

```dart
BlocListener<AuthCubit, AuthStates>(
  listener: (context, state) {
    
    if (state is AuthSuccessState) {
      // نجح - اعرض رسالة
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تم تسجيل الدخول')),
      );
      
      // انتقل لصفحة تانية
      Navigator.pushNamed(context, '/home');
    }
    
    if (state is AuthErrorState) {
      // خطأ - اعرض رسالة
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(state.message),
          backgroundColor: Colors.red,
        ),
      );
    }
  },
  child: LoginForm(),
)
```

### 4️⃣ BlocConsumer - الاثنين مع بعض

```dart
// الأكثر استخداماً
BlocConsumer<AuthCubit, AuthStates>(
  
  // ========== LISTENER - للأكشن ==========
  listener: (context, state) {
    if (state is AuthSuccessState) {
      Navigator.pushNamed(context, '/home');
    }
    if (state is AuthErrorState) {
      showSnackBar(context, state.message);
    }
  },
  
  // ========== BUILDER - للـ UI ==========
  builder: (context, state) {
    
    if (state is AuthLoadingState) {
      return Center(
        child: CircularProgressIndicator(),
      );
    }
    
    return ElevatedButton(
      onPressed: () {
        // ========== مع Cubit ==========
        context.read<AuthCubit>().loginUser(email, password);
        
        // ========== مع Bloc ==========
        // context.read<AuthBloc>().add(
        //   LoginEvent(email, password),
        // );
      },
      child: Text('تسجيل الدخول'),
    );
  },
)
```

---

## 📝 الخلاصة {#summary}

### 🧊 Cubit

**الفكرة:**
- دوال مباشرة
- `emit()` لتغيير الحالة
- بسيط وسريع

**متى تستخدمه:**
- ✅ مشاريع صغيرة ومتوسطة
- ✅ أنت مبتدئ
- ✅ عاوز سرعة في التطوير
- ✅ Logic بسيط

**الكود:**
```dart
cubit.loginUser(email, password);
```

---

### 🎛️ Bloc

**الفكرة:**
- Events → Handlers → States
- منظم ومرتب
- قوي للمشاريع الكبيرة

**متى تستخدمه:**
- ✅ مشاريع كبيرة ومعقدة
- ✅ محتاج تتبع دقيق
- ✅ فريق كبير
- ✅ اختبارات شاملة

**الكود:**
```dart
bloc.add(LoginEvent(email, password));
```

---

### 🏆 النصيحة الذهبية

> **ابدأ بـ Cubit، وانتقل لـ Bloc لما تحتاجه**

**المسار المثالي:**
1. تعلم Cubit أولاً
2. اتقن المفاهيم الأساسية
3. انتقل لـ Bloc لما المشروع يكبر
4. استخدم الاثنين حسب الحاجة

**قاعدة عامة:**
- 80% من المشاريع → Cubit كافي
- 20% من المشاريع → محتاج Bloc

---

### ✅ الأخطاء الشائعة

| ❌ خطأ | ✅ صح |
|--------|------|
| تخزين List في UI | تخزين List في Cubit/Bloc |
| Firebase في UI | Firebase في Cubit/Bloc |
| Logic في State | Logic في Cubit/Bloc |
| `emit(messages)` | `emit(List.from(messages))` |
| Model في Cubit | Model في ملف منفصل |

---

**تم بحمد الله** 🎉  
*دليل شامل بشرح مبسط لـ Cubit و Bloc - بطريقة المبتدئين*
