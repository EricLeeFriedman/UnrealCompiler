target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 1, align 4

@"?bs@B@@2HA" = dso_local global i32 2, align 4

@"?s@A@@2HA" = dso_local global i32 1, align 4

@"?arr@A@@2PAHA" = dso_local global [3 x i32] [i32 1, i32 2, i32 3], align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v81 = alloca [4 x i8], align 4
  %v82 = alloca [4 x i8], align 4
  %v83 = alloca ptr, align 8
  %v84 = alloca i32, align 4
  %v85 = alloca double, align 8
  %v87 = alloca ptr, align 8
  %v88 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v81, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v82, i8 0, i64 4, i1 false)
  store ptr %v81, ptr %v83, align 8
  store i32 0, ptr %v84, align 4
  %t0 = load i32, ptr %v84, align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %v84, align 4
  %t3 = load i32, ptr %v84, align 4
  %t4 = mul nsw i32 %t3, 7
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %v84, align 4
  %t6 = load i32, ptr %v84, align 4
  %t7 = mul nsw i32 %t6, 7
  %t8 = add nsw i32 %t7, 2
  store i32 %t8, ptr %v84, align 4
  %t9 = load i32, ptr %v84, align 4
  %t10 = mul nsw i32 %t9, 7
  %t11 = add nsw i32 %t10, 5
  store i32 %t11, ptr %v84, align 4
  %t12 = load i32, ptr %v84, align 4
  %t13 = mul nsw i32 %t12, 7
  %t14 = add nsw i32 %t13, 3
  store i32 %t14, ptr %v84, align 4
  %t15 = load i32, ptr %v84, align 4
  %t16 = mul nsw i32 %t15, 7
  %t17 = add nsw i32 %t16, 6
  store i32 %t17, ptr %v84, align 4
  %t18 = load i32, ptr %v84, align 4
  %t19 = mul nsw i32 %t18, 7
  %t20 = add nsw i32 %t19, 11
  store i32 %t20, ptr %v84, align 4
  %t21 = load i32, ptr %v84, align 4
  %t22 = mul nsw i32 %t21, 7
  %t23 = add nsw i32 %t22, 1
  store i32 %t23, ptr %v84, align 4
  %t24 = sitofp i32 7 to double
  store double %t24, ptr %v85, align 8
  store ptr @"?sf@A@@SAHH@Z", ptr %v87, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v88, i8 0, i64 4, i1 false)
  %t25 = load i32, ptr %v84, align 4
  %t26 = load double, ptr %v85, align 8
  %t27 = sitofp i32 2 to double
  %t28 = fdiv double %t26, %t27
  %t29 = sitofp i32 100 to double
  %t30 = fmul double %t28, %t29
  %t31 = fptosi double %t30 to i32
  %t32 = add nsw i32 %t25, %t31
  %t33 = load ptr, ptr %v87, align 8
  %t34 = call i32 %t33(i32 3)
  %t35 = add nsw i32 %t32, %t34
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v81, i64 4, i1 false)
  %t36 = load i32, ptr %m0, align 4
  %t37 = call i32 @"??$in@UA@@@@YAHUA@@@Z"(i32 %t36)
  %t38 = add nsw i32 %t35, %t37
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v88, i64 4, i1 false)
  %t39 = load i32, ptr %m1, align 4
  %t40 = call i32 @"??$in@U?$C@H@@@@YAHU?$C@H@@@Z"(i32 %t39)
  %t41 = add nsw i32 %t38, %t40
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v88, i64 4, i1 false)
  %t42 = load i32, ptr %m2, align 4
  %t43 = call i32 @"??$sp@U?$C@H@@@@YAHU?$C@H@@@Z"(i32 %t42)
  %t44 = add nsw i32 %t41, %t43
  ret i32 %t44
}

define linkonce_odr dso_local i32 @"?sf@A@@SAHH@Z"(i32 %a0) comdat {
L0:
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr %v47, align 4
  ret i32 %t0
}

$"?sf@A@@SAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$in@UA@@@@YAHUA@@@Z"(i32 %a0) comdat {
L0:
  %v71 = alloca [4 x i8], align 4
  %v74 = alloca i32, align 4
  %v75 = alloca ptr, align 8
  store i32 %a0, ptr %v71, align 4
  store i32 5, ptr %v74, align 4
  store ptr %v74, ptr %v75, align 8
  %t0 = load ptr, ptr %v75, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??$in@UA@@@@YAHUA@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$in@U?$C@H@@@@YAHU?$C@H@@@Z"(i32 %a0) comdat {
L0:
  %v71 = alloca [4 x i8], align 4
  %v74 = alloca i32, align 4
  %v75 = alloca ptr, align 8
  store i32 %a0, ptr %v71, align 4
  store i32 5, ptr %v74, align 4
  store ptr %v74, ptr %v75, align 8
  %t0 = load ptr, ptr %v75, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

$"??$in@U?$C@H@@@@YAHU?$C@H@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$sp@U?$C@H@@@@YAHU?$C@H@@@Z"(i32 %a0) comdat {
L0:
  %v77 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v77, align 4
  %t0 = mul nsw i32 1, 10
  %t1 = add nsw i32 11, %t0
  ret i32 %t1
}

$"??$sp@U?$C@H@@@@YAHU?$C@H@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

