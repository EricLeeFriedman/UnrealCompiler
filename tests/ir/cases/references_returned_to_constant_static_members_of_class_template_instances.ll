target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local ptr @"?max_of_three@@YAAEBHXZ"() {
L0:
  ret ptr @"?Max@?$Limits@$02@@2HB"
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v59 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v59, i8 0, i64 4, i1 false)
  store i32 2, ptr %v59, align 4
  %t0 = call ptr @"?get@?$LeafNode@_N$02@@QEBAAEB_NH@Z"(ptr %v59, i32 1)
  %t1 = load i8, ptr %t0, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = xor i1 %t2, true
  br i1 %t3, label %L2, label %L1
L1:
  %t4 = call ptr @"?get@?$LeafNode@_N$02@@QEBAAEB_NH@Z"(ptr %v59, i32 0)
  %t5 = load i8, ptr %t4, align 1
  %t6 = trunc i8 %t5 to i1
  br label %L2
L2:
  %t7 = phi i1 [ true, %L0 ], [ %t6, %L1 ]
  br i1 %t7, label %L3, label %L4
L3:
  ret i32 1
L4:
  %t8 = call ptr @"?get@?$LeafNode@_N$02@@QEBAAEB_NH@Z"(ptr %v59, i32 1)
  %t9 = icmp ne ptr %t8, @"?sOn@?$LeafBuffer@_N$02@@2_NB"
  br i1 %t9, label %L6, label %L5
L5:
  %t10 = call ptr @"?get@?$LeafNode@_N$02@@QEBAAEB_NH@Z"(ptr %v59, i32 0)
  %t11 = icmp ne ptr %t10, @"?sOff@?$LeafBuffer@_N$02@@2_NB"
  br label %L6
L6:
  %t12 = phi i1 [ true, %L4 ], [ %t11, %L5 ]
  br i1 %t12, label %L7, label %L8
L7:
  ret i32 2
L8:
  %t13 = call ptr @"?max_of_three@@YAAEBHXZ"()
  %t14 = load i32, ptr %t13, align 4
  %t15 = icmp ne i32 %t14, 30
  br i1 %t15, label %L10, label %L9
L9:
  %t16 = call ptr @"?max_of_three@@YAAEBHXZ"()
  %t17 = icmp ne ptr %t16, @"?Max@?$Limits@$02@@2HB"
  br label %L10
L10:
  %t18 = phi i1 [ true, %L8 ], [ %t17, %L9 ]
  br i1 %t18, label %L11, label %L12
L11:
  ret i32 3
L12:
  ret i32 0
}

define linkonce_odr dso_local ptr @"?get@?$LeafNode@_N$02@@QEBAAEB_NH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v48, align 4
  %t3 = shl i32 1, %t2
  %t4 = and i32 %t1, %t3
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %L1, label %L2
L1:
  ret ptr @"?sOn@?$LeafBuffer@_N$02@@2_NB"
L2:
  ret ptr @"?sOff@?$LeafBuffer@_N$02@@2_NB"
L3:
  unreachable
}

$"?get@?$LeafNode@_N$02@@QEBAAEB_NH@Z" = comdat any

$"?Max@?$Limits@$02@@2HB" = comdat any

@"?Max@?$Limits@$02@@2HB" = linkonce_odr dso_local constant [4 x i8] c"\1E\00\00\00", comdat, align 4

$"?sOn@?$LeafBuffer@_N$02@@2_NB" = comdat any

@"?sOn@?$LeafBuffer@_N$02@@2_NB" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?sOff@?$LeafBuffer@_N$02@@2_NB" = comdat any

@"?sOff@?$LeafBuffer@_N$02@@2_NB" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

