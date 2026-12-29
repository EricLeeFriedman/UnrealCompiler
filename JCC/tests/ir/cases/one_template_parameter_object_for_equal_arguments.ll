target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?three@@3PAHA" = dso_local global [3 x i32] [i32 1, i32 2, i32 3], align 4

@"?names@@3PAPEBDA" = dso_local global <{ ptr, ptr }> <{ ptr @.str.0, ptr @.str.1 }>, align 16

define dso_local i32 @"?fn@@YAHH@Z"(i32 %a0) {
L0:
  %v13 = alloca i32, align 4
  store i32 %a0, ptr %v13, align 4
  %t0 = load i32, ptr %v13, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v51 = alloca i32, align 4
  %t0 = call ptr @"??$b@$2UT4@@H00F01@@@YAPEBUT4@@XZ"()
  %t1 = call ptr @"??$c@$2UT4@@H00F01@@@YAPEBUT4@@XZ"()
  %t2 = icmp eq ptr %t0, %t1
  %t3 = call ptr @"??$b@$2UT4@@H00F01@@@YAPEBUT4@@XZ"()
  %t4 = call ptr @"??$f@$2UT4@@H00F01@@@YAPEBUT4@@XZ"()
  %t5 = icmp eq ptr %t3, %t4
  %t6 = zext i1 %t5 to i32
  %t7 = mul nsw i32 2, %t6
  %t8 = zext i1 %t2 to i32
  %t9 = add nsw i32 %t8, %t7
  %t10 = call ptr @"??$g@$2UT4@@H00F01@@@YAPEB_PXZ"()
  %t11 = call ptr @"??$f@$2UT4@@H00F01@@@YAPEBUT4@@XZ"()
  %t12 = icmp eq ptr %t10, %t11
  %t13 = zext i1 %t12 to i32
  %t14 = mul nsw i32 4, %t13
  %t15 = add nsw i32 %t9, %t14
  %t16 = call ptr @"??$b@$2UT4@@H00F02@@@YAPEBUT4@@XZ"()
  %t17 = call ptr @"??$c@$2UT4@@H00F01@@@YAPEBUT4@@XZ"()
  %t18 = icmp eq ptr %t16, %t17
  %t19 = zext i1 %t18 to i32
  %t20 = mul nsw i32 8, %t19
  %t21 = add nsw i32 %t15, %t20
  store i32 %t21, ptr %v51, align 4
  %t22 = load i32, ptr %v51, align 4
  %t23 = mul nsw i32 %t22, 10
  %t24 = call ptr @"??$g@$2UT1@@P6AHH@ZE?fn@@YAHH@ZF01@@@YAPEB_PXZ"()
  %t25 = load ptr, ptr %t24, align 8
  %t26 = getelementptr inbounds ptr, ptr %t25, i64 0
  %t27 = load ptr, ptr %t26, align 8
  %t28 = call i32 %t27(ptr %t24)
  %t29 = add nsw i32 %t23, %t28
  %t30 = call ptr @"??$g@$2UT1@@P6AHH@Z0A@F00@@@YAPEB_PXZ"()
  %t31 = load ptr, ptr %t30, align 8
  %t32 = getelementptr inbounds ptr, ptr %t31, i64 0
  %t33 = load ptr, ptr %t32, align 8
  %t34 = call i32 %t33(ptr %t30)
  %t35 = add nsw i32 %t29, %t34
  store i32 %t35, ptr %v51, align 4
  %t36 = load i32, ptr %v51, align 4
  %t37 = mul nsw i32 %t36, 100
  %t38 = call ptr @"??$g@$2UT1@@P6AHH@ZE?fn@@YAHH@ZF01@@@YAPEB_PXZ"()
  %t39 = getelementptr inbounds i8, ptr %t38, i64 8
  %t40 = load ptr, ptr %t39, align 8
  %t41 = call i32 %t40(i32 4)
  %t42 = add nsw i32 %t37, %t41
  %t43 = call ptr @"??$g@$2UT1@@P6AHH@Z0A@F00@@@YAPEB_PXZ"()
  %t44 = getelementptr inbounds i8, ptr %t43, i64 8
  %t45 = load ptr, ptr %t44, align 8
  %t46 = icmp eq ptr %t45, null
  %t47 = zext i1 %t46 to i32
  %t48 = add nsw i32 %t42, %t47
  store i32 %t48, ptr %v51, align 4
  %t49 = load i32, ptr %v51, align 4
  %t50 = mul nsw i32 %t49, 100
  %t51 = call ptr @"??$g@$2UT5@@P6AHH@ZE?fn@@YAHH@ZPEBQEBD5CE?names@@3PAPEBDA0A@@@PEAH5CE?three@@3PAHA00@@@@@YAPEB_PXZ"()
  %t52 = load ptr, ptr %t51, align 8
  %t53 = call i32 %t52(i32 2)
  %t54 = add nsw i32 %t50, %t53
  %t55 = call ptr @"??$g@$2UT5@@P6AHH@ZE?fn@@YAHH@ZPEBQEBD5CE?names@@3PAPEBDA0A@@@PEAH5CE?three@@3PAHA00@@@@@YAPEB_PXZ"()
  %t56 = getelementptr inbounds i8, ptr %t55, i64 8
  %t57 = load ptr, ptr %t56, align 8
  %t58 = sext i32 1 to i64
  %t59 = mul i64 %t58, 8
  %t60 = getelementptr inbounds i8, ptr %t57, i64 %t59
  %t61 = load ptr, ptr %t60, align 8
  %t62 = sext i32 1 to i64
  %t63 = getelementptr inbounds i8, ptr %t61, i64 %t62
  %t64 = load i8, ptr %t63, align 1
  %t65 = sext i8 %t64 to i32
  %t66 = add nsw i32 %t54, %t65
  %t67 = call ptr @"??$g@$2UT5@@P6AHH@ZE?fn@@YAHH@ZPEBQEBD5CE?names@@3PAPEBDA0A@@@PEAH5CE?three@@3PAHA00@@@@@YAPEB_PXZ"()
  %t68 = getelementptr inbounds i8, ptr %t67, i64 16
  %t69 = load ptr, ptr %t68, align 8
  %t70 = load i32, ptr %t69, align 4
  %t71 = add nsw i32 %t66, %t70
  ret i32 %t71
}

