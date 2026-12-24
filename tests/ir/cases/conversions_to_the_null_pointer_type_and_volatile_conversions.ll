target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?hits@n0@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v71 = alloca i32, align 4
  store i32 7, ptr %v71, align 4
  %t0 = call i32 @"?t1@n0@@YAHXZ"()
  %t1 = load i32, ptr %v71, align 4
  %t2 = call i32 @"?add@@YAIIH@Z"(i32 %t1, i32 %t0)
  store i32 %t2, ptr %v71, align 4
  %t3 = call i32 @"?t2@n0@@YAHXZ"()
  %t4 = load i32, ptr %v71, align 4
  %t5 = call i32 @"?add@@YAIIH@Z"(i32 %t4, i32 %t3)
  store i32 %t5, ptr %v71, align 4
  %t6 = call i32 @"?t3@n0@@YAHXZ"()
  %t7 = load i32, ptr %v71, align 4
  %t8 = call i32 @"?add@@YAIIH@Z"(i32 %t7, i32 %t6)
  store i32 %t8, ptr %v71, align 4
  %t9 = call i32 @"?t4@n0@@YAHXZ"()
  %t10 = load i32, ptr %v71, align 4
  %t11 = call i32 @"?add@@YAIIH@Z"(i32 %t10, i32 %t9)
  store i32 %t11, ptr %v71, align 4
  %t12 = call i32 @"?t5@n0@@YAHXZ"()
  %t13 = load i32, ptr %v71, align 4
  %t14 = call i32 @"?add@@YAIIH@Z"(i32 %t13, i32 %t12)
  store i32 %t14, ptr %v71, align 4
  %t15 = call i32 @"?t6@n0@@YAHXZ"()
  %t16 = load i32, ptr %v71, align 4
  %t17 = call i32 @"?add@@YAIIH@Z"(i32 %t16, i32 %t15)
  store i32 %t17, ptr %v71, align 4
  %t18 = load i32, ptr %v71, align 4
  %t19 = and i32 %t18, 2147483647
  ret i32 %t19
}

define internal i32 @"?t1@n0@@YAHXZ"() {
L0:
  %v21 = alloca [4 x i8], align 4
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  %v24 = alloca i8, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 4, i1 false)
  store i32 1, ptr %v21, align 4
  %t0 = call ptr @"??BN@n0@@QEBAPEAHXZ"(ptr %v21)
  %t1 = icmp ne ptr %t0, null
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi i32 [ 1, %L1 ], [ 2, %L2 ]
  store i32 %t3, ptr %v22, align 4
  %t4 = call ptr @"??BN@n0@@QEBAPEAHXZ"(ptr %v21)
  %t5 = icmp ne ptr %t4, null
  br i1 %t5, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t6 = phi i32 [ 3, %L4 ], [ 4, %L5 ]
  store i32 %t6, ptr %v23, align 4
  %t7 = call ptr @"??BN@n0@@QEBAPEAHXZ"(ptr %v21)
  %t8 = icmp ne ptr %t7, null
  br i1 %t8, label %L7, label %L8
L7:
  %t9 = load i32, ptr %v22, align 4
  %t10 = icmp ne i32 %t9, 0
  br label %L8
L8:
  %t11 = phi i1 [ false, %L6 ], [ %t10, %L7 ]
  %t12 = zext i1 %t11 to i8
  store i8 %t12, ptr %v24, align 1
  %t13 = call i32 @"?took@n0@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 100
  %t15 = load i32, ptr %v22, align 4
  %t16 = mul nsw i32 %t15, 10
  %t17 = add nsw i32 %t14, %t16
  %t18 = load i32, ptr %v23, align 4
  %t19 = add nsw i32 %t17, %t18
  %t20 = load i8, ptr %v24, align 1
  %t21 = trunc i8 %t20 to i1
  %t22 = zext i1 %t21 to i32
  %t23 = add nsw i32 %t19, %t22
  ret i32 %t23
}

