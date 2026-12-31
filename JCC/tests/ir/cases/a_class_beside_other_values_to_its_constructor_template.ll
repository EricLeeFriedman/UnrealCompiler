target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %v28 = alloca [4 x i8], align 4
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [4 x i8], align 4
  %v34 = alloca [4 x i8], align 4
  %t0 = call ptr @"??$?0$$V@Counted@@QEAA@XZ"(ptr %v28)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v28, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call ptr @"??$?0UCounted@@H@Counted@@QEAA@U0@H@Z"(ptr %v29, i32 %t1, i32 1)
  %t3 = call ptr @"??$?0HH@Counted@@QEAA@HH@Z"(ptr %m1, i32 1, i32 2)
  %t4 = load i32, ptr %m1, align 4
  %t5 = call ptr @"??$?0UCounted@@HH@Counted@@QEAA@U0@HH@Z"(ptr %v30, i32 %t4, i32 3, i32 4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v31, ptr align 4 %v29, i64 4, i1 false)
  %t6 = call ptr @"??0Sized@@QEAA@XZ"(ptr %v32)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m2, ptr align 4 %v32, i64 4, i1 false)
  %t7 = load i32, ptr %m2, align 4
  %t8 = call ptr @"??$?0USized@@@Sized@@QEAA@U0@H@Z"(ptr %v33, i32 %t7, i32 1)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v34, ptr align 4 %v32, i64 4, i1 false)
  %t9 = load i32, ptr %v28, align 4
  %t10 = load i32, ptr %v29, align 4
  %t11 = mul nsw i32 %t10, 2
  %t12 = add nsw i32 %t9, %t11
  %t13 = load i32, ptr %v30, align 4
  %t14 = mul nsw i32 %t13, 5
  %t15 = add nsw i32 %t12, %t14
  %t16 = load i32, ptr %v31, align 4
  %t17 = mul nsw i32 %t16, 11
  %t18 = add nsw i32 %t15, %t17
  %t19 = load i32, ptr %v32, align 4
  %t20 = load i32, ptr %v33, align 4
  %t21 = mul nsw i32 %t20, 7
  %t22 = add nsw i32 %t19, %t21
  %t23 = load i32, ptr %v34, align 4
  %t24 = mul nsw i32 %t23, 13
  %t25 = add nsw i32 %t22, %t24
  %t26 = mul nsw i32 %t25, 2
  %t27 = add nsw i32 %t18, %t26
  ret i32 %t27
}

define linkonce_odr dso_local ptr @"??$?0$$V@Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 0 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0$$V@Counted@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0UCounted@@H@Counted@@QEAA@U0@H@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 2 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0UCounted@@H@Counted@@QEAA@U0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0HH@Counted@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  %v37 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 2 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0HH@Counted@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0UCounted@@HH@Counted@@QEAA@U0@HH@Z"(ptr %this, i32 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  store i32 %a1, ptr %v37, align 4
  store i32 %a2, ptr %v38, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = trunc i64 3 to i32
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0UCounted@@HH@Counted@@QEAA@U0@HH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Sized@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0Sized@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0USized@@@Sized@@QEAA@U0@H@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca [4 x i8], align 4
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  store i32 %a1, ptr %v24, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v24, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0USized@@@Sized@@QEAA@U0@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

