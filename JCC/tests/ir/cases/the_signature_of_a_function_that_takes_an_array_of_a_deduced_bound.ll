target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?where@@YAPEBDPEBD@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  %t0 = load ptr, ptr %v11, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v48 = alloca [3 x i32], align 4
  %v49 = alloca [4 x i8], align 1
  %v50 = alloca [1 x i8], align 1
  %t0 = call ptr @"?k@?$Arr@H$02@@QEAAPEBDAEAY02H@Z"(ptr %v50, ptr %v48)
  %t1 = call ptr @"?p@?$Arr@H$02@@QEAAPEBDPEAY03H@Z"(ptr %v50, ptr null)
  %t2 = call ptr @"?k@?$Arr@H$02@@QEAAPEBDAEAY02H@Z"(ptr %v50, ptr %v48)
  %t3 = call i32 @"?len@@YAHPEBD@Z"(ptr %t2)
  %t4 = call ptr @"?p@?$Arr@H$02@@QEAAPEBDPEAY03H@Z"(ptr %v50, ptr null)
  %t5 = call i32 @"?len@@YAHPEBD@Z"(ptr %t4)
  %t6 = add nsw i32 %t3, %t5
  %t7 = call ptr @"??$f3@$03@@YAPEBDAEAY03$$CBD@Z"(ptr @.str.0)
  %t8 = call i32 @"?len@@YAHPEBD@Z"(ptr %t7)
  %t9 = add nsw i32 %t6, %t8
  store i32 1, ptr %m0, align 4
  %t10 = call ptr @"??$f4@D$04H$$BY01D@@YAPEBDAEAY04$$CBDAEBHAEAY01$$CBD@Z"(ptr @.str.2, ptr %m0, ptr @.str.1)
  %t11 = call i32 @"?len@@YAHPEBD@Z"(ptr %t10)
  %t12 = add nsw i32 %t9, %t11
  %t13 = call ptr @"??$f6@H@@YAPEBDAEAY02$$CBHPEAHH@Z"(ptr %v48, ptr %v48, i32 1)
  %t14 = call i32 @"?len@@YAHPEBD@Z"(ptr %t13)
  %t15 = add nsw i32 %t12, %t14
  %t16 = call ptr @"??$f7@$03@@YAPEBD$$QEAY03D@Z"(ptr %v49)
  %t17 = call i32 @"?len@@YAHPEBD@Z"(ptr %t16)
  %t18 = add nsw i32 %t15, %t17
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"?k@?$Arr@H$02@@QEAAPEBDAEAY02H@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = call ptr @"?where@@YAPEBDPEBD@Z"(ptr @.str.3)
  ret ptr %t0
}

$"?k@?$Arr@H$02@@QEAAPEBDAEAY02H@Z" = comdat any

define linkonce_odr dso_local ptr @"?p@?$Arr@H$02@@QEAAPEBDPEAY03H@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = call ptr @"?where@@YAPEBDPEBD@Z"(ptr @.str.4)
  ret ptr %t0
}

$"?p@?$Arr@H$02@@QEAAPEBDPEAY03H@Z" = comdat any

define internal i32 @"?len@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v44 = alloca ptr, align 8
  %v46 = alloca i32, align 4
  store ptr %a0, ptr %v44, align 8
  store i32 0, ptr %v46, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v46, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load ptr, ptr %v44, align 8
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = add nsw i32 %t4, %t7
  %t9 = srem i32 %t8, 100003
  store i32 %t9, ptr %v46, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %v44, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 1
  store ptr %t11, ptr %v44, align 8
  br label %L1
L4:
  %t12 = load i32, ptr %v46, align 4
  ret i32 %t12
}

define linkonce_odr dso_local ptr @"??$f3@$03@@YAPEBDAEAY03$$CBD@Z"(ptr %a0) comdat {
L0:
  %v15 = alloca ptr, align 8
  store ptr %a0, ptr %v15, align 8
  %t0 = call ptr @"?where@@YAPEBDPEBD@Z"(ptr @.str.5)
  ret ptr %t0
}

$"??$f3@$03@@YAPEBDAEAY03$$CBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??$f4@D$04H$$BY01D@@YAPEBDAEAY04$$CBDAEBHAEAY01$$CBD@Z"(ptr %a0, ptr %a1, ptr %a2) comdat {
L0:
  %v21 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  store ptr %a1, ptr %v52, align 8
  store ptr %a2, ptr %v53, align 8
  %t0 = call ptr @"?where@@YAPEBDPEBD@Z"(ptr @.str.6)
  ret ptr %t0
}

$"??$f4@D$04H$$BY01D@@YAPEBDAEAY04$$CBDAEBHAEAY01$$CBD@Z" = comdat any

define linkonce_odr dso_local ptr @"??$f6@H@@YAPEBDAEAY02$$CBHPEAHH@Z"(ptr %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  %v28 = alloca i32, align 4
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  store i32 %a2, ptr %v28, align 4
  %t0 = call ptr @"?where@@YAPEBDPEBD@Z"(ptr @.str.7)
  ret ptr %t0
}

$"??$f6@H@@YAPEBDAEAY02$$CBHPEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$f7@$03@@YAPEBD$$QEAY03D@Z"(ptr %a0) comdat {
L0:
  %v41 = alloca ptr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = call ptr @"?where@@YAPEBDPEBD@Z"(ptr @.str.8)
  ret ptr %t0
}

$"??$f7@$03@@YAPEBD$$QEAY03D@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1

@.str.2 = private unnamed_addr constant [5 x i8] c"abcd\00", align 1

@.str.3 = private unnamed_addr constant [62 x i8] c"const char *__cdecl Arr<int, 3>::k(T (&)[N]) [T = int, N = 3]\00", align 1

@.str.4 = private unnamed_addr constant [66 x i8] c"const char *__cdecl Arr<int, 3>::p(T (*)[N + 1]) [T = int, N = 3]\00", align 1

@.str.5 = private unnamed_addr constant [51 x i8] c"const char *__cdecl f3(const char (&)[N]) [N = 4U]\00", align 1

@.str.6 = private unnamed_addr constant [94 x i8] c"const char *__cdecl f4(const C (&)[N], const A &...) [C = char, N = 5ULL, A = <int, char[2]>]\00", align 1

@.str.7 = private unnamed_addr constant [59 x i8] c"const char *__cdecl f6(const T (&)[3], T *, int) [T = int]\00", align 1

@.str.8 = private unnamed_addr constant [46 x i8] c"const char *__cdecl f7(char (&&)[N]) [N = 4U]\00", align 1

