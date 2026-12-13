target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v31 = alloca i32, align 4
  %v32 = alloca [16 x i8], align 8
  %v33 = alloca [16 x i8], align 8
  store i32 0, ptr %v31, align 4
  %t0 = getelementptr inbounds i8, ptr %v32, i64 4
  store i32 5, ptr %v32, align 4
  %t1 = getelementptr inbounds i8, ptr %v32, i64 4
  %t2 = zext i1 true to i8
  store i8 %t2, ptr %t1, align 1
  %t3 = getelementptr inbounds i8, ptr %v32, i64 8
  store ptr %v31, ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %v33, i64 4
  store i32 1, ptr %v33, align 4
  %t5 = getelementptr inbounds i8, ptr %v33, i64 4
  %t6 = zext i1 true to i8
  store i8 %t6, ptr %t5, align 1
  %t7 = getelementptr inbounds i8, ptr %v33, i64 8
  store ptr null, ptr %t7, align 8
  %t8 = call zeroext i1 @"?Cur@?$It@H@@QEBA_NXZ"(ptr %v32)
  br i1 %t8, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t9 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t10 = call zeroext i1 @"?Cur@?$It@H@@QEBA_NXZ"(ptr %v33)
  br i1 %t10, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t11 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?Sum@?$It@H@@QEBAHXZ"(ptr %v32)
  %t14 = mul nsw i32 %t13, 100
  %t15 = add nsw i32 %t12, %t14
  ret i32 %t15
}

define linkonce_odr dso_local zeroext i1 @"?Cur@?$It@H@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call zeroext i1 @"??B?$It@H@@QEBA_NXZ"(ptr %t0)
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call ptr @"??D?$It@H@@QEBAAEBUH@@XZ"(ptr %t2)
  %t4 = call zeroext i1 @"?LightWeightDisabled@H@@QEBA_NXZ"(ptr %t3)
  br label %L2
L2:
  %t5 = phi i1 [ false, %L0 ], [ %t4, %L1 ]
  ret i1 %t5
}

$"?Cur@?$It@H@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"?Sum@?$It@H@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call i32 @"??BB@@QEBAHXZ"(ptr %t0)
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = call i32 @"??B?$It@H@@QEBAJXZ"(ptr %t2)
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

$"?Sum@?$It@H@@QEBAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??B?$It@H@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = icmp ne ptr %t2, null
  ret i1 %t3
}

$"??B?$It@H@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local ptr @"??D?$It@H@@QEBAAEBUH@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  ret ptr %t1
}

$"??D?$It@H@@QEBAAEBUH@@XZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"?LightWeightDisabled@H@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  ret i1 %t2
}

$"?LightWeightDisabled@H@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??BB@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

$"??BB@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??B?$It@H@@QEBAJXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 9
}

$"??B?$It@H@@QEBAJXZ" = comdat any

