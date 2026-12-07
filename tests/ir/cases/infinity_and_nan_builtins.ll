target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v16 = alloca double, align 8
  %v17 = alloca float, align 4
  %t0 = call double @"?qnan@@YANXZ"()
  store double %t0, ptr %v16, align 8
  %t1 = call float @"?qnanf@@YAMXZ"()
  store float %t1, ptr %v17, align 4
  %t2 = call double @"?big@@YANXZ"()
  %t3 = fcmp ogt double %t2, 0x7E37E43C8800759C
  %t4 = call float @"?bigf@@YAMXZ"()
  %t5 = fcmp ogt float %t4, 0x46293E5940000000
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 %t6, 10
  %t8 = zext i1 %t3 to i32
  %t9 = add nsw i32 %t8, %t7
  %t10 = load double, ptr %v16, align 8
  %t11 = load double, ptr %v16, align 8
  %t12 = fcmp une double %t10, %t11
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t9, %t14
  %t16 = load float, ptr %v17, align 4
  %t17 = load float, ptr %v17, align 4
  %t18 = fcmp une float %t16, %t17
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t15, %t20
  ret i32 %t21
}

define linkonce_odr dso_local double @"?qnan@@YANXZ"() comdat {
L0:
  ret double 0x7FF8000000000000
}

$"?qnan@@YANXZ" = comdat any

define linkonce_odr dso_local float @"?qnanf@@YAMXZ"() comdat {
L0:
  ret float 0x7FF8000000000000
}

$"?qnanf@@YAMXZ" = comdat any

define linkonce_odr dso_local double @"?big@@YANXZ"() comdat {
L0:
  ret double 0x7FF0000000000000
}

$"?big@@YANXZ" = comdat any

define linkonce_odr dso_local float @"?bigf@@YAMXZ"() comdat {
L0:
  ret float 0x7FF0000000000000
}

$"?bigf@@YAMXZ" = comdat any

