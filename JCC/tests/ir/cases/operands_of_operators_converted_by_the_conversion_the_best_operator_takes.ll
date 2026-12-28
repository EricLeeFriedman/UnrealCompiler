target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?used@@3HA" = dso_local global i32 0, align 4

@"?number@@3HA" = dso_local global i32 7, align 4

@"?text@@3PEBDEB" = dso_local global <{ ptr }> <{ ptr @.str.0 }>, align 8

define dso_local i32 @"??Y@YAHNUTruth@@@Z"(double %a0, i8 %a1) {
L0:
  %v75 = alloca double, align 8
  %v76 = alloca [1 x i8], align 1
  store double %a0, ptr %v75, align 8
  store i8 %a1, ptr %v76, align 1
  %t0 = load double, ptr %v75, align 8
  %t1 = fptosi double %t0 to i32
  %t2 = add nsw i32 %t1, 14
  ret i32 %t2
}

define dso_local i32 @"?conditional@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v78 = alloca i8, align 1
  %v80 = alloca i32, align 4
  %v81 = alloca [1 x i8], align 1
  %v82 = alloca [1 x i8], align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v78, align 1
  store i32 3, ptr %v80, align 4
  %t1 = load i8, ptr %v78, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??BGivesPlace@@QEBAAEAHXZ"(ptr %v81)
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi ptr [ %t3, %L1 ], [ %v80, %L2 ]
  store i32 5, ptr %t4, align 4
  %t5 = load i32, ptr @"?used@@3HA", align 4
  %t6 = icmp ne i32 %t5, 1
  br i1 %t6, label %L5, label %L4
L4:
  %t7 = load i32, ptr @"?number@@3HA", align 4
  %t8 = icmp ne i32 %t7, 5
  br label %L5
L5:
  %t9 = phi i1 [ true, %L3 ], [ %t8, %L4 ]
  br i1 %t9, label %L7, label %L6
L6:
  %t10 = load i32, ptr %v80, align 4
  %t11 = icmp ne i32 %t10, 3
  br label %L7
L7:
  %t12 = phi i1 [ true, %L5 ], [ %t11, %L6 ]
  br i1 %t12, label %L8, label %L9
L8:
  ret i32 1
L9:
  %t13 = load i8, ptr %v78, align 1
  %t14 = trunc i8 %t13 to i1
  br i1 %t14, label %L10, label %L11
L10:
  br label %L12
L11:
  %t15 = call ptr @"??BGivesPlace@@QEBAAEAHXZ"(ptr %v81)
  br label %L12
L12:
  %t16 = phi ptr [ %v80, %L10 ], [ %t15, %L11 ]
  store i32 6, ptr %t16, align 4
  %t17 = load i32, ptr %v80, align 4
  %t18 = icmp ne i32 %t17, 6
  br i1 %t18, label %L14, label %L13
L13:
  %t19 = load i32, ptr @"?number@@3HA", align 4
  %t20 = icmp ne i32 %t19, 5
  br label %L14
L14:
  %t21 = phi i1 [ true, %L12 ], [ %t20, %L13 ]
  br i1 %t21, label %L15, label %L16
L15:
  ret i32 2
L16:
  %t22 = load i8, ptr %v78, align 1
  %t23 = trunc i8 %t22 to i1
  br i1 %t23, label %L17, label %L18
L17:
  %t24 = call ptr @"??$?BH@GivesAny@@QEAAAEAHXZ"(ptr %v82)
  br label %L19
L18:
  br label %L19
L19:
  %t25 = phi ptr [ %t24, %L17 ], [ %v80, %L18 ]
  %t26 = icmp eq ptr %t25, %v80
  br i1 %t26, label %L21, label %L20
L20:
  %t27 = load i32, ptr @"?used@@3HA", align 4
  %t28 = icmp ne i32 %t27, 2
  br label %L21
L21:
  %t29 = phi i1 [ true, %L19 ], [ %t28, %L20 ]
  br i1 %t29, label %L22, label %L23