define linkonce_odr dso_local ptr @"??$b@$2UT4@@H00F01@@@YAPEBUT4@@XZ"() comdat {
L0:
  ret ptr @"??__N2UT4@@H00F01@@"
}

$"??$b@$2UT4@@H00F01@@@YAPEBUT4@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$c@$2UT4@@H00F01@@@YAPEBUT4@@XZ"() comdat {
L0:
  ret ptr @"??__N2UT4@@H00F01@@"
}

$"??$c@$2UT4@@H00F01@@@YAPEBUT4@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$f@$2UT4@@H00F01@@@YAPEBUT4@@XZ"() comdat {
L0:
  %t0 = call ptr @"??$r@$1??__N2UT4@@H00F01@@@@YAPEBUT4@@XZ"()
  ret ptr %t0
}

$"??$f@$2UT4@@H00F01@@@YAPEBUT4@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$g@$2UT4@@H00F01@@@YAPEB_PXZ"() comdat {
L0:
  ret ptr @"??__N2UT4@@H00F01@@"
}

$"??$g@$2UT4@@H00F01@@@YAPEB_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$b@$2UT4@@H00F02@@@YAPEBUT4@@XZ"() comdat {
L0:
  ret ptr @"??__N2UT4@@H00F02@@"
}

$"??$b@$2UT4@@H00F02@@@YAPEBUT4@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$g@$2UT1@@P6AHH@ZE?fn@@YAHH@ZF01@@@YAPEB_PXZ"() comdat {
L0:
  ret ptr @"??__N2UT1@@P6AHH@ZE?fn@@YAHH@ZF01@@"
}

