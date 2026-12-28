target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"??__K_n@@YAHD@Z"(i8 99)
  %t1 = call i32 @"??__K_n@@YAHD@Z"(i8 10)
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr @"?first@@3HA", align 4
  ret void
}

@"?first@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"??__K_n@@YAH_K@Z"(i64 %a0) {
L0:
  %v12 = alloca i64, align 8
  store i64 %a0, ptr %v12, align 8
  %t0 = load i64, ptr %v12, align 8
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"??__K_n@@YAHO@Z"(double %a0) {
L0:
  %v14 = alloca double, align 8
  store double %a0, ptr %v14, align 8
  %t0 = load double, ptr %v14, align 8
  %t1 = sitofp i32 4 to double
  %t2 = fmul double %t0, %t1
  %t3 = fptosi double %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"??__K_n@@YAHD@Z"(i8 %a0) {
L0:
  %v16 = alloca i8, align 1
  store i8 %a0, ptr %v16, align 1
  %t0 = load i8, ptr %v16, align 1
  %t1 = sext i8 %t0 to i32
  %t2 = add nsw i32 %t1, 1
  ret i32 %t2
}

define dso_local i32 @"??__K_n@@YAH_W@Z"(i16 %a0) {
L0:
  %v18 = alloca i16, align 2
  store i16 %a0, ptr %v18, align 2
  %t0 = load i16, ptr %v18, align 2
  %t1 = zext i16 %t0 to i32
  %t2 = add nsw i32 %t1, 2
  ret i32 %t2
}

define dso_local i32 @"??__K_n@@YAH_S@Z"(i16 %a0) {
L0:
  %v20 = alloca i16, align 2
  store i16 %a0, ptr %v20, align 2
  %t0 = load i16, ptr %v20, align 2
  %t1 = zext i16 %t0 to i32
  %t2 = add nsw i32 %t1, 3
  ret i32 %t2
}

define dso_local i32 @"??__K_n@@YAHPEBD_K@Z"(ptr %a0, i64 %a1) {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca i64, align 8
  store ptr %a0, ptr %v22, align 8
  store i64 %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = load i64, ptr %v23, align 8
  %t5 = trunc i64 %t4 to i32
  %t6 = sext i8 %t3 to i32
  %t7 = add nsw i32 %t6, %t5
  ret i32 %t7
}

define dso_local i32 @"??__K_n@@YAHPEB_W_K@Z"(ptr %a0, i64 %a1) {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca i64, align 8
  store ptr %a0, ptr %v25, align 8
  store i64 %a1, ptr %v26, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 2
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i16, ptr %t3, align 2
  %t5 = load i64, ptr %v26, align 8
  %t6 = trunc i64 %t5 to i32
  %t7 = mul nsw i32 %t6, 2
  %t8 = zext i16 %t4 to i32
  %t9 = add nsw i32 %t8, %t7
  ret i32 %t9
}

define dso_local i32 @"??__K_in@a@@YAH_K@Z"(i64 %a0) {
L0:
  %v71 = alloca i64, align 8
  store i64 %a0, ptr %v71, align 8
  %t0 = load i64, ptr %v71, align 8
  %t1 = trunc i64 %t0 to i32
  %t2 = mul nsw i32 %t1, 7
  ret i32 %t2
}

define dso_local i32 @"??__K_out@a@@YAH_K@Z"(i64 %a0) {
L0:
  %v73 = alloca i64, align 8
  store i64 %a0, ptr %v73, align 8
  %t0 = load i64, ptr %v73, align 8
  %t1 = trunc i64 %t0 to i32
  ret i32 %t1
}

define dso_local i32 @"??__K_out@@YAHPEBD@Z"(ptr %a0) {
L0:
  %v76 = alloca ptr, align 8
  store ptr %a0, ptr %v76, align 8
  %t0 = load ptr, ptr %v76, align 8
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v87 = alloca i32, align 4
  %t0 = call i32 @"??__K_n@@YAH_K@Z"(i64 5)
  %t1 = call i32 @"??__K_n@@YAHO@Z"(double 0x3FF8000000000000)
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"??__K_n@@YAHD@Z"(i8 99)
  %t5 = mul nsw i32 %t4, 5
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"??__K_n@@YAH_W@Z"(i16 100)
  %t8 = mul nsw i32 %t7, 7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"??__K_n@@YAH_S@Z"(i16 101)
  %t11 = mul nsw i32 %t10, 11
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"??__K_n@@YAHPEBD_K@Z"(ptr @.str.0, i64 2)
  %t14 = mul nsw i32 %t13, 13
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"??__K_n@@YAHPEB_W_K@Z"(ptr @.str.1, i64 2)
  %t17 = mul nsw i32 %t16, 17
  %t18 = add nsw i32 %t15, %t17
  store i32 %t18, ptr %v87, align 4
  %t19 = call i32 @"??__K_text@@YAHPEBD@Z"(ptr @.str.2)
  %t20 = call i32 @"??__K_text@@YAHPEBD@Z"(ptr @.str.3)
  %t21 = mul nsw i32 %t20, 3
  %t22 = add nsw i32 %t19, %t21
  %t23 = call i32 @"??__K_both@@YAHPEBD@Z"(ptr @.str.4)
  %t24 = mul nsw i32 %t23, 100
  %t25 = add nsw i32 %t22, %t24
  %t26 = call i32 @"??__K_both@@YAHO@Z"(double 0x3FF0000000000000)
  %t27 = mul nsw i32 %t26, 1000
  %t28 = add nsw i32 %t25, %t27
  %t29 = load i32, ptr %v87, align 4
  %t30 = add nsw i32 %t29, %t28
  store i32 %t30, ptr %v87, align 4
  %t31 = call i32 @"??$?__K_fixed@$2U?$Fixed@$03@@3D0GB@@0GC@@0GD@@0A@@@@@@YAHXZ"()
  %t32 = call i32 @"??$?__K_pack@D$0GB@$0GC@$0GD@$0GE@@@YAHXZ"()
  %t33 = add nsw i32 %t31, %t32
  %t34 = call i32 @"??$?__K_pack@_W$0GB@$0GC@@@YAHXZ"()
  %t35 = add nsw i32 %t33, %t34
  %t36 = call i32 @"??__K_in@a@@YAH_K@Z"(i64 3)
  %t37 = mul nsw i32 %t36, 19
  %t38 = add nsw i32 %t35, %t37
  %t39 = call i32 @"??__K_out@@YAHPEBD@Z"(ptr @.str.5)
  %t40 = add nsw i32 %t38, %t39
  %t41 = load i32, ptr %v87, align 4
  %t42 = add nsw i32 %t41, %t40
  store i32 %t42, ptr %v87, align 4
  %t43 = call i32 @"??__K_four@@YAHPEBD_K@Z"(ptr @.str.6, i64 2)
  %t44 = mul nsw i32 %t43, 1000
  %t45 = call i32 @"??$?__K_four@$2U?$Fixed@$03@@3D0GB@@0GC@@0GD@@0A@@@@@@YAHXZ"()
  %t46 = mul nsw i32 %t45, 3000
  %t47 = add nsw i32 %t44, %t46
  %t48 = call ptr @"??$?__K_copied@$2U?$Copied@$05@@3D0GI@@0GF@@0GM@@0GM@@0GP@@0A@@@@@@YAAEBU?$Copied@$05@@XZ"()
  %t49 = sext i32 1 to i64
  %t50 = getelementptr inbounds i8, ptr %t48, i64 %t49
  %t51 = load i8, ptr %t50, align 1
  %t52 = sext i8 %t51 to i32
  %t53 = add nsw i32 %t47, %t52
  %t54 = sext i32 %t53 to i64
  %t55 = add i64 %t54, 6
  %t56 = load i32, ptr %v87, align 4
  %t57 = sext i32 %t56 to i64
  %t58 = add i64 %t57, %t55
  %t59 = trunc i64 %t58 to i32
  store i32 %t59, ptr %v87, align 4
  %t60 = load i32, ptr @"?first@@3HA", align 4
  %t61 = add nsw i32 %t60, 735
  %t62 = call double @"??__K_half@@YANO@Z"(double 0x4014000000000000)
  %t63 = sitofp i32 4 to double
  %t64 = fmul double %t62, %t63
  %t65 = fptosi double %t64 to i32
  %t66 = add nsw i32 %t61, %t65
  %t67 = call i32 @"??$in_template@H@@YAHH@Z"(i32 3)
  %t68 = add nsw i32 %t66, %t67
  %t69 = load i32, ptr %v87, align 4
  %t70 = add nsw i32 %t69, %t68
  store i32 %t70, ptr %v87, align 4
  %t71 = load i32, ptr %v87, align 4
  %t72 = srem i32 %t71, 100003
  ret i32 %t72
}

define linkonce_odr dso_local i32 @"??__K_text@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v28 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %a0, ptr %v28, align 8
  store i32 0, ptr %v30, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v28, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v30, align 4
  %t4 = mul nsw i32 %t3, 3
  %t5 = load ptr, ptr %v28, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v28, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  store i32 %t9, ptr %v30, align 4
  br label %L1
L3:
  %t10 = load i32, ptr %v30, align 4
  ret i32 %t10
}