L22:
  ret i32 3
L23:
  ret i32 0
}

define dso_local i32 @"?arithmetic@@YAHXZ"() {
L0:
  %v84 = alloca [1 x i8], align 1
  %v85 = alloca i32, align 4
  %v86 = alloca [1 x i8], align 1
  store i32 2, ptr %v85, align 4
  %t0 = call i8 @"??BLetter@@QEAADXZ"(ptr %v84)
  %t1 = load i32, ptr %v85, align 4
  %t2 = sext i8 %t0 to i32
  %t3 = add nsw i32 %t1, %t2
  store i32 %t3, ptr %v85, align 4
  %t4 = load i32, ptr @"?used@@3HA", align 4
  %t5 = icmp ne i32 %t4, 3
  br i1 %t5, label %L2, label %L1
L1:
  %t6 = load i32, ptr %v85, align 4
  %t7 = icmp ne i32 %t6, 99
  br label %L2
L2:
  %t8 = phi i1 [ true, %L0 ], [ %t7, %L1 ]
  br i1 %t8, label %L3, label %L4
L3:
  ret i32 4
L4:
  store i32 0, ptr @"?used@@3HA", align 4
  %t9 = call i8 @"??BLetter@@QEAADXZ"(ptr %v84)
  %t10 = sext i8 %t9 to i32
  %t11 = mul nsw i32 %t10, 2
  %t12 = icmp ne i32 %t11, 194
  br i1 %t12, label %L6, label %L5
L5:
  %t13 = load i32, ptr @"?used@@3HA", align 4
  %t14 = icmp ne i32 %t13, 3
  br label %L6
L6:
  %t15 = phi i1 [ true, %L4 ], [ %t14, %L5 ]
  br i1 %t15, label %L7, label %L8
L7:
  ret i32 5
L8:
  store i32 0, ptr @"?used@@3HA", align 4
  %t16 = call i8 @"??BLetter@@QEAADXZ"(ptr %v84)
  %t17 = sext i8 %t16 to i32
  %t18 = sub nsw i32 0, %t17
  %t19 = sub nsw i32 0, 97
  %t20 = icmp ne i32 %t18, %t19
  br i1 %t20, label %L10, label %L9
L9:
  %t21 = load i32, ptr @"?used@@3HA", align 4
  %t22 = icmp ne i32 %t21, 3
  br label %L10
L10:
  %t23 = phi i1 [ true, %L8 ], [ %t22, %L9 ]
  br i1 %t23, label %L11, label %L12
L11:
  ret i32 6
L12:
  %t24 = call zeroext i1 @"??BTruthOrScoped@@QEBA_NXZ"(ptr %v86)
  %t25 = load i32, ptr %v85, align 4
  %t26 = zext i1 %t24 to i32
  %t27 = sub nsw i32 %t25, %t26
  store i32 %t27, ptr %v85, align 4
  %t28 = load i32, ptr @"?used@@3HA", align 4
  %t29 = icmp ne i32 %t28, 5
  br i1 %t29, label %L14, label %L13
L13:
  %t30 = load i32, ptr %v85, align 4
  %t31 = icmp ne i32 %t30, 98
  br label %L14
L14:
  %t32 = phi i1 [ true, %L12 ], [ %t31, %L13 ]
  br i1 %t32, label %L15, label %L16
L15:
  ret i32 7
L16:
  ret i32 0
}

