target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v69 = alloca i32, align 4
  %v70 = alloca [1 x i8], align 1
  %v71 = alloca ptr, align 8
  %v72 = alloca [1 x i8], align 1
  %v73 = alloca ptr, align 8
  %v74 = alloca [1 x i8], align 1
  %v75 = alloca i32, align 4
  %v76 = alloca [1 x i8], align 1
  %v77 = alloca ptr, align 8
  %v78 = alloca [1 x i8], align 1
  %v79 = alloca i32, align 4
  %v80 = alloca [1 x i8], align 1
  %v81 = alloca ptr, align 8
  %v82 = alloca [1 x i8], align 1
  %v83 = alloca i32, align 4
  %v84 = alloca [1 x i8], align 1
  %v85 = alloca ptr, align 8
  %v86 = alloca [1 x i8], align 1
  %v87 = alloca i32, align 4
  %v88 = alloca [1 x i8], align 1
  %v89 = alloca ptr, align 8
  %v90 = alloca [1 x i8], align 1
  %v91 = alloca ptr, align 8
  store i32 0, ptr %v69, align 4
  %t0 = call ptr @"??$?BH@A1@@QEBAAEBHXZ"(ptr %v70)
  store ptr %t0, ptr %v71, align 8
  %t1 = load i32, ptr %v69, align 4
  %t2 = mul nsw i32 %t1, 7
  %t3 = load ptr, ptr %v71, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  store i32 %t5, ptr %v69, align 4
  %t6 = call ptr @"??$?BH@A2@@QEBAAEBHXZ"(ptr %v72)
  store ptr %t6, ptr %v73, align 8
  %t7 = load i32, ptr %v69, align 4
  %t8 = mul nsw i32 %t7, 7
  %t9 = load ptr, ptr %v73, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t8, %t10
  store i32 %t11, ptr %v69, align 4
  %t12 = call ptr @"??$?BH@A2@@QEBAAEBHXZ"(ptr %v74)
  %t13 = load i32, ptr %t12, align 4
  store i32 %t13, ptr %v75, align 4
  %t14 = load i32, ptr %v69, align 4
  %t15 = mul nsw i32 %t14, 7
  %t16 = load i32, ptr %v75, align 4
  %t17 = add nsw i32 %t15, %t16
  store i32 %t17, ptr %v69, align 4
  %t18 = call ptr @"??$?BH@A4@@QEAA$$QEAHXZ"(ptr %v76)
  store ptr %t18, ptr %v77, align 8
  %t19 = load i32, ptr %v69, align 4
  %t20 = mul nsw i32 %t19, 7
  %t21 = load ptr, ptr %v77, align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t20, %t22
  store i32 %t23, ptr %v69, align 4
  %t24 = call ptr @"??$?BH@A4@@QEAAAEAHXZ"(ptr %v78)
  %t25 = load i32, ptr %t24, align 4
  store i32 %t25, ptr %v79, align 4
  %t26 = load i32, ptr %v69, align 4
  %t27 = mul nsw i32 %t26, 7
  %t28 = load i32, ptr %v79, align 4
  %t29 = add nsw i32 %t27, %t28
  store i32 %t29, ptr %v69, align 4
  %t30 = call ptr @"??$?BH@A5@@QEAAAEBHXZ"(ptr %v80)
  store ptr %t30, ptr %v81, align 8
  %t31 = load i32, ptr %v69, align 4
  %t32 = mul nsw i32 %t31, 7
  %t33 = load ptr, ptr %v81, align 8
  %t34 = load i32, ptr %t33, align 4
  %t35 = add nsw i32 %t32, %t34
  store i32 %t35, ptr %v69, align 4
  %t36 = call ptr @"??$?BH@A5@@QEAAAEBHXZ"(ptr %v82)
  %t37 = load i32, ptr %t36, align 4
  store i32 %t37, ptr %v83, align 4
  %t38 = load i32, ptr %v69, align 4
  %t39 = mul nsw i32 %t38, 7
  %t40 = load i32, ptr %v83, align 4
  %t41 = add nsw i32 %t39, %t40
  store i32 %t41, ptr %v69, align 4
  %t42 = call ptr @"??$?B$$CBH@A7@@QEAAAEBHXZ"(ptr %v84)
  store ptr %t42, ptr %v85, align 8
  %t43 = load i32, ptr %v69, align 4
  %t44 = mul nsw i32 %t43, 7
  %t45 = load ptr, ptr %v85, align 8
  %t46 = load i32, ptr %t45, align 4
  %t47 = add nsw i32 %t44, %t46
  store i32 %t47, ptr %v69, align 4
  %t48 = call ptr @"??$?BH@A1@@QEBAAEBHXZ"(ptr %v86)
  %t49 = load i32, ptr %t48, align 4
  store i32 %t49, ptr %v87, align 4
  %t50 = load i32, ptr %v69, align 4
  %t51 = mul nsw i32 %t50, 7
  %t52 = load i32, ptr %v87, align 4
  %t53 = add nsw i32 %t51, %t52
  store i32 %t53, ptr %v69, align 4
  %t54 = call ptr @"??$?B$$CBH@A4@@QEAAAEBHXZ"(ptr %v88)
  store ptr %t54, ptr %v89, align 8
  %t55 = load i32, ptr %v69, align 4
  %t56 = mul nsw i32 %t55, 7
  %t57 = load ptr, ptr %v89, align 8
  %t58 = load i32, ptr %t57, align 4
  %t59 = add nsw i32 %t56, %t58
  store i32 %t59, ptr %v69, align 4
  %t60 = call ptr @"??BA8@@QEBAAEAHXZ"(ptr %v90)
  store ptr %t60, ptr %v91, align 8
  %t61 = load i32, ptr %v69, align 4
  %t62 = mul nsw i32 %t61, 7
  %t63 = load ptr, ptr %v91, align 8
  %t64 = load i32, ptr %t63, align 4
  %t65 = add nsw i32 %t62, %t64
  store i32 %t65, ptr %v69, align 4
  %t66 = load i32, ptr %v69, align 4
  ret i32 %t66
}

