target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?from_ptr@@YAHUAnyPtr@@@Z"(i8 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %v27 = alloca [1 x i8], align 1
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  store i8 %a0, ptr %v27, align 1
  %t0 = call ptr @"??$?BH@AnyPtr@@QEBAPEAHXZ"(ptr %v27)
  store ptr %t0, ptr %v29, align 8
  %t1 = call ptr @"??$?BH@AnyPtr@@QEBAPEAHXZ"(ptr %v27)
  store ptr %t1, ptr %v30, align 8
  %t2 = call ptr @"??$?B$$CBM@AnyPtr@@QEBAPEBMXZ"(ptr %v27)
  store ptr %t2, ptr %v31, align 8
  %t3 = call ptr @"??$?B$$CBH@AnyPtr@@QEBAPEBHXZ"(ptr %v27)
  store ptr %t3, ptr %m0, align 8
  store ptr %m0, ptr %v32, align 8
  %t4 = load ptr, ptr %v29, align 8
  %t5 = icmp eq ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %v30, align 8
  %t7 = icmp eq ptr %t6, null
  br label %L2
L2:
  %t8 = phi i1 [ false, %L0 ], [ %t7, %L1 ]
  br i1 %t8, label %L3, label %L4
L3:
  %t9 = load atomic volatile ptr, ptr %v31 acquire, align 8
  %t10 = icmp eq ptr %t9, null
  br label %L4
L4:
  %t11 = phi i1 [ false, %L2 ], [ %t10, %L3 ]
  br i1 %t11, label %L5, label %L6
L5:
  %t12 = load ptr, ptr %v32, align 8
  %t13 = load ptr, ptr %t12, align 8
  %t14 = icmp eq ptr %t13, null
  br label %L6
L6:
  %t15 = phi i1 [ false, %L4 ], [ %t14, %L5 ]
  %t16 = zext i1 %t15 to i32
  ret i32 %t16
}

define dso_local i32 @"?from_ref@@YAHUAnyRef@@@Z"(i8 %a0) {
L0:
  %v33 = alloca [1 x i8], align 1
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  store i8 %a0, ptr %v33, align 1
  %t0 = call ptr @"??$?BH@AnyRef@@QEBAAEAHXZ"(ptr %v33)
  store ptr %t0, ptr %v35, align 8
  %t1 = call ptr @"??$?B$$CBM@AnyRef@@QEBAAEBMXZ"(ptr %v33)
  store ptr %t1, ptr %v36, align 8
  %t2 = call ptr @"??$?BH@AnyRef@@QEBAAEAHXZ"(ptr %v33)
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v37, align 4
  %t4 = load ptr, ptr %v35, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = load ptr, ptr %v36, align 8
  %t7 = load float, ptr %t6, align 4
  %t8 = fptosi float %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  %t10 = load i32, ptr %v37, align 4
  %t11 = add nsw i32 %t9, %t10
  ret i32 %t11
}

define dso_local i32 @"?from_cv@@YAHUCvPtr@@@Z"(i8 %a0) {
L0:
  %v38 = alloca [1 x i8], align 1
  %v40 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store i8 %a0, ptr %v38, align 1
  %t0 = call ptr @"??$?BH@CvPtr@@QEBAQEAHXZ"(ptr %v38)
  store ptr %t0, ptr %v40, align 8
  %t1 = call ptr @"??$?B$$CBH@CvPtr@@QEBAQEBHXZ"(ptr %v38)
  store ptr %t1, ptr %v41, align 8
  %t2 = load ptr, ptr %v40, align 8
  %t3 = icmp eq ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v41, align 8
  %t5 = icmp eq ptr %t4, null
  br label %L2
L2:
  %t6 = phi i1 [ false, %L0 ], [ %t5, %L1 ]
  %t7 = zext i1 %t6 to i32
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"?from_ptr@@YAHUAnyPtr@@@Z"(i8 %t0)
  %t2 = load i8, ptr %m1, align 1
  %t3 = call i32 @"?from_ref@@YAHUAnyRef@@@Z"(i8 %t2)
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i8, ptr %m2, align 1
  %t6 = call i32 @"?from_cv@@YAHUCvPtr@@@Z"(i8 %t5)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??$?BH@AnyPtr@@QEBAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??$?BH@AnyPtr@@QEBAPEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?B$$CBM@AnyPtr@@QEBAPEBMXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??$?B$$CBM@AnyPtr@@QEBAPEBMXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?B$$CBH@AnyPtr@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??$?B$$CBH@AnyPtr@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@AnyRef@@QEBAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?value@?1???$?BH@AnyRef@@QEBAAEAHXZ@4HA"
}

$"??$?BH@AnyRef@@QEBAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?B$$CBM@AnyRef@@QEBAAEBMXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?value@?1???$?B$$CBM@AnyRef@@QEBAAEBMXZ@4MB"
}

$"??$?B$$CBM@AnyRef@@QEBAAEBMXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?BH@CvPtr@@QEBAQEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??$?BH@CvPtr@@QEBAQEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?B$$CBH@CvPtr@@QEBAQEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr null
}

$"??$?B$$CBH@CvPtr@@QEBAQEBHXZ" = comdat any

$"?value@?1???$?BH@AnyRef@@QEBAAEAHXZ@4HA" = comdat any

@"?value@?1???$?BH@AnyRef@@QEBAAEAHXZ@4HA" = linkonce_odr dso_local global i32 0, comdat, align 4

$"?value@?1???$?B$$CBM@AnyRef@@QEBAAEBMXZ@4MB" = comdat any

@"?value@?1???$?B$$CBM@AnyRef@@QEBAAEBMXZ@4MB" = linkonce_odr dso_local constant float 0x0000000000000000, comdat, align 4