define dso_local i32 @"?changed@@YAHXZ"() {
L0:
  %v88 = alloca [1 x i8], align 1
  %t0 = call ptr @"??BChanged@@QEBAAEAIXZ"(ptr %v88)
  %t1 = load i32, ptr %t0, align 4
  %t2 = uitofp i32 %t1 to double
  %t3 = fadd double %t2, 0x3FF0000000000000
  %t4 = fptoui double %t3 to i32
  store i32 %t4, ptr %t0, align 4
  %t5 = load i32, ptr @"?used@@3HA", align 4
  %t6 = icmp ne i32 %t5, 9
  br i1 %t6, label %L1, label %L2
L1:
  ret i32 8
L2:
  store i32 0, ptr @"?used@@3HA", align 4
  %t7 = call ptr @"??BChanged@@QEBAAEAIXZ"(ptr %v88)
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul i32 %t8, 2
  store i32 %t9, ptr %t7, align 4
  %t10 = load i32, ptr @"?used@@3HA", align 4
  %t11 = icmp ne i32 %t10, 9
  br i1 %t11, label %L4, label %L3
L3:
  %t12 = call ptr @"??BChanged@@QEBAAEAIXZ"(ptr %v88)
  %t13 = load i32, ptr %t12, align 4
  %t14 = icmp ne i32 %t13, 10
  br label %L4
L4:
  %t15 = phi i1 [ true, %L2 ], [ %t14, %L3 ]
  br i1 %t15, label %L5, label %L6
L5:
  ret i32 9
L6:
  ret i32 0
}

define dso_local i32 @"?compared@@YAHXZ"() {
L0:
  %v90 = alloca [1 x i8], align 1
  %v91 = alloca [1 x i8], align 1
  store i32 0, ptr @"?used@@3HA", align 4
  %t0 = call ptr @"??BAnyPointer@@QEGBAAEAPEAXXZ"(ptr %v90)
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call ptr @"??BIntPointer@@QEBAPEBHXZ"(ptr %v91)
  %t3 = icmp eq ptr %t1, %t2
  br i1 %t3, label %L2, label %L1
L1:
  %t4 = load i32, ptr @"?used@@3HA", align 4
  %t5 = icmp ne i32 %t4, 13
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i32, ptr @"?used@@3HA", align 4
  %t7 = icmp ne i32 %t6, 31
  br label %L4
L4:
  %t8 = phi i1 [ false, %L1 ], [ %t7, %L3 ]
  br label %L2
L2:
  %t9 = phi i1 [ true, %L0 ], [ %t8, %L4 ]
  br i1 %t9, label %L5, label %L6
L5:
  ret i32 10
L6:
  store i32 0, ptr @"?used@@3HA", align 4
  %t10 = call ptr @"??BIntPointer@@QEBAPEBHXZ"(ptr %v91)
  %t11 = call ptr @"??BAnyPointer@@QEGBAAEAPEAXXZ"(ptr %v90)
  %t12 = load ptr, ptr %t11, align 8
  %t13 = icmp ne ptr %t10, %t12
  %t14 = xor i1 %t13, true
  br i1 %t14, label %L8, label %L7
L7:
  %t15 = load i32, ptr @"?used@@3HA", align 4
  %t16 = icmp ne i32 %t15, 13
  br i1 %t16, label %L9, label %L10
L9:
  %t17 = load i32, ptr @"?used@@3HA", align 4
  %t18 = icmp ne i32 %t17, 31
  br label %L10
L10:
  %t19 = phi i1 [ false, %L7 ], [ %t18, %L9 ]
  br label %L8
L8:
  %t20 = phi i1 [ true, %L6 ], [ %t19, %L10 ]
  br i1 %t20, label %L11, label %L12
L11:
  ret i32 11
L12:
  ret i32 0
}

define dso_local i32 @"?asked@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v92 = alloca i8, align 1
  %v94 = alloca [1 x i8], align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v92, align 1
  %t1 = call zeroext i1 @"??BTruth@@QEAA_NXZ"(ptr %v94)
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = load i32, ptr @"?used@@3HA", align 4
  %t4 = icmp ne i32 %t3, 11
  br label %L2
L2:
  %t5 = phi i1 [ true, %L0 ], [ %t4, %L1 ]
  br i1 %t5, label %L3, label %L4
L3:
  ret i32 12