define linkonce_odr dso_local ptr @"??$?BH@A1@@QEBAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?t@?1???$?BH@A1@@QEBAAEBHXZ@4HA"
}

$"??$?BH@A1@@QEBAAEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@A2@@QEBAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?t@?1???$?BH@A2@@QEBAAEBHXZ@4HA"
}

$"??$?BH@A2@@QEBAAEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@A4@@QEAA$$QEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?t@?1???$?BH@A4@@QEAA$$QEAHXZ@4HA"
}

$"??$?BH@A4@@QEAA$$QEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@A4@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?t@?1???$?BH@A4@@QEAAAEAHXZ@4HA"
}

$"??$?BH@A4@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@A5@@QEAAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?t@?1???$?BH@A5@@QEAAAEBHXZ@4HA"
}

$"??$?BH@A5@@QEAAAEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?B$$CBH@A7@@QEAAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?t@?1???$?B$$CBH@A7@@QEAAAEBHXZ@4HB"
}

$"??$?B$$CBH@A7@@QEAAAEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?B$$CBH@A4@@QEAAAEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?t@?1???$?B$$CBH@A4@@QEAAAEBHXZ@4HB"
}

$"??$?B$$CBH@A4@@QEAAAEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??BA8@@QEBAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?v@?1???BA8@@QEBAAEAHXZ@4HA"
}

$"??BA8@@QEBAAEAHXZ" = comdat any

$"?t@?1???$?BH@A1@@QEBAAEBHXZ@4HA" = comdat any

@"?t@?1???$?BH@A1@@QEBAAEBHXZ@4HA" = linkonce_odr dso_local global i32 41, comdat, align 4

$"?t@?1???$?BH@A2@@QEBAAEBHXZ@4HA" = comdat any

@"?t@?1???$?BH@A2@@QEBAAEBHXZ@4HA" = linkonce_odr dso_local global i32 41, comdat, align 4

$"?t@?1???$?BH@A4@@QEAA$$QEAHXZ@4HA" = comdat any

@"?t@?1???$?BH@A4@@QEAA$$QEAHXZ@4HA" = linkonce_odr dso_local global i32 45, comdat, align 4

$"?t@?1???$?BH@A4@@QEAAAEAHXZ@4HA" = comdat any

@"?t@?1???$?BH@A4@@QEAAAEAHXZ@4HA" = linkonce_odr dso_local global i32 44, comdat, align 4

$"?t@?1???$?BH@A5@@QEAAAEBHXZ@4HA" = comdat any

@"?t@?1???$?BH@A5@@QEAAAEBHXZ@4HA" = linkonce_odr dso_local global i32 46, comdat, align 4

$"?t@?1???$?B$$CBH@A7@@QEAAAEBHXZ@4HB" = comdat any

@"?t@?1???$?B$$CBH@A7@@QEAAAEBHXZ@4HB" = linkonce_odr dso_local constant i32 50, comdat, align 4

$"?t@?1???$?B$$CBH@A4@@QEAAAEBHXZ@4HB" = comdat any

@"?t@?1???$?B$$CBH@A4@@QEAAAEBHXZ@4HB" = linkonce_odr dso_local constant i32 44, comdat, align 4

$"?v@?1???BA8@@QEBAAEAHXZ@4HA" = comdat any

@"?v@?1???BA8@@QEBAAEAHXZ@4HA" = linkonce_odr dso_local global i32 51, comdat, align 4

