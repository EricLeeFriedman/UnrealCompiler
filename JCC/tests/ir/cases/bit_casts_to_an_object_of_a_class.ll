target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v19 = alloca [8 x i8], align 8
  %v20 = alloca i64, align 8
  store i64 4611686018427387904, ptr %m0, align 8
  %t0 = call i64 @"?from_bits@@YA?AUVF@@AEB_J@Z"(ptr %m0)
  store i64 %t0, ptr %v19, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %v19, i64 8, i1 false)
  %t1 = load i64, ptr %m1, align 8
  %t2 = call i64 @"?to_bits@@YA_JUVF@@@Z"(i64 %t1)
  store i64 %t2, ptr %v20, align 8
  %t3 = load double, ptr %v19, align 8
  %t4 = fcmp oeq double %t3, 0x4000000000000000
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t6 = load i64, ptr %v20, align 8
  %t7 = icmp eq i64 %t6, 4611686018427387904
  br i1 %t7, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t8 = phi i32 [ 10, %L4 ], [ 0, %L5 ]
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define linkonce_odr dso_local i64 @"?from_bits@@YA?AUVF@@AEB_J@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v14 = alloca ptr, align 8
  store ptr %a0, ptr %v14, align 8
  %t0 = load ptr, ptr %v14, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 1 %t0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?from_bits@@YA?AUVF@@AEB_J@Z" = comdat any

define linkonce_odr dso_local i64 @"?to_bits@@YA_JUVF@@@Z"(i64 %a0) comdat {
L0:
  %v16 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v16, align 8
  %t0 = load i64, ptr %v16, align 8
  ret i64 %t0
}

$"?to_bits@@YA_JUVF@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