define internal i32 @"?add@@YAIIH@Z"(i32 %a0, i32 %a1) {
L0:
  %v67 = alloca i32, align 4
  %v68 = alloca i32, align 4
  store i32 %a0, ptr %v67, align 4
  store i32 %a1, ptr %v68, align 4
  %t0 = load i32, ptr %v67, align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v68, align 4
  %t3 = add i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"?t2@n0@@YAHXZ"() {
L0:
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca i8, align 1
  %v28 = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 4, i1 false)
  store i32 1, ptr %v26, align 4
  %t0 = call i32 @"?took@n0@@YAHXZ"()
  %t1 = icmp eq i32 %t0, 0
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr %v27, align 1
  store ptr %v26, ptr %v28, align 8
  %t3 = load i8, ptr %v27, align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = call ptr @"??BN@n0@@QEBA$$TXZ"(ptr %v26)
  br label %L3
L2:
  %t6 = load ptr, ptr %v28, align 8
  br label %L3
L3:
  %t7 = phi ptr [ %t5, %L1 ], [ %t6, %L2 ]
  store ptr %t7, ptr %v29, align 8
  %t8 = load i8, ptr %v27, align 1
  %t9 = trunc i8 %t8 to i1
  br i1 %t9, label %L4, label %L5
L4:
  %t10 = load ptr, ptr %v28, align 8
  br label %L6
L5:
  %t11 = call ptr @"??BN@n0@@QEBA$$TXZ"(ptr %v26)
  br label %L6
L6:
  %t12 = phi ptr [ %t10, %L4 ], [ %t11, %L5 ]
  store ptr %t12, ptr %v30, align 8
  %t13 = call i32 @"?took@n0@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 10
  %t15 = load ptr, ptr %v29, align 8
  %t16 = icmp eq ptr %t15, null
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t14, %t17
  %t19 = load ptr, ptr %v30, align 8
  %t20 = load ptr, ptr %v28, align 8
  %t21 = icmp eq ptr %t19, %t20
  %t22 = zext i1 %t21 to i32
  %t23 = add nsw i32 %t18, %t22
  ret i32 %t23
}

define internal i32 @"?t3@n0@@YAHXZ"() {
L0:
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca i8, align 1
  %v36 = alloca i32, align 4
  %v37 = alloca i8, align 1
  %v38 = alloca i8, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  store i32 1, ptr %v32, align 4
  store ptr %v32, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  store ptr %t0, ptr %v34, align 8
  %t1 = call ptr @"??BN@n0@@QEBA$$TXZ"(ptr %v32)
  %t2 = icmp eq ptr %t1, null
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr %v35, align 1
  %t4 = call i32 @"?took@n0@@YAHXZ"()
  store i32 %t4, ptr %v36, align 4
  %t5 = call ptr @"??BN@n0@@QEBA$$TXZ"(ptr %v32)
  %t6 = load ptr, ptr %v34, align 8
  %t7 = icmp eq ptr %t5, %t6
  %t8 = zext i1 %t7 to i8
  store i8 %t8, ptr %v37, align 1
  %t9 = load i32, ptr %v36, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = call i32 @"?took@n0@@YAHXZ"()
  %t12 = add nsw i32 %t10, %t11
  store i32 %t12, ptr %v36, align 4
  %t13 = call ptr @"??BN@n0@@QEBAPEAHXZ"(ptr %v32)
  %t14 = load ptr, ptr %v33, align 8
  %t15 = icmp eq ptr %t13, %t14
  %t16 = zext i1 %t15 to i8
  store i8 %t16, ptr %v38, align 1
  %t17 = load i32, ptr %v36, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = call i32 @"?took@n0@@YAHXZ"()
  %t20 = add nsw i32 %t18, %t19
  store i32 %t20, ptr %v36, align 4
  %t21 = load i32, ptr %v36, align 4
  %t22 = mul nsw i32 %t21, 8
  %t23 = load i8, ptr %v35, align 1
  %t24 = trunc i8 %t23 to i1
  %t25 = zext i1 %t24 to i32
  %t26 = mul nsw i32 %t25, 4
  %t27 = add nsw i32 %t22, %t26
  %t28 = load i8, ptr %v37, align 1
  %t29 = trunc i8 %t28 to i1
  %t30 = zext i1 %t29 to i32
  %t31 = mul nsw i32 %t30, 2
  %t32 = add nsw i32 %t27, %t31
  %t33 = load i8, ptr %v38, align 1
  %t34 = trunc i8 %t33 to i1
  %t35 = zext i1 %t34 to i32
  %t36 = add nsw i32 %t32, %t35
  ret i32 %t36
}

