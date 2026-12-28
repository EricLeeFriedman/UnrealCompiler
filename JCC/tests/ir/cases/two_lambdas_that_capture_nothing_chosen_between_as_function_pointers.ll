target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v18 = alloca i32, align 4
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  %t0 = load i32, ptr %v22, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define internal zeroext i1 @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v26 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = call zeroext i1 @"?Flag@O@@QEBA_NXZ"(ptr %t0)
  ret i1 %t1
}

define internal zeroext i1 @"lambda.5"(ptr %closure, ptr %a0) {
L0:
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 0
  ret i1 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v16 = alloca i8, align 1
  %v17 = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %v28 = alloca [4 x i8], align 4
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v16, align 1
  %t1 = load i8, ptr %v16, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ @"lambda.0.invoke", %L1 ], [ @"lambda.1.invoke", %L2 ]
  store ptr %t3, ptr %v17, align 8
  %t4 = load i8, ptr %v16, align 1
  %t5 = trunc i8 %t4 to i1
  %t6 = xor i1 %t5, true
  br i1 %t6, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t7 = phi ptr [ @"lambda.2.invoke", %L4 ], [ @"lambda.3.invoke", %L5 ]
  store ptr %t7, ptr %v20, align 8
  %t8 = load ptr, ptr %v17, align 8
  store ptr %t8, ptr %v24, align 8
  %t9 = load i8, ptr %v16, align 1
  %t10 = trunc i8 %t9 to i1
  br i1 %t10, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t11 = phi ptr [ @"lambda.4.invoke", %L7 ], [ @"lambda.5.invoke", %L8 ]
  store ptr %t11, ptr %v25, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 4, i1 false)
  store i32 3, ptr %v28, align 4
  %t12 = load ptr, ptr %v25, align 8
  %t13 = call zeroext i1 %t12(ptr %v28)
  %t14 = zext i1 %t13 to i32
  %t15 = mul nsw i32 %t14, 1000
  %t16 = load ptr, ptr %v17, align 8
  %t17 = call i32 %t16(i32 1)
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t15, %t18
  %t20 = load ptr, ptr %v20, align 8
  %t21 = call i32 %t20(i32 2)
  %t22 = mul nsw i32 %t21, 10
  %t23 = add nsw i32 %t19, %t22
  %t24 = load ptr, ptr %v24, align 8
  %t25 = call i32 %t24(i32 0)
  %t26 = add nsw i32 %t23, %t25
  ret i32 %t26
}

define linkonce_odr dso_local zeroext i1 @"?Flag@O@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp sgt i32 %t1, 2
  ret i1 %t2
}

$"?Flag@O@@QEBA_NXZ" = comdat any

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.2.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.2"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.3.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.3"(ptr null, i32 %a0)
  ret i32 %r
}

define internal zeroext i1 @"lambda.4.invoke"(ptr %a0) {
L0:
  %r = call zeroext i1 @"lambda.4"(ptr null, ptr %a0)
  ret i1 %r
}

define internal zeroext i1 @"lambda.5.invoke"(ptr %a0) {
L0:
  %r = call zeroext i1 @"lambda.5"(ptr null, ptr %a0)
  ret i1 %r
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

