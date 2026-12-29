target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [56 x i8], align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %t0 = call ptr @"??0Diamond@@QEAA@XZ"(ptr %v35, i32 1)
  store ptr %v35, ptr %v36, align 8
  %t1 = getelementptr inbounds i8, ptr %v35, i64 16
  store ptr %t1, ptr %v37, align 8
  %t2 = load ptr, ptr %v36, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t2, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 100000
  %t10 = load ptr, ptr %v37, align 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = getelementptr inbounds i8, ptr %t10, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10000
  %t18 = add nsw i32 %t9, %t17
  %t19 = getelementptr inbounds i8, ptr %v35, i64 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 1000
  %t22 = add nsw i32 %t18, %t21
  %t23 = getelementptr inbounds i8, ptr %v35, i64 24
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 100
  %t26 = add nsw i32 %t22, %t25
  %t27 = getelementptr inbounds i8, ptr %v35, i64 40
  %t28 = load i32, ptr %t27, align 4
  %t29 = mul nsw i32 %t28, 10
  %t30 = add nsw i32 %t26, %t29
  %t31 = getelementptr inbounds i8, ptr %v35, i64 12
  %t32 = load i32, ptr %t31, align 4
  %t33 = icmp eq i32 %t32, -1
  br i1 %t33, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t34 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t35 = add nsw i32 %t30, %t34
  ret i32 %t35
}

define linkonce_odr dso_local ptr @"??0Diamond@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  store ptr @"??_8Diamond@@7BSubB@@@", ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_8Diamond@@7BQ@@@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 48
  %t4 = call ptr @"??0Base@@QEAA@H@Z"(ptr %t3, i32 7)
  br label %L2
L2:
  %t5 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @llvm.memset.p0.i64(ptr align 1 %t5, i8 0, i64 8, i1 false)
  %t6 = getelementptr inbounds i8, ptr %t0, i64 24
  call void @llvm.memset.p0.i64(ptr align 1 %t6, i8 0, i64 16, i1 false)
  %t7 = getelementptr inbounds i8, ptr %t0, i64 12
  store i32 -1, ptr %t7, align 4
  %t8 = call ptr @"??0Two@@QEAA@XZ"(ptr %t0, i32 0)
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 40
  store i32 3, ptr %t10, align 4
  %t11 = load ptr, ptr %this.addr, align 8
  ret ptr %t11
}

$"??0Diamond@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Base@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Two@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Two@@7BSubB@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8Two@@7BQ@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 40
  %t2 = call ptr @"??0Base@@QEAA@XZ"(ptr %t1)
  br label %L2
L2:
  %t3 = call ptr @"??0SubB@@QEAA@XZ"(ptr %this, i32 0)
  %t4 = getelementptr inbounds i8, ptr %this, i64 16
  %t5 = call ptr @"??0Q@@QEAA@XZ"(ptr %t4, i32 0)
  ret ptr %this
}

$"??0Two@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0SubB@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8SubB@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  %t1 = call ptr @"??0Base@@QEAA@XZ"(ptr %t0)
  br label %L2
L2:
  ret ptr %this
}

$"??0SubB@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Q@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8Q@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  %t1 = call ptr @"??0Base@@QEAA@XZ"(ptr %t0)
  br label %L2
L2:
  ret ptr %this
}

$"??0Q@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Base@@QEAA@XZ" = comdat any

$"??_8Diamond@@7BSubB@@@" = comdat any

@"??_8Diamond@@7BSubB@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 48], comdat, align 4

$"??_8Diamond@@7BQ@@@" = comdat any

@"??_8Diamond@@7BQ@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 32], comdat, align 4

$"??_8Two@@7BSubB@@@" = comdat any

@"??_8Two@@7BSubB@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 40], comdat, align 4

$"??_8Two@@7BQ@@@" = comdat any

@"??_8Two@@7BQ@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8SubB@@7B@" = comdat any

@"??_8SubB@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8Q@@7B@" = comdat any

@"??_8Q@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

