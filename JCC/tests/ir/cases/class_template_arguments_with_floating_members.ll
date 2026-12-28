target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca i32, align 4
  %t0 = call i32 @"?tag@?$S@$2UP@@H00MAEACAAAAA@NBMAAIAAAAAAAAAAAA@@@@SAHXZ"()
  store i32 %t0, ptr %v25, align 4
  %t1 = load i32, ptr %v25, align 4
  %t2 = mul nsw i32 %t1, 31
  %t3 = call i32 @"?tag@?$S@$2UP@@H00MAIAAAAAAA@NBA@@@@SAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?tag@?$S@$2UP@@H00MAA@NBIAAAAAAAAAAAAAAA@@@@SAHXZ"()
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %v25, align 4
  %t7 = load i32, ptr %v25, align 4
  %t8 = mul nsw i32 %t7, 31
  %t9 = call i32 @"??$twice@$2UP@@H0?6MALPMAAAAA@NBEACEAAAAAAAAAAAA@@@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  store i32 %t10, ptr %v25, align 4
  %t11 = load i32, ptr %v25, align 4
  %t12 = mul nsw i32 %t11, 31
  %t13 = call i32 @"??$twice@$2UP@@H01MADPIAAAAA@NBDPNAAAAAAAAAAAAA@@@@YAHXZ"()
  %t14 = add nsw i32 %t12, %t13
  store i32 %t14, ptr %v25, align 4
  %t15 = load i32, ptr %v25, align 4
  ret i32 %t15
}

define linkonce_odr dso_local i32 @"?tag@?$S@$2UP@@H00MAEACAAAAA@NBMAAIAAAAAAAAAAAA@@@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @.str.0, align 4
  %t1 = getelementptr inbounds i8, ptr @.str.1, i64 4
  %t2 = load float, ptr %t1, align 4
  %t3 = sitofp i32 4 to float
  %t4 = fmul float %t2, %t3
  %t5 = fptosi float %t4 to i32
  %t6 = add nsw i32 %t0, %t5
  %t7 = getelementptr inbounds i8, ptr @.str.2, i64 8
  %t8 = load double, ptr %t7, align 8
  %t9 = sitofp i32 8 to double
  %t10 = fmul double %t8, %t9
  %t11 = fptosi double %t10 to i32
  %t12 = add nsw i32 %t6, %t11
  ret i32 %t12
}

$"?tag@?$S@$2UP@@H00MAEACAAAAA@NBMAAIAAAAAAAAAAAA@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?tag@?$S@$2UP@@H00MAIAAAAAAA@NBA@@@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @.str.3, align 4
  %t1 = getelementptr inbounds i8, ptr @.str.4, i64 4
  %t2 = load float, ptr %t1, align 4
  %t3 = sitofp i32 4 to float
  %t4 = fmul float %t2, %t3
  %t5 = fptosi float %t4 to i32
  %t6 = add nsw i32 %t0, %t5
  %t7 = getelementptr inbounds i8, ptr @.str.5, i64 8
  %t8 = load double, ptr %t7, align 8
  %t9 = sitofp i32 8 to double
  %t10 = fmul double %t8, %t9
  %t11 = fptosi double %t10 to i32
  %t12 = add nsw i32 %t6, %t11
  ret i32 %t12
}

$"?tag@?$S@$2UP@@H00MAIAAAAAAA@NBA@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?tag@?$S@$2UP@@H00MAA@NBIAAAAAAAAAAAAAAA@@@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @.str.6, align 4
  %t1 = getelementptr inbounds i8, ptr @.str.7, i64 4
  %t2 = load float, ptr %t1, align 4
  %t3 = sitofp i32 4 to float
  %t4 = fmul float %t2, %t3
  %t5 = fptosi float %t4 to i32
  %t6 = add nsw i32 %t0, %t5
  %t7 = getelementptr inbounds i8, ptr @.str.8, i64 8
  %t8 = load double, ptr %t7, align 8
  %t9 = sitofp i32 8 to double
  %t10 = fmul double %t8, %t9
  %t11 = fptosi double %t10 to i32
  %t12 = add nsw i32 %t6, %t11
  ret i32 %t12
}

$"?tag@?$S@$2UP@@H00MAA@NBIAAAAAAAAAAAAAAA@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$twice@$2UP@@H0?6MALPMAAAAA@NBEACEAAAAAAAAAAAA@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?tag@?$S@$2UP@@H0?6MALPMAAAAA@NBEACEAAAAAAAAAAAA@@@@SAHXZ"()
  %t1 = mul nsw i32 2, %t0
  ret i32 %t1
}

