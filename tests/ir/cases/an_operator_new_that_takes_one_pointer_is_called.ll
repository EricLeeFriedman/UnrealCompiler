target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

define dso_local ptr @"??2@YAPEAX_KPEAX@Z"(i64 %a0, ptr %a1) {
L0:
  %v22 = alloca i64, align 8
  %v23 = alloca ptr, align 8
  store i64 %a0, ptr %v22, align 8
  store ptr %a1, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  ret ptr %t0
}

define dso_local ptr @"??2@YAPEAX_KPEAUArena@@@Z"(i64 %a0, ptr %a1) {
L0:
  %v25 = alloca i64, align 8
  %v26 = alloca ptr, align 8
  store i64 %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 5
  %t2 = load ptr, ptr %v26, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?seen@@3HA", align 4
  %t5 = load i64, ptr %v25, align 8
  %t6 = call ptr @"malloc"(i64 %t5)
  ret ptr %t6
}

define dso_local ptr @"??_U@YAPEAX_KPEAUArena@@@Z"(i64 %a0, ptr %a1) {
L0:
  %v28 = alloca i64, align 8
  %v29 = alloca ptr, align 8
  store i64 %a0, ptr %v28, align 8
  store ptr %a1, ptr %v29, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 5
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?seen@@3HA", align 4
  %t6 = load i64, ptr %v28, align 8
  %t7 = call ptr @"malloc"(i64 %t6)
  ret ptr %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v48 = alloca [4 x i8], align 4
  %v49 = alloca ptr, align 8
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca ptr, align 8
  %v53 = alloca [64 x i8], align 1
  %v54 = alloca ptr, align 8
  %v55 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v48, i8 0, i64 4, i1 false)
  store i32 3, ptr %v48, align 4
  %t0 = call ptr @"??2@YAPEAX_KPEAUArena@@@Z"(i64 4, ptr %v48)
  %t1 = call ptr @"??0T@@QEAA@XZ"(ptr %t0)
  store ptr %t0, ptr %v49, align 8
  %t2 = sext i32 2 to i64
  %t3 = call ptr @"??_U@YAPEAX_KPEAUArena@@@Z"(i64 8, ptr %v48)
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t4 = load i64, ptr %m0, align 8
  %t5 = icmp ult i64 %t4, 2
  br i1 %t5, label %L2, label %L3
L2:
  %t6 = getelementptr inbounds [4 x i8], ptr %t3, i64 %t4
  %t7 = call ptr @"??0T@@QEAA@XZ"(ptr %t6)
  %t8 = add i64 %t4, 1
  store i64 %t8, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t3, ptr %v50, align 8
  store i32 4, ptr %v51, align 4
  %t9 = call ptr @"??$?2H@@YAPEAX_KPEAHH@Z"(i64 4, ptr %v51, i32 0)
  %t10 = call ptr @"??0T@@QEAA@XZ"(ptr %t9)
  store ptr %t9, ptr %v52, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v53, i8 0, i64 64, i1 false)
  %t11 = call ptr @"??$?2D@@YAPEAX_KPEADH@Z"(i64 4, ptr %v53, i32 0)
  %t12 = call ptr @"??0T@@QEAA@XZ"(ptr %t11)
  store ptr %t11, ptr %v54, align 8
  %t13 = call ptr @"??2Only@@SAPEAX_KW4align_val_t@std@@@Z"(i64 64, i64 64)
  store i32 2, ptr %t13, align 4
  store ptr %t13, ptr %v55, align 8
  %t14 = load i32, ptr @"?seen@@3HA", align 4
  %t15 = mul nsw i32 %t14, 5
  %t16 = load ptr, ptr %v49, align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t15, %t17
  %t19 = load ptr, ptr %v50, align 8
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = add nsw i32 %t18, %t23
  %t25 = load ptr, ptr %v52, align 8
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t24, %t26
  %t28 = load ptr, ptr %v55, align 8
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t27, %t29
  %t31 = load ptr, ptr %v54, align 8
  %t32 = icmp eq ptr %t31, %v53
  %t33 = zext i1 %t32 to i32
  %t34 = add nsw i32 %t30, %t33
  store i32 %t34, ptr @"?seen@@3HA", align 4
  %t35 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t35
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0T@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?2H@@YAPEAX_KPEAHH@Z"(i64 %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v32 = alloca i64, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store i64 %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  store i32 %a2, ptr %v34, align 4
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 5
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?seen@@3HA", align 4
  %t5 = load i64, ptr %v32, align 8
  %t6 = call ptr @"malloc"(i64 %t5)
  ret ptr %t6
}

$"??$?2H@@YAPEAX_KPEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?2D@@YAPEAX_KPEADH@Z"(i64 %a0, ptr %a1, i32 %a2) comdat {
L0:
  %v32 = alloca i64, align 8
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  store i64 %a0, ptr %v32, align 8
  store ptr %a1, ptr %v33, align 8
  store i32 %a2, ptr %v34, align 4
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 5
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  store i32 %t5, ptr @"?seen@@3HA", align 4
  %t6 = load i64, ptr %v32, align 8
  %t7 = call ptr @"malloc"(i64 %t6)
  ret ptr %t7
}

$"??$?2D@@YAPEAX_KPEADH@Z" = comdat any

define linkonce_odr dso_local ptr @"??2Only@@SAPEAX_KW4align_val_t@std@@@Z"(i64 %a0, i64 %a1) comdat {
L0:
  %v44 = alloca i64, align 8
  %v45 = alloca i64, align 8
  store i64 %a0, ptr %v44, align 8
  store i64 %a1, ptr %v45, align 8
  %t0 = load i32, ptr @"?seen@@3HA", align 4
  %t1 = mul nsw i32 %t0, 5
  %t2 = load i64, ptr %v45, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?seen@@3HA", align 4
  %t5 = load i64, ptr %v44, align 8
  %t6 = call ptr @"malloc"(i64 %t5)
  ret ptr %t6
}

$"??2Only@@SAPEAX_KW4align_val_t@std@@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

declare dso_local ptr @"malloc"(i64)

