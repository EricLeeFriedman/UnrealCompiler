target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v15 = alloca [16 x i8], align 1
  %v16 = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %t0 = sext i32 7 to i64
  call void @llvm.memcpy.p0.p0.i64(ptr %v15, ptr @.str.0, i64 %t0, i1 false)
  %t1 = sext i32 2 to i64
  %t2 = call ptr @__mempcpy_chk(ptr %v15, ptr @.str.1, i64 %t1, i64 16)
  store ptr %t2, ptr %v16, align 8
  %t3 = load ptr, ptr %v16, align 8
  %t4 = call ptr @__stpcpy_chk(ptr %t3, ptr @.str.2, i64 16)
  store ptr %t4, ptr %v17, align 8
  %t5 = sext i32 8 to i64
  %t6 = load ptr, ptr %v17, align 8
  %t7 = call i32 (ptr, i64, i32, i64, ptr, ...) @__snprintf_chk(ptr %t6, i64 %t5, i32 0, i64 16, ptr @.str.3, i32 1, i32 2)
  store i32 %t7, ptr %v18, align 4
  %t8 = load ptr, ptr %v17, align 8
  %t9 = ptrtoint ptr %t8 to i64
  %t10 = ptrtoint ptr %v15 to i64
  %t11 = sub i64 %t9, %t10
  %t12 = trunc i64 %t11 to i32
  %t13 = mul nsw i32 %t12, 10
  %t14 = load i32, ptr %v18, align 4
  %t15 = add nsw i32 %t13, %t14
  %t16 = call i32 @"strcmp"(ptr %v15, ptr @.str.4)
  %t17 = icmp eq i32 %t16, 0
  %t18 = zext i1 %t17 to i32
  %t19 = mul nsw i32 %t18, 100
  %t20 = add nsw i32 %t15, %t19
  ret i32 %t20
}

declare ptr @__mempcpy_chk(ptr, ptr, i64, i64)

declare ptr @__stpcpy_chk(ptr, ptr, i64)

declare i32 @__snprintf_chk(ptr, i64, i32, i64, ptr, ...)

@.str.0 = private unnamed_addr constant [7 x i8] c"abcdef\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"xy\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"zw\00", align 1

@.str.3 = private unnamed_addr constant [5 x i8] c"%d%d\00", align 1

@.str.4 = private unnamed_addr constant [7 x i8] c"xyzw12\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare dso_local i32 @"strcmp"(ptr, ptr)

