target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v19 = alloca i32, align 4
  %v20 = alloca [4 x i8], align 4
  %v21 = alloca [4 x i8], align 4
  store i32 0, ptr %v19, align 4
  %t0 = call ptr @"??0Counted@@QEAA@XZ"(ptr %v20)
  %t1 = call ptr @"??0Counted@@QEAA@XZ"(ptr %v21)
  %t2 = load i32, ptr @"?Count@Counted@@2HA", align 4
  store i32 %t2, ptr %v19, align 4
  call void @"??1Counted@@QEAA@XZ"(ptr %v21)
  call void @"??1Counted@@QEAA@XZ"(ptr %v20)
  %t3 = load i32, ptr %v19, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr @"?Count@Counted@@2HA", align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr @"?Name@Counted@@2PEBDEB", align 8
  %t8 = icmp eq ptr %t7, null
  br i1 %t8, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t9 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t10 = add nsw i32 %t6, %t9
  ret i32 %t10
}

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  %t2 = load i32, ptr @"?Count@Counted@@2HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?Count@Counted@@2HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Counted@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?Count@Counted@@2HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?Count@Counted@@2HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counted@@QEAA@XZ" = comdat any

$"?Count@Counted@@2HA" = comdat any

@"?Count@Counted@@2HA" = linkonce_odr dso_local global i32 zeroinitializer, comdat, align 4

$"?Name@Counted@@2PEBDEB" = comdat any

@"?Name@Counted@@2PEBDEB" = linkonce_odr dso_local global ptr zeroinitializer, comdat, align 8

