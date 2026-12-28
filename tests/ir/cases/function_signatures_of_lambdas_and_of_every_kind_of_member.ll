target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?f2@@YAPEBDZZ"(...) {
L0:
  ret ptr @.str.0
}

define dso_local ptr @"??$sp@H@@YAPEBDH@Z"(i32 %a0) {
L0:
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v35, align 4
  ret ptr @.str.1
}

define dso_local ptr @"?versioned@v1@N@@YAPEBDXZ"() {
L0:
  ret ptr @.str.2
}

define internal ptr @"lambda.1"(ptr %closure, i32 %a0, ptr %a1) {
L0:
  %v52 = alloca i32, align 4
  %v53 = alloca ptr, align 8
  store i32 %a0, ptr %v52, align 4
  store ptr %a1, ptr %v53, align 8
  ret ptr @.str.3
}

define dso_local ptr @"?l1@@YAPEBDH@Z"(i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v50, align 4
  %t0 = load i32, ptr %v50, align 4
  %t1 = call ptr @"lambda.1"(ptr %m0, i32 %t0, ptr @.str.4)
  ret ptr %t1
}

define internal ptr @"lambda.3"(ptr %closure, i8 %a0) {
L0:
  %v55 = alloca i8, align 1
  store i8 %a0, ptr %v55, align 1
  ret ptr @.str.5
}

define internal ptr @"lambda.2"(ptr %closure) {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"lambda.3"(ptr %m0, i8 97)
  ret ptr %t0
}

define dso_local ptr @"?l2@@YAPEBDXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"lambda.2"(ptr %m0)
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v61 = alloca [1 x i8], align 1
  %v62 = alloca [1 x i8], align 1
  %v63 = alloca [1 x i8], align 1
  %v64 = alloca i32, align 4
  %t0 = call ptr @"?a@V@@QECAPEBDXZ"(ptr %v61)
  %t1 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t0, ptr @.str.6)
  %t2 = call ptr @"?b@V@@QEHAAPEBDXZ"(ptr %m0)
  %t3 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t2, ptr @.str.7)
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v64, align 4
  %t5 = call ptr @"?c@V@@QEGBAPEBDXZ"(ptr %v62)
  %t6 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t5, ptr @.str.8)
  %t7 = call ptr (i32, ...) @"?s@V@@SAPEBDHZZ"(i32 1)
  %t8 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t7, ptr @.str.9)
  %t9 = add nsw i32 %t6, %t8
  %t10 = load i32, ptr %v64, align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr %v64, align 4
  %t12 = call ptr @"?fr@@YAPEBDAEAUV@@@Z"(ptr %v61)
  %t13 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t12, ptr @.str.10)
  %t14 = call ptr (...) @"?f2@@YAPEBDZZ"(i32 1)
  %t15 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t14, ptr @.str.11)
  %t16 = add nsw i32 %t13, %t15
  %t17 = load i32, ptr %v64, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v64, align 4
  %t19 = call ptr @"?a@?$TV@H@@QECAPEBDXZ"(ptr %v63)
  %t20 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t19, ptr @.str.12)
  %t21 = call ptr (ptr, i32, ...) @"?c@?$TV@H@@QEAAPEBDHZZ"(ptr %v63, i32 1)
  %t22 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t21, ptr @.str.13)
  %t23 = add nsw i32 %t20, %t22
  %t24 = load i32, ptr %v64, align 4
  %t25 = add nsw i32 %t24, %t23
  store i32 %t25, ptr %v64, align 4
  %t26 = call ptr @"??$sp@H@@YAPEBDH@Z"(i32 1)
  %t27 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t26, ptr @.str.14)
  %t28 = call ptr @"?versioned@v1@N@@YAPEBDXZ"()
  %t29 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t28, ptr @.str.15)
  %t30 = add nsw i32 %t27, %t29
  %t31 = load i32, ptr %v64, align 4
  %t32 = add nsw i32 %t31, %t30
  store i32 %t32, ptr %v64, align 4
  %t33 = load i8, ptr %m1, align 1
  %t34 = call ptr @"??$of@UW@v1@N@@@v1@N@@YAPEBDUW@01@@Z"(i8 %t33)
  %t35 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t34, ptr @.str.16)
  %t36 = call ptr @"?f1@@YAPEBDXZ"()
  %t37 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t36, ptr @.str.17)
  %t38 = add nsw i32 %t35, %t37
  %t39 = load i32, ptr %v64, align 4
  %t40 = add nsw i32 %t39, %t38
  store i32 %t40, ptr %v64, align 4
  %t41 = call ptr @"?l1@@YAPEBDH@Z"(i32 1)
  %t42 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t41, ptr @.str.18)
  %t43 = load i32, ptr %v64, align 4
  %t44 = add nsw i32 %t43, %t42
  store i32 %t44, ptr %v64, align 4
  %t45 = call ptr @"?l2@@YAPEBDXZ"()
  %t46 = call i32 @"?same@@YAHPEBD0@Z"(ptr %t45, ptr @.str.19)
  %t47 = load i32, ptr %v64, align 4
  %t48 = add nsw i32 %t47, %t46
  store i32 %t48, ptr %v64, align 4
  %t49 = load i32, ptr %v64, align 4
  %t50 = mul nsw i32 %t49, 100
  %t51 = call i32 @"??$l4@N@@YAHN@Z"(double 0x3FF0000000000000)
  %t52 = add nsw i32 %t50, %t51
  ret i32 %t52
}

