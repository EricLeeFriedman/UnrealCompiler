target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 %a1, ptr %v23, align 4
  ret void
}

@"?control@@3P6AXPEBDH@ZEA" = dso_local thread_local global <{ ptr }> <{ ptr @"lambda.0.invoke" }>, align 8

define internal void @"lambda.1"(ptr %closure, ptr sret([4 x i8]) align 4 %ret) {
L0:
  %t0 = call ptr @"??0Text@@QEAA@H@Z"(ptr %ret, i32 5)
  ret void
}

@"?prefix@@3P6A?AUText@@XZEA" = dso_local thread_local global <{ ptr }> <{ ptr @"lambda.1.invoke" }>, align 8

define dso_local i32 @"?broadcast@@YAHPEBDH@Z"(ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  %v34 = alloca i32, align 4
  store ptr %a0, ptr %v29, align 8
  store i32 %a1, ptr %v30, align 4
  %t0 = load ptr, ptr @"?control@@3P6AXPEBDH@ZEA", align 8
  %t1 = load ptr, ptr %v29, align 8
  call void %t0(ptr %t1, i32 0)
  %t2 = load ptr, ptr @"?prefix@@3P6A?AUText@@XZEA", align 8
  call void %t2(ptr sret([4 x i8]) align 4 %v32)
  store i32 0, ptr %v33, align 4
  store i32 0, ptr %v34, align 4
  br label %L1
L1:
  %t3 = load i32, ptr %v34, align 4
  %t4 = load i32, ptr %v30, align 4
  %t5 = icmp slt i32 %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %v29, align 8
  %t7 = load i32, ptr %v34, align 4
  %t8 = load i32, ptr %v34, align 4
  %t9 = call ptr @"??0Text@@QEAA@H@Z"(ptr %m0, i32 %t8)
  %t10 = call ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %m1, ptr %v32)
  %t11 = call i32 (ptr, ptr, i32, ...) @"?add@@YAHAEBUText@@0HZZ"(ptr %m1, ptr %m0, i32 %t7, ptr %t6, double 0x3FF8000000000000, ptr @.str.0)
  %t12 = load i32, ptr %v33, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v33, align 4
  call void @"??1Text@@QEAA@XZ"(ptr %m1)
  call void @"??1Text@@QEAA@XZ"(ptr %m0)
  br label %L3
L3:
  %t14 = load i32, ptr %v34, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr %v34, align 4
  br label %L1
L4:
  %t16 = load ptr, ptr @"?control@@3P6AXPEBDH@ZEA", align 8
  %t17 = sub nsw i32 0, 1
  %t18 = load ptr, ptr %v29, align 8
  call void %t16(ptr %t18, i32 %t17)
  %t19 = load i32, ptr %v33, align 4
  call void @"??1Text@@QEAA@XZ"(ptr %v32)
  ret i32 %t19
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?broadcast@@YAHPEBDH@Z"(ptr @.str.1, i32 4)
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0Text@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v14, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Text@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Text@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v16 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v16, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Text@@QEAA@AEBU0@@Z" = comdat any

define internal i32 @"?add@@YAHAEBUText@@0HZZ"(ptr %a0, ptr %a1, i32 %a2, ...) {
L0:
  %v25 = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %a0, ptr %v25, align 8
  store ptr %a1, ptr %v26, align 8
  store i32 %a2, ptr %v27, align 4
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v26, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr %v27, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define linkonce_odr dso_local void @"??1Text@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sub nsw i32 0, 1
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Text@@QEAA@XZ" = comdat any

@.str.0 = private unnamed_addr constant [65 x i8] c"a long enough name for the memory given back to be written again\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"x\00", align 1

define internal void @"lambda.0.invoke"(ptr %a0, i32 %a1) {
L0:
  call void @"lambda.0"(ptr null, ptr %a0, i32 %a1)
  ret void
}

define internal void @"lambda.1.invoke"(ptr sret([4 x i8]) align 4 %ret) {
L0:
  call void @"lambda.1"(ptr null, ptr sret([4 x i8]) align 4 %ret)
  ret void
}

