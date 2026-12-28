target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@@3HA" = dso_local global i32 0, align 4

@"?d0@@3UD@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %v31 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  %v33 = alloca [1 x i8], align 1
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store i32 7, ptr @"?d0@@3UD@@A", align 4
  call void @"??BL3@@QEBA?AUD@@XZ"(ptr %v31, ptr sret([4 x i8]) align 4 %m0)
  store ptr %m0, ptr %v34, align 8
  %t0 = call ptr @"??BL6@@QEBA$$QEAUD@@XZ"(ptr %v32)
  store ptr %t0, ptr %v35, align 8
  %t1 = call ptr @"??BL7@@QEBA$$QEAUD@@XZ"(ptr %v33)
  store ptr %t1, ptr %v36, align 8
  call void @"??BL3@@QEBA?AUD@@XZ"(ptr %v31, ptr sret([4 x i8]) align 4 %m1)
  store ptr %m1, ptr %v37, align 8
  %t2 = call ptr @"??BL6@@QEBA$$QEAUD@@XZ"(ptr %v32)
  store ptr %t2, ptr %v38, align 8
  call void @"??BL3@@QEBA?AUD@@XZ"(ptr %v31, ptr sret([4 x i8]) align 4 %m2)
  store ptr %m2, ptr %v39, align 8
  call void @"??BL3@@QEBA?AUD@@XZ"(ptr %v31, ptr sret([4 x i8]) align 4 %m3)
  store ptr %m3, ptr %v40, align 8
  %t3 = load i32, ptr @"?log@@3HA", align 4
  %t4 = icmp eq i32 %t3, 1351311
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v34, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp eq i32 %t6, 4
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  br i1 %t8, label %L3, label %L4
L3:
  %t9 = load ptr, ptr %v35, align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp eq i32 %t10, 7
  br label %L4
L4:
  %t12 = phi i1 [ false, %L2 ], [ %t11, %L3 ]
  br i1 %t12, label %L5, label %L6
L5:
  %t13 = load ptr, ptr %v36, align 8
  %t14 = load i32, ptr %t13, align 4
  %t15 = icmp eq i32 %t14, 7
  br label %L6
L6:
  %t16 = phi i1 [ false, %L4 ], [ %t15, %L5 ]
  br i1 %t16, label %L7, label %L8
L7:
  %t17 = load ptr, ptr %v37, align 8
  %t18 = load i32, ptr %t17, align 4
  %t19 = icmp eq i32 %t18, 4
  br label %L8
L8:
  %t20 = phi i1 [ false, %L6 ], [ %t19, %L7 ]
  br i1 %t20, label %L9, label %L10
L9:
  %t21 = load ptr, ptr %v38, align 8
  %t22 = icmp eq ptr %t21, @"?d0@@3UD@@A"
  br label %L10
L10:
  %t23 = phi i1 [ false, %L8 ], [ %t22, %L9 ]
  br i1 %t23, label %L11, label %L12
L11:
  %t24 = load ptr, ptr %v35, align 8
  %t25 = icmp eq ptr %t24, @"?d0@@3UD@@A"
  br label %L12
L12:
  %t26 = phi i1 [ false, %L10 ], [ %t25, %L11 ]
  br i1 %t26, label %L13, label %L14
L13:
  %t27 = load ptr, ptr %v39, align 8
  %t28 = load i32, ptr %t27, align 4
  %t29 = icmp eq i32 %t28, 4
  br label %L14
L14:
  %t30 = phi i1 [ false, %L12 ], [ %t29, %L13 ]
  br i1 %t30, label %L15, label %L16
L15:
  br label %L17
L16:
  br label %L17
L17:
  %t31 = phi i32 [ 0, %L15 ], [ 1, %L16 ]
  ret i32 %t31
}

define linkonce_odr dso_local void @"??BL3@@QEBA?AUD@@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?log@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  store i32 4, ptr %ret, align 4
  ret void
}

$"??BL3@@QEBA?AUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BL6@@QEBA$$QEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 3
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret ptr @"?d0@@3UD@@A"
}

$"??BL6@@QEBA$$QEAUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??BL7@@QEBA$$QEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = add nsw i32 %t1, 5
  store i32 %t2, ptr @"?log@@3HA", align 4
  ret ptr @"?d0@@3UD@@A"
}

$"??BL7@@QEBA$$QEAUD@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

