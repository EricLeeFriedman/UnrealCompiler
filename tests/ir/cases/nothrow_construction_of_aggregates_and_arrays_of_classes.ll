target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"??0V@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define dso_local ptr @"??0V@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

define dso_local ptr @"??0V@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v35, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

define dso_local ptr @"??0V@@QEAA@H@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

define dso_local void @"??1V@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

define dso_local ptr @"??0NoDef@@QEAA@H@Z"(ptr %this, i32 %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v64 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v64, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v64, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

define dso_local i32 @"?f1@@YAHXZ"() {
L0:
  ret i32 2
}

define dso_local i32 @"?f2@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?f3@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?f4@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?f5@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?f6@@YAHXZ"() {
L0:
  ret i32 2
}

define dso_local i32 @"?f7@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?f8@@YAHXZ"() {
L0:
  ret i32 2
}

define dso_local i32 @"?f9@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?g1@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?g2@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?g3@@YAHXZ"() {
L0:
  ret i32 2
}

define dso_local i32 @"?g4@@YAHXZ"() {
L0:
  ret i32 1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?g1@@YAHXZ"()
  %t1 = call i32 @"?g2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?g3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?g4@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?h@@YAHXZ"()
  %t11 = mul nsw i32 7, %t10
  %t12 = add nsw i32 %t9, %t11
  ret i32 %t12
}

define dso_local i32 @"?h@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f1@@YAHXZ"()
  %t1 = call i32 @"?f2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?f3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?f4@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?f5@@YAHXZ"()
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?f6@@YAHXZ"()
  %t14 = mul nsw i32 %t13, 100000
  %t15 = add nsw i32 %t12, %t14
  %t16 = call i32 @"?f7@@YAHXZ"()
  %t17 = mul nsw i32 %t16, 1000000
  %t18 = add nsw i32 %t15, %t17
  %t19 = call i32 @"?f8@@YAHXZ"()
  %t20 = mul nsw i32 %t19, 10000000
  %t21 = add nsw i32 %t18, %t20
  %t22 = call i32 @"?f9@@YAHXZ"()
  %t23 = mul nsw i32 %t22, 100000000
  %t24 = add nsw i32 %t21, %t23
  ret i32 %t24
}

