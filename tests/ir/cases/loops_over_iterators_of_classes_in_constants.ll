target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v182 = alloca i32, align 4
  %v183 = alloca i32, align 4
  %v184 = alloca i32, align 4
  %v185 = alloca i32, align 4
  %v186 = alloca i32, align 4
  %v187 = alloca i32, align 4
  %v188 = alloca i32, align 4
  %v189 = alloca i32, align 4
  %v190 = alloca i32, align 4
  %v191 = alloca i32, align 4
  %v192 = alloca i32, align 4
  %v193 = alloca i32, align 4
  %t0 = trunc i64 1006 to i32
  %t1 = call i32 (ptr, ...) @"printf"(ptr @.str.0, i32 %t0)
  store i32 81018, ptr %v182, align 4
  %t2 = load i32, ptr %v182, align 4
  %t3 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t2)
  store i32 27006, ptr %v183, align 4
  %t4 = load i32, ptr %v183, align 4
  %t5 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t4)
  store i32 27018, ptr %v184, align 4
  %t6 = load i32, ptr %v184, align 4
  %t7 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t6)
  store i32 730359, ptr %v185, align 4
  %t8 = load i32, ptr %v185, align 4
  %t9 = call i32 (ptr, ...) @"printf"(ptr @.str.4, i32 %t8)
  store i32 19710278, ptr %v186, align 4
  %t10 = load i32, ptr %v186, align 4
  %t11 = call i32 (ptr, ...) @"printf"(ptr @.str.5, i32 %t10)
  store i32 730596, ptr %v187, align 4
  %t12 = load i32, ptr %v187, align 4
  %t13 = call i32 (ptr, ...) @"printf"(ptr @.str.6, i32 %t12)
  store i32 5685, ptr %v188, align 4
  %t14 = load i32, ptr %v188, align 4
  %t15 = call i32 (ptr, ...) @"printf"(ptr @.str.7, i32 %t14)
  store i32 81041, ptr %v189, align 4
  %t16 = load i32, ptr %v189, align 4
  %t17 = call i32 (ptr, ...) @"printf"(ptr @.str.8, i32 %t16)
  store i32 3018, ptr %v190, align 4
  %t18 = load i32, ptr %v190, align 4
  %t19 = call i32 (ptr, ...) @"printf"(ptr @.str.9, i32 %t18)
  store i32 81260, ptr %v191, align 4
  %t20 = load i32, ptr %v191, align 4
  %t21 = call i32 (ptr, ...) @"printf"(ptr @.str.10, i32 %t20)
  store i32 27018, ptr %v192, align 4
  %t22 = load i32, ptr %v192, align 4
  %t23 = call i32 (ptr, ...) @"printf"(ptr @.str.11, i32 %t22)
  store i32 81061, ptr %v193, align 4
  %t24 = load i32, ptr %v193, align 4
  %t25 = call i32 (ptr, ...) @"printf"(ptr @.str.12, i32 %t24)
  ret i32 0
}

@.str.0 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.4 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.5 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.6 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.7 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.8 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.9 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.10 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.11 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

@.str.12 = private unnamed_addr constant [4 x i8] c"%d \00", align 1

declare dso_local i32 @"printf"(ptr, ...)

