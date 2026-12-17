target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

$"?less@partial_ordering@std@@2U12@B" = comdat any

@"?less@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equivalent@partial_ordering@std@@2U12@B" = comdat any

@"?equivalent@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@partial_ordering@std@@2U12@B" = comdat any

@"?greater@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?unordered@partial_ordering@std@@2U12@B" = comdat any

@"?unordered@partial_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\80", comdat, align 1

$"?less@weak_ordering@std@@2U12@B" = comdat any

@"?less@weak_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equivalent@weak_ordering@std@@2U12@B" = comdat any

@"?equivalent@weak_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@weak_ordering@std@@2U12@B" = comdat any

@"?greater@weak_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?less@strong_ordering@std@@2U12@B" = comdat any

@"?less@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\FF", comdat, align 1

$"?equal@strong_ordering@std@@2U12@B" = comdat any

@"?equal@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

$"?greater@strong_ordering@std@@2U12@B" = comdat any

@"?greater@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\01", comdat, align 1

$"?equivalent@strong_ordering@std@@2U12@B" = comdat any

@"?equivalent@strong_ordering@std@@2U12@B" = linkonce_odr dso_local constant [1 x i8] c"\00", comdat, align 1

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v79 = alloca [4 x i8], align 4
  %v80 = alloca [4 x i8], align 4
  %v81 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v79, i8 0, i64 4, i1 false)
  store i32 3, ptr %v79, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v80, i8 0, i64 4, i1 false)
  store i32 3, ptr %v80, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v81, i8 0, i64 4, i1 false)
  store i32 4, ptr %v81, align 4
  %t0 = load i32, ptr %v79, align 4
  %t1 = load i32, ptr %v80, align 4
  %t2 = icmp eq i32 %t0, %t1
  br i1 %t2, label %L3, label %L1
L3:
  store i8 1, ptr %m0, align 1
  br label %L2
  br label %L1
L1:
  store i8 0, ptr %m0, align 1
  br label %L2
  br label %L2
L2:
  %t3 = load i8, ptr %m0, align 1
  %t4 = icmp ne i8 %t3, 0
  %t5 = load i32, ptr %v79, align 4
  %t6 = load i32, ptr %v81, align 4
  %t7 = icmp eq i32 %t5, %t6
  br i1 %t7, label %L6, label %L4
L6:
  store i8 1, ptr %m1, align 1
  br label %L5
  br label %L4
L4:
  store i8 0, ptr %m1, align 1
  br label %L5
  br label %L5
L5:
  %t8 = load i8, ptr %m1, align 1
  %t9 = icmp eq i8 %t8, 0
  %t10 = zext i1 %t9 to i32
  %t11 = mul nsw i32 2, %t10
  %t12 = zext i1 %t4 to i32
  %t13 = add nsw i32 %t12, %t11
  ret i32 %t13
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