$"??__K_text@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??__K_both@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v33 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  ret i32 2
}

$"??__K_both@@YAHPEBD@Z" = comdat any

define linkonce_odr dso_local i32 @"??__K_both@@YAHO@Z"(double %a0) comdat {
L0:
  %v31 = alloca double, align 8
  store double %a0, ptr %v31, align 8
  ret i32 1
}

$"??__K_both@@YAHO@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?__K_fixed@$2U?$Fixed@$03@@3D0GB@@0GC@@0GD@@0A@@@@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 100 to i64
  %t1 = mul i64 4, %t0
  %t2 = sext i32 1 to i64
  %t3 = getelementptr inbounds i8, ptr @"??__N2U?$Fixed@$03@@3D0GB@@0GC@@0GD@@0A@@@@@", i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i64
  %t6 = add i64 %t1, %t5
  %t7 = trunc i64 %t6 to i32
  ret i32 %t7
}

$"??$?__K_fixed@$2U?$Fixed@$03@@3D0GB@@0GC@@0GD@@0A@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?__K_pack@D$0GB@$0GC@$0GD@$0GE@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1000 to i64
  %t1 = mul i64 4, %t0
  %t2 = sext i32 100 to i64
  %t3 = mul i64 1, %t2
  %t4 = add i64 %t1, %t3
  %t5 = trunc i64 %t4 to i32
  %t6 = sext i8 97 to i32
  %t7 = add nsw i32 0, %t6
  %t8 = sext i8 98 to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = sext i8 99 to i32
  %t11 = add nsw i32 %t9, %t10
  %t12 = sext i8 100 to i32
  %t13 = add nsw i32 %t11, %t12
  %t14 = add nsw i32 %t5, %t13
  ret i32 %t14
}

