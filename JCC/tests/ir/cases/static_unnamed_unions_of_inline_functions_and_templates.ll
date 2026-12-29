target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v59 = alloca i32, align 4
  %v60 = alloca [4 x i8], align 4
  %v61 = alloca [1 x i8], align 1
  %v62 = alloca i32, align 4
  %v63 = alloca i32, align 4
  %v64 = alloca i32, align 4
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca [4 x i8], align 4
  %t0 = call i32 @"??$summed@H@@YAHH@Z"(i32 1)
  %t1 = call i32 @"??$summed@H@@YAHH@Z"(i32 2)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"??$summed@N@@YAHN@Z"(double 0x3FF8000000000000)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"??$summed@H@@YAHH@Z"(i32 2)
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr %v59, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v61, i8 0, i64 1, i1 false)
  %t7 = call i32 @"?added@?$Holder@H@@QEAAHH@Z"(ptr %v60, i32 1)
  %t8 = call i32 @"?added@?$Holder@D@@QEAAHH@Z"(ptr %v61, i32 5)
  %t9 = add nsw i32 %t7, %t8
  %t10 = call i32 @"?added@?$Holder@H@@QEAAHH@Z"(ptr %v60, i32 1)
  %t11 = add nsw i32 %t9, %t10
  %t12 = call i32 @"?added@?$Holder@D@@QEAAHH@Z"(ptr %v61, i32 1)
  %t13 = add nsw i32 %t11, %t12
  store i32 %t13, ptr %v62, align 4
  %t14 = call i32 @"??$kept@H@?$Holder@H@@QEAAHH@Z"(ptr %v60, i32 3)
  %t15 = call i32 @"??$kept@H@?$Holder@H@@QEAAHH@Z"(ptr %v60, i32 4)
  %t16 = add nsw i32 %t14, %t15
  %t17 = trunc i32 1 to i16
  %t18 = call i16 @"??$kept@F@?$Holder@H@@QEAAFF@Z"(ptr %v60, i16 %t17)
  %t19 = sext i16 %t18 to i32
  %t20 = add nsw i32 %t16, %t19
  store i32 %t20, ptr %v63, align 4
  %t21 = call i32 @"?before@@YAHH@Z"(i32 3)
  %t22 = call i32 @"?before@@YAHH@Z"(i32 4)
  %t23 = add nsw i32 %t21, %t22
  store i32 %t23, ptr %v64, align 4
  %t24 = call ptr @"??0Made@@QEAA@H@Z"(ptr %v65, i32 1)
  %t25 = call ptr @"??0Made@@QEAA@H@Z"(ptr %v66, i32 2)
  %t26 = load i32, ptr %v59, align 4
  %t27 = mul nsw i32 %t26, 1000
  %t28 = load i32, ptr %v62, align 4
  %t29 = mul nsw i32 %t28, 100
  %t30 = add nsw i32 %t27, %t29
  %t31 = load i32, ptr %v63, align 4
  %t32 = mul nsw i32 %t31, 10
  %t33 = add nsw i32 %t30, %t32
  %t34 = load i32, ptr %v64, align 4
  %t35 = add nsw i32 %t33, %t34
  %t36 = load i32, ptr %v65, align 4
  %t37 = add nsw i32 %t35, %t36
  %t38 = load i32, ptr %v66, align 4
  %t39 = add nsw i32 %t37, %t38
  %t40 = load i32, ptr @"anonymous.union.11", align 4
  %t41 = add nsw i32 %t39, %t40
  ret i32 %t41
}