$"??$g@$2UT1@@P6AHH@ZE?fn@@YAHH@ZF01@@@YAPEB_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$g@$2UT1@@P6AHH@Z0A@F00@@@YAPEB_PXZ"() comdat {
L0:
  ret ptr @"??__N2UT1@@P6AHH@Z0A@F00@@"
}

$"??$g@$2UT1@@P6AHH@Z0A@F00@@@YAPEB_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$g@$2UT5@@P6AHH@ZE?fn@@YAHH@ZPEBQEBD5CE?names@@3PAPEBDA0A@@@PEAH5CE?three@@3PAHA00@@@@@YAPEB_PXZ"() comdat {
L0:
  ret ptr @"??__N2UT5@@P6AHH@ZE?fn@@YAHH@ZPEBQEBD5CE?names@@3PAPEBDA0A@@@PEAH5CE?three@@3PAHA00@@@@"
}

$"??$g@$2UT5@@P6AHH@ZE?fn@@YAHH@ZPEBQEBD5CE?names@@3PAPEBDA0A@@@PEAH5CE?three@@3PAHA00@@@@@YAPEB_PXZ" = comdat any

define linkonce_odr dso_local ptr @"??$r@$1??__N2UT4@@H00F01@@@@YAPEBUT4@@XZ"() comdat {
L0:
  ret ptr @"??__N2UT4@@H00F01@@"
}

$"??$r@$1??__N2UT4@@H00F01@@@@YAPEBUT4@@XZ" = comdat any

@"??_7T1@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?vf@T1@@UEBAHXZ"], comdat, align 8

$"??_7T1@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?vf@T1@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i16, ptr %t1, align 2
  %t3 = sext i16 %t2 to i32
  %t4 = add nsw i32 3, %t3
  ret i32 %t4
}

$"?vf@T1@@UEBAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"bc\00", align 1

$"??__N2UT4@@H00F01@@" = comdat any

@"??__N2UT4@@H00F01@@" = linkonce_odr dso_local constant [8 x i8] c"\01\00\00\00\02\00\00\00", comdat, align 4

$"??__N2UT4@@H00F02@@" = comdat any

@"??__N2UT4@@H00F02@@" = linkonce_odr dso_local constant [8 x i8] c"\01\00\00\00\03\00\00\00", comdat, align 4

$"??__N2UT1@@P6AHH@ZE?fn@@YAHH@ZF01@@" = comdat any

@"??__N2UT1@@P6AHH@ZE?fn@@YAHH@ZF01@@" = linkonce_odr dso_local constant <{ ptr, ptr, [8 x i8] }> <{ ptr @"??_7T1@@6B@", ptr @"?fn@@YAHH@Z", [8 x i8] c"\02\00\00\00\00\00\00\00" }>, comdat, align 8

$"??__N2UT1@@P6AHH@Z0A@F00@@" = comdat any

@"??__N2UT1@@P6AHH@Z0A@F00@@" = linkonce_odr dso_local constant <{ ptr, [16 x i8] }> <{ ptr @"??_7T1@@6B@", [16 x i8] c"\00\00\00\00\00\00\00\00\01\00\00\00\00\00\00\00" }>, comdat, align 8

$"??__N2UT5@@P6AHH@ZE?fn@@YAHH@ZPEBQEBD5CE?names@@3PAPEBDA0A@@@PEAH5CE?three@@3PAHA00@@@@" = comdat any

@"??__N2UT5@@P6AHH@ZE?fn@@YAHH@ZPEBQEBD5CE?names@@3PAPEBDA0A@@@PEAH5CE?three@@3PAHA00@@@@" = linkonce_odr dso_local constant <{ ptr, ptr, ptr }> <{ ptr @"?fn@@YAHH@Z", ptr @"?names@@3PAPEBDA", ptr getelementptr inbounds (i8, ptr @"?three@@3PAHA", i64 4) }>, comdat, align 8