$"??$twice@$2UP@@H0?6MALPMAAAAA@NBEACEAAAAAAAAAAAA@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$twice@$2UP@@H01MADPIAAAAA@NBDPNAAAAAAAAAAAAA@@@@YAHXZ"() comdat {
L0:
  %t0 = call i32 @"?tag@?$S@$2UP@@H01MADPIAAAAA@NBDPNAAAAAAAAAAAAA@@@@SAHXZ"()
  %t1 = mul nsw i32 2, %t0
  ret i32 %t1
}

$"??$twice@$2UP@@H01MADPIAAAAA@NBDPNAAAAAAAAAAAAA@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?tag@?$S@$2UP@@H0?6MALPMAAAAA@NBEACEAAAAAAAAAAAA@@@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @.str.9, align 4
  %t1 = getelementptr inbounds i8, ptr @.str.10, i64 4
  %t2 = load float, ptr %t1, align 4
  %t3 = sitofp i32 4 to float
  %t4 = fmul float %t2, %t3
  %t5 = fptosi float %t4 to i32
  %t6 = add nsw i32 %t0, %t5
  %t7 = getelementptr inbounds i8, ptr @.str.11, i64 8
  %t8 = load double, ptr %t7, align 8
  %t9 = sitofp i32 8 to double
  %t10 = fmul double %t8, %t9
  %t11 = fptosi double %t10 to i32
  %t12 = add nsw i32 %t6, %t11
  ret i32 %t12
}

$"?tag@?$S@$2UP@@H0?6MALPMAAAAA@NBEACEAAAAAAAAAAAA@@@@SAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?tag@?$S@$2UP@@H01MADPIAAAAA@NBDPNAAAAAAAAAAAAA@@@@SAHXZ"() comdat {
L0:
  %t0 = load i32, ptr @.str.12, align 4
  %t1 = getelementptr inbounds i8, ptr @.str.13, i64 4
  %t2 = load float, ptr %t1, align 4
  %t3 = sitofp i32 4 to float
  %t4 = fmul float %t2, %t3
  %t5 = fptosi float %t4 to i32
  %t6 = add nsw i32 %t0, %t5
  %t7 = getelementptr inbounds i8, ptr @.str.14, i64 8
  %t8 = load double, ptr %t7, align 8
  %t9 = sitofp i32 8 to double
  %t10 = fmul double %t8, %t9
  %t11 = fptosi double %t10 to i32
  %t12 = add nsw i32 %t6, %t11
  ret i32 %t12
}

$"?tag@?$S@$2UP@@H01MADPIAAAAA@NBDPNAAAAAAAAAAAAA@@@@SAHXZ" = comdat any

@.str.0 = private unnamed_addr constant [16 x i8] c"\01\00\00\00\00\00 @\00\00\00\00\00\00\08\C0", align 8

@.str.1 = private unnamed_addr constant [16 x i8] c"\01\00\00\00\00\00 @\00\00\00\00\00\00\08\C0", align 8

@.str.2 = private unnamed_addr constant [16 x i8] c"\01\00\00\00\00\00 @\00\00\00\00\00\00\08\C0", align 8

@.str.3 = private unnamed_addr constant [16 x i8] c"\01\00\00\00\00\00\00\80\00\00\00\00\00\00\00\00", align 8

@.str.4 = private unnamed_addr constant [16 x i8] c"\01\00\00\00\00\00\00\80\00\00\00\00\00\00\00\00", align 8

@.str.5 = private unnamed_addr constant [16 x i8] c"\01\00\00\00\00\00\00\80\00\00\00\00\00\00\00\00", align 8

@.str.6 = private unnamed_addr constant [16 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\80", align 8

@.str.7 = private unnamed_addr constant [16 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\80", align 8

@.str.8 = private unnamed_addr constant [16 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\80", align 8

@.str.9 = private unnamed_addr constant [16 x i8] c"\F9\FF\FF\FF\00\00\C0\BF\00\00\00\00\00\00$@", align 8

@.str.10 = private unnamed_addr constant [16 x i8] c"\F9\FF\FF\FF\00\00\C0\BF\00\00\00\00\00\00$@", align 8

@.str.11 = private unnamed_addr constant [16 x i8] c"\F9\FF\FF\FF\00\00\C0\BF\00\00\00\00\00\00$@", align 8

@.str.12 = private unnamed_addr constant [16 x i8] c"\02\00\00\00\00\00\80?\00\00\00\00\00\00\D0?", align 8

@.str.13 = private unnamed_addr constant [16 x i8] c"\02\00\00\00\00\00\80?\00\00\00\00\00\00\D0?", align 8

@.str.14 = private unnamed_addr constant [16 x i8] c"\02\00\00\00\00\00\80?\00\00\00\00\00\00\D0?", align 8

