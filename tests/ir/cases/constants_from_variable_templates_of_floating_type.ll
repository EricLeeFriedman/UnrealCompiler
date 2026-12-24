target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?pi@@3NB" = comdat any

@"?pi@@3NB" = linkonce_odr dso_local constant [8 x i8] c"\00\00\00\00\00\00\0A@", comdat, align 8

@"?twice@@3NA" = dso_local global [8 x i8] c"\00\00\00\00\00\00\1A@", align 8

@"?table@@3PAMA" = dso_local global [8 x i8] c"\00\00\C0?\00\00\80?", align 4

@"?point@@3UPoint@@A" = dso_local global [16 x i8] c"\00\00\00\00\00\00\0A@\00\00\C0?\00\00\00\00", align 8

define dso_local i32 @"??$kind@O@@YAHO@Z"(double %a0) {
L0:
  %v30 = alloca double, align 8
  store double %a0, ptr %v30, align 8
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load double, ptr @"?twice@@3NA", align 8
  %t1 = fadd double 0x400A000000000000, %t0
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr @"?table@@3PAMA", i64 %t3
  %t5 = load float, ptr %t4, align 4
  %t6 = sitofp i32 2 to float
  %t7 = fmul float %t5, %t6
  %t8 = fpext float %t7 to double
  %t9 = fadd double %t1, %t8
  %t10 = load double, ptr @"?point@@3UPoint@@A", align 8
  %t11 = sitofp i32 4 to double
  %t12 = fmul double %t10, %t11
  %t13 = fadd double %t9, %t12
  %t14 = getelementptr inbounds i8, ptr @"?point@@3UPoint@@A", i64 8
  %t15 = load float, ptr %t14, align 4
  %t16 = sitofp i32 2 to float
  %t17 = fmul float %t15, %t16
  %t18 = fpext float %t17 to double
  %t19 = fadd double %t13, %t18
  %t20 = fptosi double %t19 to i32
  %t21 = call i32 @"??$size_of@$MNBEAAKAAAAAAAAAAAA@@@YAHXZ"()
  %t22 = add nsw i32 %t20, %t21
  %t23 = call i32 @"??$size_of@$MMADPMAAAAA@@@YAHXZ"()
  %t24 = add nsw i32 %t22, %t23
  %t25 = call i32 @"??$kind_of@$MOBDPPIAAAAAAAAAAAA@@@YAHXZ"()
  %t26 = mul nsw i32 %t25, 1000
  %t27 = add nsw i32 %t24, %t26
  %t28 = call i32 @"??$kind_of@$MNBDPPIAAAAAAAAAAAA@@@YAHXZ"()
  %t29 = mul nsw i32 %t28, 100
  %t30 = add nsw i32 %t27, %t29
  %t31 = call i32 @"??$kind_of@$MOBMAAIAAAAAAAAAAAA@@@YAHXZ"()
  %t32 = mul nsw i32 %t31, 10
  %t33 = add nsw i32 %t30, %t32
  %t34 = call i32 @"??$kind_of@$MOBEAAAAAAAAAAAAAAA@@@YAHXZ"()
  %t35 = add nsw i32 %t33, %t34
  %t36 = call i32 @"??$kind_of@$MOBEAAAAAAAAAAAAAAA@@@YAHXZ"()
  %t37 = add nsw i32 %t35, %t36
  ret i32 %t37
}

define linkonce_odr dso_local i32 @"??$size_of@$MNBEAAKAAAAAAAAAAAA@@@YAHXZ"() comdat {
L0:
  %t0 = sitofp i32 2 to double
  %t1 = fcmp ogt double 0x400A000000000000, %t0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 8, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$size_of@$MNBEAAKAAAAAAAAAAAA@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$size_of@$MMADPMAAAAA@@@YAHXZ"() comdat {
L0:
  %t0 = sitofp i32 2 to float
  %t1 = fcmp ogt float 0x3FF8000000000000, %t0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t3 = sext i32 %t2 to i64
  %t4 = add i64 4, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

$"??$size_of@$MMADPMAAAAA@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kind_of@$MOBDPPIAAAAAAAAAAAA@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$kind@O@@YAHO@Z"(double 0x3FF8000000000000)
  ret i32 %t0
}

$"??$kind_of@$MOBDPPIAAAAAAAAAAAA@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kind_of@$MNBDPPIAAAAAAAAAAAA@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$kind@N@@YAHN@Z"(double 0x3FF8000000000000)
  ret i32 %t0
}

$"??$kind_of@$MNBDPPIAAAAAAAAAAAA@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kind_of@$MOBMAAIAAAAAAAAAAAA@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$kind@O@@YAHO@Z"(double 0xC008000000000000)
  ret i32 %t0
}

$"??$kind_of@$MOBMAAIAAAAAAAAAAAA@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kind_of@$MOBEAAAAAAAAAAAAAAA@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"??$kind@O@@YAHO@Z"(double 0x4000000000000000)
  ret i32 %t0
}

$"??$kind_of@$MOBEAAAAAAAAAAAAAAA@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$kind@N@@YAHN@Z"(double %a0) comdat {
L0:
  %v27 = alloca double, align 8
  store double %a0, ptr %v27, align 8
  ret i32 1
}

$"??$kind@N@@YAHN@Z" = comdat any

