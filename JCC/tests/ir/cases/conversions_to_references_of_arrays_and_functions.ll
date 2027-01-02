target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?arr@@3PAHA" = dso_local global [3 x i32] [i32 4, i32 5, i32 6], align 4

define dso_local i32 @"?fi@@YAHH@Z"(i32 %a0) {
L0:
  %v12 = alloca i32, align 4
  store i32 %a0, ptr %v12, align 4
  %t0 = load i32, ptr %v12, align 4
  ret i32 %t0
}

define dso_local i32 @"?c_1@@YAHXZ"() {
L0:
  %v22 = alloca [1 x i8], align 1
  %v24 = alloca ptr, align 8
  %t0 = call ptr @"??BA@@QEAAA6AHH@ZXZ"(ptr %v22)
  store ptr %t0, ptr %v24, align 8
  %t1 = load ptr, ptr %v24, align 8
  %t2 = call i32 %t1(i32 3)
  ret i32 %t2
}

define dso_local i32 @"?c_2@@YAHXZ"() {
L0:
  %v26 = alloca [1 x i8], align 1
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %t0 = call ptr @"??BA@@QEAAAEAY02HXZ"(ptr %v26)
  store ptr %t0, ptr %v27, align 8
  %t1 = call ptr @"??BA@@QEAAAEAY02HXZ"(ptr %v26)
  store ptr %t1, ptr %v28, align 8
  %t2 = load ptr, ptr %v27, align 8
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = load ptr, ptr %v28, align 8
  %t8 = sext i32 2 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %t7, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t6, %t11
  ret i32 %t12
}

define dso_local i32 @"?c_3@@YAHXZ"() {
L0:
  %v37 = alloca [8 x i8], align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  store ptr @"??_7S@@6B@", ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = getelementptr inbounds ptr, ptr %t0, i64 0
  %t2 = load ptr, ptr %t1, align 8
  %t3 = call ptr %t2(ptr %v37)
  store ptr %t3, ptr %v39, align 8
  %t4 = load ptr, ptr %v37, align 8
  %t5 = getelementptr inbounds ptr, ptr %t4, i64 1
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call ptr %t6(ptr %v37)
  store ptr %t7, ptr %v40, align 8
  %t8 = load ptr, ptr %v39, align 8
  %t9 = call i32 %t8(i32 3)
  %t10 = load ptr, ptr %v40, align 8
  %t11 = sext i32 2 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t9, %t14
  ret i32 %t15
}

define dso_local i32 @"?c_4@@YAHXZ"() {
L0:
  %v47 = alloca [1 x i8], align 1
  %v48 = alloca ptr, align 8
  %t0 = call ptr @"??BT1@@QEBAAEAY02$$CBHXZ"(ptr %v47)
  store ptr %t0, ptr %v48, align 8
  %t1 = load ptr, ptr %v48, align 8
  %t2 = sext i32 2 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t1, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  %t6 = call zeroext i1 @"??BT1@@QEBA_NXZ"(ptr %v47)
  br i1 %t6, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

define dso_local i32 @"?f4@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?f5@@YAHPEBH@Z"(ptr %a0) {
L0:
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?c_5@@YAHXZ"() {
L0:
  %v57 = alloca [4 x i8], align 4
  %t0 = call ptr @"??BA@@QEAAAEAY02HXZ"(ptr %v57)
  %t1 = call i32 @"?f4@@YAHPEAH@Z"(ptr %t0)
  %t2 = mul nsw i32 %t1, 10
  %t3 = call ptr @"??BA@@QEAAAEAY02HXZ"(ptr %v57)
  %t4 = call i32 @"?f5@@YAHPEBH@Z"(ptr %t3)
  %t5 = add nsw i32 %t2, %t4
  ret i32 %t5
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v59 = alloca i32, align 4
  store i32 0, ptr %v59, align 4
  %t0 = load i32, ptr %v59, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?c_1@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v59, align 4
  %t4 = load i32, ptr %v59, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?c_2@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v59, align 4
  %t8 = load i32, ptr %v59, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?c_3@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v59, align 4
  %t12 = load i32, ptr %v59, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?c_4@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v59, align 4
  %t16 = load i32, ptr %v59, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?c_5@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v59, align 4
  %t20 = load i32, ptr %v59, align 4
  %t21 = and i32 %t20, 2147483647
  ret i32 %t21
}

define linkonce_odr dso_local ptr @"??BA@@QEAAA6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?fi@@YAHH@Z"
}

$"??BA@@QEAAA6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BA@@QEAAAEAY02HXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?arr@@3PAHA"
}

$"??BA@@QEAAAEAY02HXZ" = comdat any

define linkonce_odr dso_local ptr @"??BT1@@QEBAAEAY02$$CBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?arr@@3PAHA"
}

$"??BT1@@QEBAAEAY02$$CBHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BT1@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??BT1@@QEBA_NXZ" = comdat any

@"??_7S@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"??BS@@UEAAA6AHH@ZXZ", ptr @"??BS@@UEAAAEAY02HXZ"], comdat, align 8

$"??_7S@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??BS@@UEAAA6AHH@ZXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?fi@@YAHH@Z"
}

$"??BS@@UEAAA6AHH@ZXZ" = comdat any

define linkonce_odr dso_local ptr @"??BS@@UEAAAEAY02HXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?arr@@3PAHA"
}

$"??BS@@UEAAAEAY02HXZ" = comdat any

