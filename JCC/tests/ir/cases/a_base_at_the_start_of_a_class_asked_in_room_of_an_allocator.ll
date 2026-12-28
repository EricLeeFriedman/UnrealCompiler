target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v97 = alloca [8 x i8], align 4
  %v98 = alloca [20 x i8], align 4
  %v99 = alloca ptr, align 8
  %t0 = getelementptr inbounds i8, ptr %v98, i64 12
  store ptr %v97, ptr %v99, align 8
  %t1 = zext i1 true to i32
  %t2 = mul nsw i32 2, %t1
  %t3 = zext i1 true to i32
  %t4 = add nsw i32 %t3, %t2
  %t5 = zext i1 false to i32
  %t6 = mul nsw i32 4, %t5
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = mul nsw i32 8, %t8
  %t10 = add nsw i32 %t7, %t9
  %t11 = zext i1 false to i32
  %t12 = mul nsw i32 16, %t11
  %t13 = add nsw i32 %t10, %t12
  %t14 = zext i1 true to i32
  %t15 = mul nsw i32 32, %t14
  %t16 = add nsw i32 %t13, %t15
  %t17 = zext i1 false to i32
  %t18 = mul nsw i32 1024, %t17
  %t19 = add nsw i32 %t16, %t18
  %t20 = zext i1 true to i32
  %t21 = mul nsw i32 2048, %t20
  %t22 = add nsw i32 %t19, %t21
  %t23 = zext i1 false to i32
  %t24 = mul nsw i32 4096, %t23
  %t25 = add nsw i32 %t22, %t24
  %t26 = zext i1 true to i32
  %t27 = mul nsw i32 8192, %t26
  %t28 = add nsw i32 %t25, %t27
  %t29 = load ptr, ptr %v99, align 8
  %t30 = call i32 @"??$pick@UBase@@UOne@@@@YAHPEAUBase@@PEAUOne@@@Z"(ptr %t29, ptr %v97)
  %t31 = mul nsw i32 64, %t30
  %t32 = add nsw i32 %t28, %t31
  %t33 = load ptr, ptr %v99, align 8
  %t34 = call i32 @"??$pick@UBase@@UTwo@@@@YAHPEAUBase@@PEAUTwo@@@Z"(ptr %t33, ptr %v98)
  %t35 = mul nsw i32 256, %t34
  %t36 = add nsw i32 %t32, %t35
  ret i32 %t36
}

define linkonce_odr dso_local i32 @"??$pick@UBase@@UOne@@@@YAHPEAUBase@@PEAUOne@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v81 = alloca ptr, align 8
  %v82 = alloca ptr, align 8
  store ptr %a0, ptr %v81, align 8
  store ptr %a1, ptr %v82, align 8
  ret i32 1
}

$"??$pick@UBase@@UOne@@@@YAHPEAUBase@@PEAUOne@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$pick@UBase@@UTwo@@@@YAHPEAUBase@@PEAUTwo@@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v87 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  store ptr %a0, ptr %v87, align 8
  store ptr %a1, ptr %v88, align 8
  ret i32 2
}

$"??$pick@UBase@@UTwo@@@@YAHPEAUBase@@PEAUTwo@@@Z" = comdat any