define linkonce_odr dso_local ptr @"?a@V@@QECAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.20
}

$"?a@V@@QECAPEBDXZ" = comdat any

define internal i32 @"?same@@YAHPEBD0@Z"(ptr %a0, ptr %a1) {
L0:
  %v11 = alloca ptr, align 8
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  store ptr %a1, ptr %v12, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L4, label %L5
L4:
  %t4 = load ptr, ptr %v11, align 8
  %t5 = load i8, ptr %t4, align 1
  %t6 = load ptr, ptr %v12, align 8
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t5 to i32
  %t9 = sext i8 %t7 to i32
  %t10 = icmp eq i32 %t8, %t9
  br label %L5
L5:
  %t11 = phi i1 [ false, %L1 ], [ %t10, %L4 ]
  br i1 %t11, label %L2, label %L3
L2:
  %t12 = load ptr, ptr %v11, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 1
  store ptr %t13, ptr %v11, align 8
  %t14 = load ptr, ptr %v12, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 1
  store ptr %t15, ptr %v12, align 8
  br label %L1
L3:
  %t16 = load ptr, ptr %v11, align 8
  %t17 = load i8, ptr %t16, align 1
  %t18 = load ptr, ptr %v12, align 8
  %t19 = load i8, ptr %t18, align 1
  %t20 = sext i8 %t17 to i32
  %t21 = sext i8 %t19 to i32
  %t22 = icmp eq i32 %t20, %t21
  %t23 = zext i1 %t22 to i32
  ret i32 %t23
}

define linkonce_odr dso_local ptr @"?b@V@@QEHAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.21
}

$"?b@V@@QEHAAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?c@V@@QEGBAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.22
}

$"?c@V@@QEGBAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?s@V@@SAPEBDHZZ"(i32 %a0, ...) comdat {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  ret ptr @.str.23
}

$"?s@V@@SAPEBDHZZ" = comdat any

define linkonce_odr dso_local ptr @"?fr@@YAPEBDAEAUV@@@Z"(ptr %a0) comdat {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  ret ptr @.str.24
}

$"?fr@@YAPEBDAEAUV@@@Z" = comdat any

define linkonce_odr dso_local ptr @"?a@?$TV@H@@QECAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.25
}

$"?a@?$TV@H@@QECAPEBDXZ" = comdat any

define linkonce_odr dso_local ptr @"?c@?$TV@H@@QEAAPEBDHZZ"(ptr %this, i32 %a0, ...) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v28, align 4
  ret ptr @.str.26
}

$"?c@?$TV@H@@QEAAPEBDHZZ" = comdat any

define linkonce_odr dso_local ptr @"??$of@UW@v1@N@@@v1@N@@YAPEBDUW@01@@Z"(i8 %a0) comdat {
L0:
  %v41 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v41, align 1
  ret ptr @.str.27
}

$"??$of@UW@v1@N@@@v1@N@@YAPEBDUW@01@@Z" = comdat any

define linkonce_odr dso_local ptr @"?f1@@YAPEBDXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call ptr @"?m@S@?1??f1@@YAPEBDXZ@QEAAPEBDXZ"(ptr %m0)
  ret ptr %t0
}

