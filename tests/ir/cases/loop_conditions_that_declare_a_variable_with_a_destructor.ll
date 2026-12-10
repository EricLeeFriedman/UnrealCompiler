target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g_ended@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  %v25 = alloca [16 x i8], align 8
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  %v28 = alloca [16 x i8], align 8
  store i32 0, ptr %v22, align 4
  store i32 3, ptr %v23, align 4
  store i32 0, ptr %v24, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v23, align 4
  %t1 = call ptr @"??0Cursor@@QEAA@HPEAH@Z"(ptr %v25, i32 %t0, ptr %v22)
  %t2 = call zeroext i1 @"??BCursor@@QEBA_NXZ"(ptr %v25)
  br i1 %t2, label %L2, label %L4
L4:
  call void @"??1Cursor@@QEAA@XZ"(ptr %v25)
  br label %L3
L2:
  %t3 = load i32, ptr %v23, align 4
  %t4 = add nsw i32 %t3, -1
  store i32 %t4, ptr %v23, align 4
  %t5 = load i32, ptr %v23, align 4
  %t6 = icmp eq i32 %t5, 1
  br i1 %t6, label %L5, label %L6
L5:
  call void @"??1Cursor@@QEAA@XZ"(ptr %v25)
  br label %L1
L6:
  %t7 = load i32, ptr %v25, align 4
  %t8 = load i32, ptr %v24, align 4
  %t9 = add nsw i32 %t8, %t7
  store i32 %t9, ptr %v24, align 4
  call void @"??1Cursor@@QEAA@XZ"(ptr %v25)
  br label %L1
L3:
  store i32 0, ptr %v26, align 4
  store i32 4, ptr %v27, align 4
  br label %L7
L7:
  %t10 = load i32, ptr %v27, align 4
  %t11 = call ptr @"??0Cursor@@QEAA@HPEAH@Z"(ptr %v28, i32 %t10, ptr %v22)
  %t12 = call zeroext i1 @"??BCursor@@QEBA_NXZ"(ptr %v28)
  br i1 %t12, label %L8, label %L11
L11:
  call void @"??1Cursor@@QEAA@XZ"(ptr %v28)
  br label %L10
L8:
  %t13 = load i32, ptr %v27, align 4
  %t14 = icmp eq i32 %t13, 2
  br i1 %t14, label %L12, label %L13
L12:
  br label %L9
L13:
  %t15 = load i32, ptr %v27, align 4
  %t16 = icmp eq i32 %t15, 1
  br i1 %t16, label %L14, label %L15
L14:
  call void @"??1Cursor@@QEAA@XZ"(ptr %v28)
  br label %L10
L15:
  %t17 = load i32, ptr %v28, align 4
  %t18 = mul nsw i32 %t17, 10
  %t19 = load i32, ptr %v26, align 4
  %t20 = add nsw i32 %t19, %t18
  store i32 %t20, ptr %v26, align 4
  br label %L9
L9:
  %t21 = load i32, ptr %v27, align 4
  %t22 = add nsw i32 %t21, -1
  store i32 %t22, ptr %v27, align 4
  call void @"??1Cursor@@QEAA@XZ"(ptr %v28)
  br label %L7
L10:
  %t23 = load i32, ptr %v24, align 4
  %t24 = load i32, ptr %v26, align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = add nsw i32 %t23, %t25
  %t27 = load i32, ptr %v22, align 4
  %t28 = mul nsw i32 %t27, 1000
  %t29 = add nsw i32 %t26, %t28
  %t30 = load i32, ptr @"?g_ended@@3HA", align 4
  %t31 = mul nsw i32 %t30, 100000
  %t32 = add nsw i32 %t29, %t31
  ret i32 %t32
}

define linkonce_odr dso_local ptr @"??0Cursor@@QEAA@HPEAH@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca i32, align 4
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v16, align 4
  store ptr %a1, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v16, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load ptr, ptr %v17, align 8
  store ptr %t4, ptr %t3, align 8
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Cursor@@QEAA@HPEAH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BCursor@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp sgt i32 %t1, 0
  ret i1 %t2
}

$"??BCursor@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local void @"??1Cursor@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?g_ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?g_ended@@3HA", align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr %t4, align 4
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Cursor@@QEAA@XZ" = comdat any