$"??$?__K_pack@D$0GB@$0GC@$0GD@$0GE@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?__K_pack@_W$0GB@$0GC@@@YAHXZ"() comdat {
L0:
  %t0 = sext i32 1000 to i64
  %t1 = mul i64 2, %t0
  %t2 = sext i32 100 to i64
  %t3 = mul i64 2, %t2
  %t4 = add i64 %t1, %t3
  %t5 = trunc i64 %t4 to i32
  %t6 = zext i16 97 to i32
  %t7 = add nsw i32 0, %t6
  %t8 = zext i16 98 to i32
  %t9 = add nsw i32 %t7, %t8
  %t10 = add nsw i32 %t5, %t9
  ret i32 %t10
}

$"??$?__K_pack@_W$0GB@$0GC@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??__K_four@@YAHPEBD_K@Z"(ptr %a0, i64 %a1) comdat {
L0:
  %v53 = alloca ptr, align 8
  %v54 = alloca i64, align 8
  store ptr %a0, ptr %v53, align 8
  store i64 %a1, ptr %v54, align 8
  ret i32 2
}

$"??__K_four@@YAHPEBD_K@Z" = comdat any

define linkonce_odr dso_local i32 @"??$?__K_four@$2U?$Fixed@$03@@3D0GB@@0GC@@0GD@@0A@@@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$?__K_four@$2U?$Fixed@$03@@3D0GB@@0GC@@0GD@@0A@@@@@@YAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?__K_copied@$2U?$Copied@$05@@3D0GI@@0GF@@0GM@@0GM@@0GP@@0A@@@@@@YAAEBU?$Copied@$05@@XZ"() comdat {
L0:
  ret ptr @"??__N2U?$Copied@$05@@3D0GI@@0GF@@0GM@@0GM@@0GP@@0A@@@@@"
}

$"??$?__K_copied@$2U?$Copied@$05@@3D0GI@@0GF@@0GM@@0GM@@0GP@@0A@@@@@@YAAEBU?$Copied@$05@@XZ" = comdat any

define linkonce_odr dso_local double @"??__K_half@@YANO@Z"(double %a0) comdat {
L0:
  %v37 = alloca double, align 8
  store double %a0, ptr %v37, align 8
  %t0 = load double, ptr %v37, align 8
  %t1 = sitofp i32 2 to double
  %t2 = fdiv double %t0, %t1
  ret double %t2
}

$"??__K_half@@YANO@Z" = comdat any

define linkonce_odr dso_local i32 @"??$in_template@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v82 = alloca i32, align 4
  store i32 %a0, ptr %v82, align 4
  %t0 = call i32 @"??__K_n@@YAHD@Z"(i8 113)
  %t1 = load i32, ptr %v82, align 4
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??__K_n@@YAH_K@Z"(i64 5)
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"??$in_template@H@@YAHH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [3 x i8] c"xy\00", align 1

@.str.1 = private unnamed_addr constant [3 x i16] [i16 122, i16 119, i16 0], align 2

@.str.2 = private unnamed_addr constant [6 x i8] c"0x1'F\00", align 1

@.str.3 = private unnamed_addr constant [5 x i8] c"1.25\00", align 1

@.str.4 = private unnamed_addr constant [3 x i8] c"12\00", align 1

@.str.5 = private unnamed_addr constant [3 x i8] c"45\00", align 1

@.str.6 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

$"??__N2U?$Fixed@$03@@3D0GB@@0GC@@0GD@@0A@@@@@" = comdat any

@"??__N2U?$Fixed@$03@@3D0GB@@0GC@@0GD@@0A@@@@@" = linkonce_odr dso_local constant [4 x i8] c"abc\00", comdat, align 1

$"??__N2U?$Copied@$05@@3D0GI@@0GF@@0GM@@0GM@@0GP@@0A@@@@@" = comdat any

@"??__N2U?$Copied@$05@@3D0GI@@0GF@@0GM@@0GM@@0GP@@0A@@@@@" = linkonce_odr dso_local constant [6 x i8] c"hello\00", comdat, align 1