$"?f1@@YAPEBDXZ" = comdat any

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v57 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  %t0 = trunc i64 67 to i32
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$l4@N@@YAHN@Z"(double %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v57 = alloca double, align 8
  store double %a0, ptr %v57, align 8
  %t0 = load double, ptr %v57, align 8
  store double %t0, ptr %m0, align 8
  %t1 = call i32 @"lambda.4"(ptr %m0)
  ret i32 %t1
}

$"??$l4@N@@YAHN@Z" = comdat any

define linkonce_odr dso_local ptr @"?m@S@?1??f1@@YAPEBDXZ@QEAAPEBDXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @.str.28
}

$"?m@S@?1??f1@@YAPEBDXZ@QEAAPEBDXZ" = comdat any

@.str.0 = private unnamed_addr constant [28 x i8] c"const char *__cdecl f2(...)\00", align 1

@.str.1 = private unnamed_addr constant [28 x i8] c"const char *__cdecl sp(int)\00", align 1

@.str.2 = private unnamed_addr constant [39 x i8] c"const char *__cdecl N::versioned(void)\00", align 1

@.str.3 = private unnamed_addr constant [93 x i8] c"auto __cdecl l1(int)::(anonymous class)::operator()(auto, const char *) const [x:auto = int]\00", align 1

@.str.4 = private unnamed_addr constant [1 x i8] c"\00", align 1

@.str.5 = private unnamed_addr constant [88 x i8] c"auto __cdecl l2()::(anonymous class)::operator()()::(anonymous class)::operator()(char)\00", align 1

@.str.6 = private unnamed_addr constant [40 x i8] c"const char *__cdecl V::a(void) volatile\00", align 1

@.str.7 = private unnamed_addr constant [34 x i8] c"const char *__cdecl V::b(void) &&\00", align 1

@.str.8 = private unnamed_addr constant [39 x i8] c"const char *__cdecl V::c(void) const &\00", align 1

@.str.9 = private unnamed_addr constant [42 x i8] c"static const char *__cdecl V::s(int, ...)\00", align 1

@.str.10 = private unnamed_addr constant [28 x i8] c"const char *__cdecl fr(V &)\00", align 1

@.str.11 = private unnamed_addr constant [28 x i8] c"const char *__cdecl f2(...)\00", align 1

@.str.12 = private unnamed_addr constant [56 x i8] c"const char *__cdecl TV<int>::a(void) volatile [T = int]\00", align 1

@.str.13 = private unnamed_addr constant [51 x i8] c"const char *__cdecl TV<int>::c(int, ...) [T = int]\00", align 1

@.str.14 = private unnamed_addr constant [28 x i8] c"const char *__cdecl sp(int)\00", align 1

@.str.15 = private unnamed_addr constant [39 x i8] c"const char *__cdecl N::versioned(void)\00", align 1

@.str.16 = private unnamed_addr constant [32 x i8] c"const char *N::of(T) [T = N::W]\00", align 1

@.str.17 = private unnamed_addr constant [37 x i8] c"const char *__cdecl f1()::S::m(void)\00", align 1

@.str.18 = private unnamed_addr constant [93 x i8] c"auto __cdecl l1(int)::(anonymous class)::operator()(auto, const char *) const [x:auto = int]\00", align 1

@.str.19 = private unnamed_addr constant [88 x i8] c"auto __cdecl l2()::(anonymous class)::operator()()::(anonymous class)::operator()(char)\00", align 1

@.str.20 = private unnamed_addr constant [40 x i8] c"const char *__cdecl V::a(void) volatile\00", align 1

@.str.21 = private unnamed_addr constant [34 x i8] c"const char *__cdecl V::b(void) &&\00", align 1

@.str.22 = private unnamed_addr constant [39 x i8] c"const char *__cdecl V::c(void) const &\00", align 1

@.str.23 = private unnamed_addr constant [42 x i8] c"static const char *__cdecl V::s(int, ...)\00", align 1

@.str.24 = private unnamed_addr constant [28 x i8] c"const char *__cdecl fr(V &)\00", align 1

@.str.25 = private unnamed_addr constant [56 x i8] c"const char *__cdecl TV<int>::a(void) volatile [T = int]\00", align 1

@.str.26 = private unnamed_addr constant [51 x i8] c"const char *__cdecl TV<int>::c(int, ...) [T = int]\00", align 1

@.str.27 = private unnamed_addr constant [32 x i8] c"const char *N::of(T) [T = N::W]\00", align 1

@.str.28 = private unnamed_addr constant [37 x i8] c"const char *__cdecl f1()::S::m(void)\00", align 1

