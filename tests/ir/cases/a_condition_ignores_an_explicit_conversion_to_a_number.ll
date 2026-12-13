target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [4 x i8], align 4
  %v26 = alloca [8 x i8], align 8
  %v27 = alloca [8 x i8], align 8
  %v28 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 4, i1 false)
  store i32 3, ptr %v25, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v26, i8 0, i64 8, i1 false)
  store ptr %v25, ptr %v26, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v27, i8 0, i64 8, i1 false)
  store ptr null, ptr %v27, align 8
  store i32 0, ptr %v28, align 4
  %t0 = call ptr @"??B?$NP@UU@@@@QEBAPEAUU@@XZ"(ptr %v26)
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v28, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v28, align 4
  br label %L2
L2:
  %t4 = call ptr @"??B?$NP@UU@@@@QEBAPEAUU@@XZ"(ptr %v27)
  %t5 = icmp ne ptr %t4, null
  %t6 = xor i1 %t5, true
  br i1 %t6, label %L3, label %L4
L3:
  %t7 = load i32, ptr %v28, align 4
  %t8 = add nsw i32 %t7, 10
  store i32 %t8, ptr %v28, align 4
  br label %L4
L4:
  %t9 = call ptr @"??B?$NP@UU@@@@QEBAPEAUU@@XZ"(ptr %v26)
  %t10 = icmp ne ptr %t9, null
  br i1 %t10, label %L5, label %L6
L5:
  %t11 = call ptr @"??C?$NP@UU@@@@QEBAPEAUU@@XZ"(ptr %v26)
  %t12 = call zeroext i1 @"?In@U@@QEBA_NXZ"(ptr %t11)
  br label %L7
L6:
  br label %L7
L7:
  %t13 = phi i1 [ %t12, %L5 ], [ false, %L6 ]
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 100
  %t16 = load i32, ptr %v28, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v28, align 4
  %t18 = call ptr @"??B?$NP@UU@@@@QEBAPEAUU@@XZ"(ptr %v27)
  %t19 = icmp ne ptr %t18, null
  br i1 %t19, label %L8, label %L9
L8:
  %t20 = call ptr @"??C?$NP@UU@@@@QEBAPEAUU@@XZ"(ptr %v27)
  %t21 = call zeroext i1 @"?In@U@@QEBA_NXZ"(ptr %t20)
  br label %L9
L9:
  %t22 = phi i1 [ false, %L7 ], [ %t21, %L8 ]
  br i1 %t22, label %L10, label %L11
L10:
  br label %L12
L11:
  br label %L12
L12:
  %t23 = phi i32 [ 1000, %L10 ], [ 0, %L11 ]
  %t24 = load i32, ptr %v28, align 4
  %t25 = add nsw i32 %t24, %t23
  store i32 %t25, ptr %v28, align 4
  %t26 = load i32, ptr %v28, align 4
  ret i32 %t26
}

define linkonce_odr dso_local ptr @"??B?$NP@UU@@@@QEBAPEAUU@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??B?$NP@UU@@@@QEBAPEAUU@@XZ" = comdat any

define linkonce_odr dso_local ptr @"??C?$NP@UU@@@@QEBAPEAUU@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"??C?$NP@UU@@@@QEBAPEAUU@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?In@U@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp sgt i32 %t1, 0
  ret i1 %t2
}

$"?In@U@@QEBA_NXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