define internal i32 @"?t4@n0@@YAHXZ"() {
L0:
  %v45 = alloca [4 x i8], align 4
  %v46 = alloca i8, align 1
  %v47 = alloca i32, align 4
  %v48 = alloca i8, align 1
  %v49 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v45, i8 0, i64 4, i1 false)
  store i32 3, ptr %v45, align 4
  %t0 = call ptr @"??BV@n0@@QEDAPEAHXZ"(ptr %v45)
  %t1 = icmp eq ptr %t0, %v45
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr %v46, align 1
  %t3 = call i32 @"?took@n0@@YAHXZ"()
  store i32 %t3, ptr %v47, align 4
  %t4 = call ptr @"??BV@n0@@QEDAPEAHXZ"(ptr %v45)
  %t5 = icmp ne ptr %t4, null
  %t6 = zext i1 %t5 to i8
  store i8 %t6, ptr %v48, align 1
  %t7 = load i32, ptr %v47, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = call i32 @"?took@n0@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  store i32 %t10, ptr %v47, align 4
  %t11 = call i32 @"??BV@n0@@QECAHXZ"(ptr %v45)
  %t12 = add nsw i32 %t11, 4
  store i32 %t12, ptr %v49, align 4
  %t13 = load i32, ptr %v47, align 4
  %t14 = mul nsw i32 %t13, 100
  %t15 = call i32 @"?took@n0@@YAHXZ"()
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v47, align 4
  %t17 = load i32, ptr %v47, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = load i8, ptr %v46, align 1
  %t20 = trunc i8 %t19 to i1
  %t21 = zext i1 %t20 to i32
  %t22 = mul nsw i32 %t21, 10
  %t23 = add nsw i32 %t18, %t22
  %t24 = load i8, ptr %v48, align 1
  %t25 = trunc i8 %t24 to i1
  %t26 = zext i1 %t25 to i32
  %t27 = add nsw i32 %t23, %t26
  %t28 = load i32, ptr %v49, align 4
  %t29 = add nsw i32 %t27, %t28
  ret i32 %t29
}

define internal i32 @"?t5@n0@@YAHXZ"() {
L0:
  %v51 = alloca [4 x i8], align 4
  %v52 = alloca i8, align 1
  %v53 = alloca i8, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v51, i8 0, i64 4, i1 false)
  store i32 0, ptr %v51, align 4
  %t0 = call ptr @"??BV@n0@@QEDAPEAHXZ"(ptr %v51)
  %t1 = icmp eq ptr %t0, %v51
  %t2 = zext i1 %t1 to i8
  store i8 %t2, ptr %v52, align 1
  %t3 = call i32 @"??BV@n0@@QECAHXZ"(ptr %v51)
  %t4 = icmp ne i32 %t3, 0
  %t5 = xor i1 %t4, true
  %t6 = zext i1 %t5 to i8
  store i8 %t6, ptr %v53, align 1
  %t7 = call i32 @"?took@n0@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 10
  %t9 = load i8, ptr %v52, align 1
  %t10 = trunc i8 %t9 to i1
  %t11 = zext i1 %t10 to i32
  %t12 = add nsw i32 %t8, %t11
  %t13 = load i8, ptr %v53, align 1
  %t14 = trunc i8 %t13 to i1
  %t15 = zext i1 %t14 to i32
  %t16 = add nsw i32 %t12, %t15
  ret i32 %t16
}

define internal i32 @"?t6@n0@@YAHXZ"() {
L0:
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 8
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = zext i1 true to i32
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t4, %t6
  %t8 = zext i1 true to i32
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??BN@n0@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?hits@n0@@3HA", align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr @"?hits@n0@@3HA", align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??BN@n0@@QEBAPEAHXZ" = comdat any

define internal i32 @"?took@n0@@YAHXZ"() {
L0:
  %v19 = alloca i32, align 4
  %t0 = load i32, ptr @"?hits@n0@@3HA", align 4
  store i32 %t0, ptr %v19, align 4
  store i32 0, ptr @"?hits@n0@@3HA", align 4
  %t1 = load i32, ptr %v19, align 4
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??BN@n0@@QEBA$$TXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?hits@n0@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?hits@n0@@3HA", align 4
  ret ptr null
}

$"??BN@n0@@QEBA$$TXZ" = comdat any

define linkonce_odr dso_local ptr @"??BV@n0@@QEDAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?hits@n0@@3HA", align 4
  %t1 = add nsw i32 %t0, 10
  store i32 %t1, ptr @"?hits@n0@@3HA", align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??BV@n0@@QEDAPEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BV@n0@@QECAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?hits@n0@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?hits@n0@@3HA", align 4
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  ret i32 %t3
}

$"??BV@n0@@QECAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

