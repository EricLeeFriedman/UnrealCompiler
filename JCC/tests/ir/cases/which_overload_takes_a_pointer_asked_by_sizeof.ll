target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?k0@@YAHXZ"() {
L0:
  %t0 = call i32 @"?v@?$K@$0A@@@SAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?k1@@YAHXZ"() {
L0:
  %t0 = call i32 @"?v@?$K@$00@@SAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?k2@@YAHXZ"() {
L0:
  %t0 = call i32 @"?v@?$K@$00@@SAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?k3@@YAHXZ"() {
L0:
  %t0 = call i32 @"?v@?$K@$0A@@@SAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?k4@@YAHXZ"() {
L0:
  %t0 = call i32 @"?v@?$K@$00@@SAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?k5@@YAHXZ"() {
L0:
  %t0 = call i32 @"?v@?$K@$0A@@@SAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?k6@@YAHXZ"() {
L0:
  %t0 = call i32 @"?v@?$K@$00@@SAHXZ"()
  ret i32 %t0
}

define dso_local i32 @"?k7@@YAHXZ"() {
L0:
  %t0 = trunc i64 2 to i32
  ret i32 %t0
}

define dso_local i32 @"?k8@@YAHXZ"() {
L0:
  %t0 = trunc i64 1 to i32
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?k0@@YAHXZ"()
  %t1 = call i32 @"?k1@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?k2@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 9
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?k3@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 27
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?k4@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 81
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?k5@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 243
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"?k6@@YAHXZ"()
  %t17 = mul nsw i32 %t16, 729
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"?k7@@YAHXZ"()
  %t20 = mul nsw i32 %t19, 2187
  %t21 = add nsw i32 %t18, %t20
  %t22 = call i32 @"?k8@@YAHXZ"()
  %t23 = mul nsw i32 %t22, 6561
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

define linkonce_odr dso_local i32 @"?v@?$K@$0A@@@SAHXZ"() comdat {
L0:
  br i1 false, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"?v@?$K@$0A@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?v@?$K@$00@@SAHXZ"() comdat {
L0:
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  ret i32 %t0
}

$"?v@?$K@$00@@SAHXZ" = comdat any

