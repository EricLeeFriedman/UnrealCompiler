target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v24 = alloca [1 x i8], align 1
  %v25 = alloca [1 x i8], align 1
  %v26 = alloca [1 x i8], align 1
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr %v24)
  %t1 = call ptr @"??0D@@QEAA@XZ"(ptr %v25)
  %t2 = load i64, ptr @"?Big@D@@2_JA", align 8
  %t3 = sext i32 7 to i64
  %t4 = add nsw i64 %t2, %t3
  store i64 %t4, ptr @"?Big@D@@2_JA", align 8
  call void @"??1D@@QEAA@XZ"(ptr %v25)
  call void @"??1D@@QEAA@XZ"(ptr %v24)
  %t5 = call ptr @"??0D@@QEAA@XZ"(ptr %v26)
  %t6 = zext i1 true to i8
  store i8 %t6, ptr @"?Seen@D@@2_NA", align 1
  %t7 = load i32, ptr @"?Total@?$TD@H@@2HA", align 4
  %t8 = add nsw i32 %t7, 40
  store i32 %t8, ptr @"?Total@?$TD@H@@2HA", align 4
  %t9 = load i32, ptr @"?Count@D@@2HA", align 4
  %t10 = load i64, ptr @"?Big@D@@2_JA", align 8
  %t11 = trunc i64 %t10 to i32
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t9, %t12
  %t14 = load i8, ptr @"?Seen@D@@2_NA", align 1
  %t15 = trunc i8 %t14 to i1
  br i1 %t15, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t16 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t17 = add nsw i32 %t13, %t16
  %t18 = load i32, ptr @"?Total@?$TD@H@@2HA", align 4
  %t19 = add nsw i32 %t17, %t18
  call void @"??1D@@QEAA@XZ"(ptr %v26)
  ret i32 %t19
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?Count@D@@2HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?Count@D@@2HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?Count@D@@2HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?Count@D@@2HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@QEAA@XZ" = comdat any

$"?Big@D@@2_JA" = comdat any

@"?Big@D@@2_JA" = linkonce_odr dso_local global i64 zeroinitializer, comdat, align 8

$"?Seen@D@@2_NA" = comdat any

@"?Seen@D@@2_NA" = linkonce_odr dso_local global i8 zeroinitializer, comdat, align 1

$"?Total@?$TD@H@@2HA" = comdat any

@"?Total@?$TD@H@@2HA" = linkonce_odr dso_local global i32 zeroinitializer, comdat, align 4

$"?Count@D@@2HA" = comdat any

@"?Count@D@@2HA" = linkonce_odr dso_local global i32 zeroinitializer, comdat, align 4