L4:
  store i32 0, ptr @"?used@@3HA", align 4
  %t6 = load i8, ptr %v92, align 1
  %t7 = trunc i8 %t6 to i1
  br i1 %t7, label %L5, label %L6
L5:
  %t8 = call zeroext i1 @"??BTruth@@QEAA_NXZ"(ptr %v94)
  br label %L6
L6:
  %t9 = phi i1 [ false, %L4 ], [ %t8, %L5 ]
  %t10 = xor i1 %t9, true
  br i1 %t10, label %L8, label %L7
L7:
  %t11 = load i32, ptr @"?used@@3HA", align 4
  %t12 = icmp ne i32 %t11, 11
  br label %L8
L8:
  %t13 = phi i1 [ true, %L6 ], [ %t12, %L7 ]
  br i1 %t13, label %L9, label %L10
L9:
  ret i32 13
L10:
  ret i32 0
}

define dso_local i32 @"?assigned@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %v96 = alloca [8 x i8], align 4
  %v97 = alloca [8 x i8], align 4
  %v98 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v96, i8 0, i64 8, i1 false)
  store i32 21, ptr %v96, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v97, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v96, i64 4, i1 false)
  %t0 = load i32, ptr %m0, align 4
  %t1 = call i32 @"??4Assigned@@QEBAHUPart@@@Z"(ptr %v97, i32 %t0)
  %t2 = icmp ne i32 %t1, 21
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = load i32, ptr @"?used@@3HA", align 4
  %t4 = icmp ne i32 %t3, 12
  br label %L2
L2:
  %t5 = phi i1 [ true, %L0 ], [ %t4, %L1 ]
  br i1 %t5, label %L3, label %L4
L3:
  ret i32 14
L4:
  call void @llvm.memset.p0.i64(ptr align 4 %v98, i8 0, i64 4, i1 false)
  store i32 22, ptr %v98, align 4
  %t6 = load i32, ptr %v98, align 4
  store i32 %t6, ptr %m1, align 4
  %t7 = load i32, ptr %m1, align 4
  %t8 = call i32 @"??4Rvalue@@QEHAAHU0@@Z"(ptr %v98, i32 %t7)
  %t9 = icmp ne i32 %t8, 22
  br i1 %t9, label %L6, label %L5
L5:
  %t10 = load i32, ptr @"?used@@3HA", align 4
  %t11 = icmp ne i32 %t10, 13
  br label %L6
L6:
  %t12 = phi i1 [ true, %L4 ], [ %t11, %L5 ]
  br i1 %t12, label %L7, label %L8
L7:
  ret i32 15
L8:
  %t13 = load i8, ptr %m2, align 1
  %t14 = call i32 @"??Y@YAHNUTruth@@@Z"(double 0x3FF0000000000000, i8 %t13)
  %t15 = icmp ne i32 %t14, 15
  br i1 %t15, label %L9, label %L10
L9:
  ret i32 16
L10:
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v100 = alloca i32, align 4
  %v101 = alloca i32, align 4
  %v102 = alloca i32, align 4
  %v103 = alloca i32, align 4
  %v104 = alloca i32, align 4
  %t0 = call i32 @"?conditional@@YAH_N@Z"(i1 zeroext true)
  store i32 %t0, ptr %v100, align 4
  %t1 = load i32, ptr %v100, align 4
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v100, align 4
  ret i32 %t3
L2:
  %t4 = call i32 @"?arithmetic@@YAHXZ"()
  store i32 %t4, ptr %v101, align 4
  %t5 = load i32, ptr %v101, align 4
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L3, label %L4
L3:
  %t7 = load i32, ptr %v101, align 4
  ret i32 %t7
L4:
  %t8 = call i32 @"?changed@@YAHXZ"()
  store i32 %t8, ptr %v102, align 4
  %t9 = load i32, ptr %v102, align 4
  %t10 = icmp ne i32 %t9, 0
  br i1 %t10, label %L5, label %L6
L5:
  %t11 = load i32, ptr %v102, align 4
  ret i32 %t11
