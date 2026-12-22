target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i8 @"?get@@YA?AUV@@XZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define dso_local i8 @"?get_explicit@@YA?AUExplicit@@XZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  ret i8 %t0
}

define dso_local zeroext i1 @"?cast@@YA_NXZ"() {
L0:
  %v24 = alloca [1 x i8], align 1
  %t0 = call zeroext i1 @"??$?B_N@V@@QEBA_NXZ"(ptr %v24)
  ret i1 %t0
}

define dso_local zeroext i1 @"?negated@@YA_NXZ"() {
L0:
  %v26 = alloca [1 x i8], align 1
  %t0 = call zeroext i1 @"??$?B_N@V@@QEBA_NXZ"(ptr %v26)
  %t1 = xor i1 %t0, true
  ret i1 %t1
}

define dso_local zeroext i1 @"?either@@YA_NXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i8 @"?get@@YA?AUV@@XZ"()
  store i8 %t0, ptr %m0, align 1
  %t1 = call zeroext i1 @"??$?B_N@V@@QEBA_NXZ"(ptr %m0)
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = call i8 @"?get@@YA?AUV@@XZ"()
  store i8 %t2, ptr %m1, align 1
  %t3 = call zeroext i1 @"??$?B_N@V@@QEBA_NXZ"(ptr %m1)
  br label %L2
L2:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L1 ]
  ret i1 %t4
}

define dso_local zeroext i1 @"?both@@YA_NXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i8 @"?get@@YA?AUV@@XZ"()
  store i8 %t0, ptr %m0, align 1
  %t1 = call zeroext i1 @"??$?B_N@V@@QEBA_NXZ"(ptr %m0)
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = call i8 @"?get@@YA?AUV@@XZ"()
  store i8 %t2, ptr %m1, align 1
  %t3 = call zeroext i1 @"??$?B_N@V@@QEBA_NXZ"(ptr %m1)
  br label %L2
L2:
  %t4 = phi i1 [ false, %L0 ], [ %t3, %L1 ]
  ret i1 %t4
}

define dso_local zeroext i1 @"?branch@@YA_NXZ"() {
L0:
  %v30 = alloca [1 x i8], align 1
  %t0 = call zeroext i1 @"??$?B_N@V@@QEBA_NXZ"(ptr %v30)
  br i1 %t0, label %L1, label %L2
L1:
  ret i1 true
L2:
  ret i1 false
}

define dso_local zeroext i1 @"?explicit_cast@@YA_NXZ"() {
L0:
  %v32 = alloca [1 x i8], align 1
  %t0 = call zeroext i1 @"??$?B_N@Explicit@@QEBA_NXZ"(ptr %v32)
  ret i1 %t0
}

define dso_local zeroext i1 @"?explicit_negated@@YA_NXZ"() {
L0:
  %v34 = alloca [1 x i8], align 1
  %t0 = call zeroext i1 @"??$?B_N@Explicit@@QEBA_NXZ"(ptr %v34)
  %t1 = xor i1 %t0, true
  ret i1 %t1
}

define dso_local zeroext i1 @"?explicit_either@@YA_NXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %t0 = call i8 @"?get_explicit@@YA?AUExplicit@@XZ"()
  store i8 %t0, ptr %m0, align 1
  %t1 = call zeroext i1 @"??$?B_N@Explicit@@QEBA_NXZ"(ptr %m0)
  br i1 %t1, label %L2, label %L1
L1:
  %t2 = call i8 @"?get_explicit@@YA?AUExplicit@@XZ"()
  store i8 %t2, ptr %m1, align 1
  %t3 = call zeroext i1 @"??$?B_N@Explicit@@QEBA_NXZ"(ptr %m1)
  br label %L2
L2:
  %t4 = phi i1 [ true, %L0 ], [ %t3, %L1 ]
  ret i1 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call zeroext i1 @"?cast@@YA_NXZ"()
  %t1 = call zeroext i1 @"?negated@@YA_NXZ"()
  %t2 = zext i1 %t0 to i32
  %t3 = zext i1 %t1 to i32
  %t4 = add nsw i32 %t2, %t3
  %t5 = call zeroext i1 @"?branch@@YA_NXZ"()
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  %t8 = call zeroext i1 @"?explicit_cast@@YA_NXZ"()
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t7, %t9
  %t11 = call zeroext i1 @"?explicit_negated@@YA_NXZ"()
  %t12 = zext i1 %t11 to i32
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define linkonce_odr dso_local zeroext i1 @"??$?B_N@V@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"??$?B_N@V@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??$?B_N@Explicit@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = icmp ne i32 1, 0
  ret i1 %t0
}

$"??$?B_N@Explicit@@QEBA_NXZ" = comdat any

