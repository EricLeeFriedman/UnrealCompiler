target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca i32, align 4
  %v27 = alloca [16 x i8], align 8
  %v28 = alloca [8 x i8], align 8
  %v29 = alloca [8 x i8], align 8
  %v30 = alloca i32, align 4
  %v31 = alloca i32, align 4
  %v32 = alloca ptr, align 8
  %v33 = alloca i32, align 4
  store i32 5, ptr %v26, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v27, i8 0, i64 16, i1 false)
  store ptr %v26, ptr %v27, align 8
  %t0 = getelementptr inbounds i8, ptr %v27, i64 8
  store i32 7, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v28, i8 0, i64 8, i1 false)
  store ptr %v27, ptr %v28, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v29, i8 0, i64 8, i1 false)
  store ptr null, ptr %v29, align 8
  %t1 = call ptr @"??B?$H@UD@@@@QEAAPEAUD@@XZ"(ptr %v28)
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??C?$H@UD@@@@QEAAPEAUD@@XZ"(ptr %v28)
  %t4 = load ptr, ptr %t3, align 8
  %t5 = icmp ne ptr %t4, null
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  %t7 = call ptr @"??C?$H@UD@@@@QEAAPEAUD@@XZ"(ptr %v28)
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load i32, ptr %t8, align 4
  br label %L5
L4:
  br label %L5
L5:
  %t10 = phi i32 [ %t9, %L3 ], [ 1, %L4 ]
  store i32 %t10, ptr %v30, align 4
  %t11 = call ptr @"??B?$H@UD@@@@QEAAPEAUD@@XZ"(ptr %v29)
  %t12 = icmp ne ptr %t11, null
  br i1 %t12, label %L6, label %L7
L6:
  %t13 = call ptr @"??C?$H@UD@@@@QEAAPEAUD@@XZ"(ptr %v29)
  %t14 = load ptr, ptr %t13, align 8
  %t15 = icmp ne ptr %t14, null
  br label %L7
L7:
  %t16 = phi i1 [ false, %L5 ], [ %t15, %L6 ]
  br i1 %t16, label %L8, label %L9
L8:
  %t17 = call ptr @"??C?$H@UD@@@@QEAAPEAUD@@XZ"(ptr %v29)
  %t18 = getelementptr inbounds i8, ptr %t17, i64 8
  %t19 = load i32, ptr %t18, align 4
  br label %L10
L9:
  br label %L10
L10:
  %t20 = phi i32 [ %t19, %L8 ], [ 2, %L9 ]
  store i32 %t20, ptr %v31, align 4
  store ptr %v28, ptr %v32, align 8
  %t21 = load ptr, ptr %v32, align 8
  %t22 = call ptr @"??B?$H@UD@@@@QEBAPEBUD@@XZ"(ptr %t21)
  %t23 = icmp ne ptr %t22, null
  br i1 %t23, label %L11, label %L12
L11:
  br label %L13
L12:
  br label %L13
L13:
  %t24 = phi i32 [ 10, %L11 ], [ 20, %L12 ]
  store i32 %t24, ptr %v33, align 4
  %t25 = load i32, ptr %v30, align 4
  %t26 = load i32, ptr %v31, align 4
  %t27 = mul nsw i32 %t26, 10
  %t28 = add nsw i32 %t25, %t27
  %t29 = load i32, ptr %v33, align 4
  %t30 = mul nsw i32 %t29, 100
  %t31 = add nsw i32 %t28, %t30
  ret i32 %t31
}

define linkonce_odr dso_local ptr @"??B?$H@UD@@@@QEAAPEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$H@UD@@@@QEAAPEAUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??C?$H@UD@@@@QEAAPEAUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??C?$H@UD@@@@QEAAPEAUD@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??B?$H@UD@@@@QEBAPEBUD@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$H@UD@@@@QEBAPEBUD@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