L6:
  %t12 = call i32 @"?compared@@YAHXZ"()
  store i32 %t12, ptr %v103, align 4
  %t13 = load i32, ptr %v103, align 4
  %t14 = icmp ne i32 %t13, 0
  br i1 %t14, label %L7, label %L8
L7:
  %t15 = load i32, ptr %v103, align 4
  ret i32 %t15
L8:
  %t16 = call i32 @"?asked@@YAH_N@Z"(i1 zeroext true)
  store i32 %t16, ptr %v104, align 4
  %t17 = load i32, ptr %v104, align 4
  %t18 = icmp ne i32 %t17, 0
  br i1 %t18, label %L9, label %L10
L9:
  %t19 = load i32, ptr %v104, align 4
  ret i32 %t19
L10:
  %t20 = call i32 @"?assigned@@YAHXZ"()
  ret i32 %t20
}

define linkonce_odr dso_local ptr @"??BGivesPlace@@QEBAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 1, ptr @"?used@@3HA", align 4
  ret ptr @"?number@@3HA"
}

$"??BGivesPlace@@QEBAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@GivesAny@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 2, ptr @"?used@@3HA", align 4
  ret ptr @"?held@?1???$?BH@GivesAny@@QEAAAEAHXZ@4HA"
}

$"??$?BH@GivesAny@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local i8 @"??BLetter@@QEAADXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 3, ptr @"?used@@3HA", align 4
  ret i8 97
}

$"??BLetter@@QEAADXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BTruthOrScoped@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 5, ptr @"?used@@3HA", align 4
  ret i1 true
}

$"??BTruthOrScoped@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??BChanged@@QEBAAEAIXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 9, ptr @"?used@@3HA", align 4
  ret ptr @"?held@?1???BChanged@@QEBAAEAIXZ@4IA"
}

$"??BChanged@@QEBAAEAIXZ" = comdat any

define linkonce_odr dso_local ptr @"??BAnyPointer@@QEGBAAEAPEAXXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?used@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?used@@3HA", align 4
  ret ptr @"?held@?1???BAnyPointer@@QEGBAAEAPEAXXZ@4PEAXEA"
}

$"??BAnyPointer@@QEGBAAEAPEAXXZ" = comdat any

define linkonce_odr dso_local ptr @"??BIntPointer@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?used@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 3
  store i32 %t2, ptr @"?used@@3HA", align 4
  ret ptr @"?number@@3HA"
}

$"??BIntPointer@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BTruth@@QEAA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 11, ptr @"?used@@3HA", align 4
  ret i1 true
}

$"??BTruth@@QEAA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??4Assigned@@QEBAHUPart@@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v68 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v68, align 4
  store i32 12, ptr @"?used@@3HA", align 4
  %t0 = load i32, ptr %v68, align 4
  ret i32 %t0
}

$"??4Assigned@@QEBAHUPart@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??4Rvalue@@QEHAAHU0@@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v73 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v73, align 4
  store i32 13, ptr @"?used@@3HA", align 4
  %t0 = load i32, ptr %v73, align 4
  ret i32 %t0
}

$"??4Rvalue@@QEHAAHU0@@Z" = comdat any

@.str.0 = private unnamed_addr constant [4 x i8] c"abc\00", align 1

$"?held@?1???$?BH@GivesAny@@QEAAAEAHXZ@4HA" = comdat any

@"?held@?1???$?BH@GivesAny@@QEAAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?held@?1???BChanged@@QEBAAEAIXZ@4IA" = comdat any

@"?held@?1???BChanged@@QEBAAEAIXZ@4IA" = linkonce_odr dso_local global i32 4, comdat, align 4

$"?held@?1???BAnyPointer@@QEGBAAEAPEAXXZ@4PEAXEA" = comdat any

@"?held@?1???BAnyPointer@@QEGBAAEAPEAXXZ@4PEAXEA" = linkonce_odr dso_local global ptr null, comdat, align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