define internal i32 @"??$summed@H@@YAHH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr @"anonymous.union.7.??$summed@H@@YAHH@Z", align 4
  %t1 = load i32, ptr %v15, align 4
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr @"anonymous.union.7.??$summed@H@@YAHH@Z", align 4
  %t3 = load i32, ptr @"anonymous.union.11", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"anonymous.union.11", align 4
  %t5 = load i32, ptr @"anonymous.union.45.??$summed@H@@YAHH@Z", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"anonymous.union.45.??$summed@H@@YAHH@Z", align 4
  %t7 = load i32, ptr @"anonymous.union.45.??$summed@H@@YAHH@Z", align 4
  %t8 = load i32, ptr @"anonymous.union.22.??$summed@H@@YAHH@Z", align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr @"anonymous.union.22.??$summed@H@@YAHH@Z", align 4
  %t10 = load i32, ptr @"anonymous.union.7.??$summed@H@@YAHH@Z", align 4
  %t11 = mul nsw i32 %t10, 10
  %t12 = load i32, ptr @"anonymous.union.22.??$summed@H@@YAHH@Z", align 4
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define internal i32 @"??$summed@N@@YAHN@Z"(double %a0) {
L0:
  %v15 = alloca double, align 8
  store double %a0, ptr %v15, align 8
  %t0 = load double, ptr @"anonymous.union.7.??$summed@N@@YAHN@Z", align 8
  %t1 = load double, ptr %v15, align 8
  %t2 = fadd double %t0, %t1
  store double %t2, ptr @"anonymous.union.7.??$summed@N@@YAHN@Z", align 8
  %t3 = load i32, ptr @"anonymous.union.11", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"anonymous.union.11", align 4
  %t5 = load double, ptr @"anonymous.union.45.??$summed@N@@YAHN@Z", align 8
  %t6 = sitofp i32 1 to double
  %t7 = fadd double %t5, %t6
  store double %t7, ptr @"anonymous.union.45.??$summed@N@@YAHN@Z", align 8
  %t8 = load double, ptr @"anonymous.union.45.??$summed@N@@YAHN@Z", align 8
  %t9 = fptosi double %t8 to i32
  %t10 = load i32, ptr @"anonymous.union.22.??$summed@N@@YAHN@Z", align 4
  %t11 = add nsw i32 %t10, %t9
  store i32 %t11, ptr @"anonymous.union.22.??$summed@N@@YAHN@Z", align 4
  %t12 = load double, ptr @"anonymous.union.7.??$summed@N@@YAHN@Z", align 8
  %t13 = sitofp i32 10 to double
  %t14 = fmul double %t12, %t13
  %t15 = fptosi double %t14 to i32
  %t16 = load i32, ptr @"anonymous.union.22.??$summed@N@@YAHN@Z", align 4
  %t17 = add nsw i32 %t15, %t16
  ret i32 %t17
}

define linkonce_odr dso_local i32 @"?added@?$Holder@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = load i32, ptr @"anonymous.union.7.?added@?$Holder@H@@QEAAHH@Z", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"anonymous.union.7.?added@?$Holder@H@@QEAAHH@Z", align 4
  %t3 = load i32, ptr @"anonymous.union.7.?added@?$Holder@H@@QEAAHH@Z", align 4
  ret i32 %t3
}

$"?added@?$Holder@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?added@?$Holder@D@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = load i32, ptr @"anonymous.union.7.?added@?$Holder@D@@QEAAHH@Z", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"anonymous.union.7.?added@?$Holder@D@@QEAAHH@Z", align 4
  %t3 = load i32, ptr @"anonymous.union.7.?added@?$Holder@D@@QEAAHH@Z", align 4
  ret i32 %t3
}

$"?added@?$Holder@D@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$kept@H@?$Holder@H@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v34, align 4
  %t0 = load i32, ptr %v34, align 4
  %t1 = load i32, ptr @"anonymous.union.7.??$kept@H@?$Holder@H@@QEAAHH@Z", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"anonymous.union.7.??$kept@H@?$Holder@H@@QEAAHH@Z", align 4
  %t3 = load i32, ptr @"anonymous.union.7.??$kept@H@?$Holder@H@@QEAAHH@Z", align 4
  ret i32 %t3
}

