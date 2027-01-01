target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@partial_ordering@std@@2U12@B" = comdat any

@"?less@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equivalent@partial_ordering@std@@2U12@B" = comdat any

@"?equivalent@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@partial_ordering@std@@2U12@B" = comdat any

@"?greater@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?unordered@partial_ordering@std@@2U12@B" = comdat any

@"?unordered@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\02", comdat, align 1

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?equivalent@strong_ordering@std@@2U12@B" = comdat any

@"?equivalent@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

@"?a@@3UA@@B" = internal constant [4 x i8] c"\03\00\00\00", align 4

@"?b@@3UB@@B" = internal constant [4 x i8] c"\05\00\00\00", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v95 = alloca [8 x i32], align 4
  %v96 = alloca i32, align 4
  %v97 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v95, ptr align 4 @.const.0, i64 32, i1 false)
  store i32 0, ptr %v96, align 4
  store ptr %v95, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %v95, i64 32
  store ptr %t0, ptr %m1, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %m0, align 8
  %t2 = load ptr, ptr %m1, align 8
  %t3 = icmp ne ptr %t1, %t2
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load ptr, ptr %m0, align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v97, align 4
  %t6 = load i32, ptr %v96, align 4
  %t7 = mul nsw i32 %t6, 5
  %t8 = load i32, ptr %v97, align 4
  %t9 = add nsw i32 %t7, %t8
  store i32 %t9, ptr %v96, align 4
  br label %L3
L3:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store ptr %t11, ptr %m0, align 8
  br label %L1
L4:
  %t12 = load i32, ptr %v96, align 4
  ret i32 %t12
}

@.const.0 = private unnamed_addr constant [32 x i8] c"\01\00\00\00\02\00\00\00\01\00\00\00\02\00\00\00\00\00\00\00\01\00\00\00\04\00\00\00\03\00\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