$"??$kept@H@?$Holder@H@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i16 @"??$kept@F@?$Holder@H@@QEAAFF@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v34 = alloca i16, align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v34, align 2
  %t0 = load i16, ptr %v34, align 2
  %t1 = load i16, ptr @"anonymous.union.7.??$kept@F@?$Holder@H@@QEAAFF@Z", align 2
  %t2 = sext i16 %t1 to i32
  %t3 = sext i16 %t0 to i32
  %t4 = add nsw i32 %t2, %t3
  %t5 = trunc i32 %t4 to i16
  store i16 %t5, ptr @"anonymous.union.7.??$kept@F@?$Holder@H@@QEAAFF@Z", align 2
  %t6 = load i16, ptr @"anonymous.union.7.??$kept@F@?$Holder@H@@QEAAFF@Z", align 2
  ret i16 %t6
}

$"??$kept@F@?$Holder@H@@QEAAFF@Z" = comdat any

define linkonce_odr dso_local i32 @"?before@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v43 = alloca i32, align 4
  %v50 = alloca i32, align 4
  store i32 %a0, ptr %v43, align 4
  %t0 = load i32, ptr @"anonymous.union.7.?before@@YAHH@Z", align 4
  store i32 %t0, ptr %v50, align 4
  %t1 = load i32, ptr %v43, align 4
  store i32 %t1, ptr @"anonymous.union.7.?before@@YAHH@Z", align 4
  %t2 = load i32, ptr %v50, align 4
  %t3 = mul nsw i32 %t2, 100
  %t4 = call i32 @"?more@Local@?1??before@@YAHH@Z@QEAAHXZ"(ptr %m0)
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

$"?before@@YAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Made@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v54 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v54, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v54, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"anonymous.union.12.??0Made@@QEAA@H@Z", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"anonymous.union.12.??0Made@@QEAA@H@Z", align 4
  %t5 = load i32, ptr @"anonymous.union.12.??0Made@@QEAA@H@Z", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, %t5
  store i32 %t8, ptr %t6, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Made@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?more@Local@?1??before@@YAHH@Z@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"anonymous.union.7.?before@@YAHH@Z", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"anonymous.union.7.?before@@YAHH@Z", align 4
  %t2 = load i32, ptr @"anonymous.union.7.?before@@YAHH@Z", align 4
  ret i32 %t2
}

$"?more@Local@?1??before@@YAHH@Z@QEAAHXZ" = comdat any

@"anonymous.union.11" = internal global [4 x i8] zeroinitializer, align 4

@"anonymous.union.7.??$summed@H@@YAHH@Z" = internal global [8 x i8] zeroinitializer, align 4

@"anonymous.union.45.??$summed@H@@YAHH@Z" = internal global [4 x i8] zeroinitializer, align 4

@"anonymous.union.22.??$summed@H@@YAHH@Z" = internal global [4 x i8] c"\05\00\00\00", align 4

@"anonymous.union.7.??$summed@N@@YAHN@Z" = internal global [8 x i8] zeroinitializer, align 8

@"anonymous.union.45.??$summed@N@@YAHN@Z" = internal global [8 x i8] zeroinitializer, align 8

@"anonymous.union.22.??$summed@N@@YAHN@Z" = internal global [4 x i8] c"\05\00\00\00", align 4

$"anonymous.union.7.?added@?$Holder@H@@QEAAHH@Z" = comdat any

@"anonymous.union.7.?added@?$Holder@H@@QEAAHH@Z" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

$"anonymous.union.7.?added@?$Holder@D@@QEAAHH@Z" = comdat any

@"anonymous.union.7.?added@?$Holder@D@@QEAAHH@Z" = linkonce_odr dso_local global [4 x i8] c"\02\00\00\00", comdat, align 4

$"anonymous.union.7.??$kept@H@?$Holder@H@@QEAAHH@Z" = comdat any

@"anonymous.union.7.??$kept@H@?$Holder@H@@QEAAHH@Z" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"anonymous.union.7.??$kept@F@?$Holder@H@@QEAAFF@Z" = comdat any

@"anonymous.union.7.??$kept@F@?$Holder@H@@QEAAFF@Z" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"anonymous.union.7.?before@@YAHH@Z" = comdat any

@"anonymous.union.7.?before@@YAHH@Z" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

$"anonymous.union.12.??0Made@@QEAA@H@Z" = comdat any

@"anonymous.union.12.??0Made@@QEAA@H@Z" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

