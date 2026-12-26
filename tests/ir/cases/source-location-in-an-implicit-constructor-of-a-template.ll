target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v43 = alloca [8 x i8], align 8
  %v44 = alloca [8 x i8], align 8
  %t0 = call i64 @"?current@source_location@std@@SA?AU12@PEBU__impl@12@@Z"(ptr @.srcloc.0)
  store i64 %t0, ptr %v43, align 8
  %t1 = call i64 @"?current@source_location@std@@SA?AU12@PEBU__impl@12@@Z"(ptr @.srcloc.1)
  store i64 %t1, ptr %v44, align 8
  %t2 = load ptr, ptr %v43, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t4)
  %t6 = mul nsw i32 %t5, 100
  %t7 = load ptr, ptr %v44, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = call i32 @"?hash@@YAHPEBD@Z"(ptr %t9)
  %t11 = add nsw i32 %t6, %t10
  %t12 = load ptr, ptr %v43, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 16
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t11, %t14
  ret i32 %t15
}

define linkonce_odr dso_local i64 @"?current@source_location@std@@SA?AU12@PEBU__impl@12@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v21 = alloca ptr, align 8
  %v25 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v21, align 8
  store ptr null, ptr %v25, align 8
  %t0 = load ptr, ptr %v21, align 8
  store ptr %t0, ptr %v25, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v25, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?current@source_location@std@@SA?AU12@PEBU__impl@12@@Z" = comdat any

define linkonce_odr dso_local i32 @"?hash@@YAHPEBD@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store ptr %a0, ptr %v39, align 8
  store i32 0, ptr %v41, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = icmp ne i8 %t1, 0
  br i1 %t2, label %L2, label %L3
L2:
  %t3 = load i32, ptr %v41, align 4
  %t4 = mul nsw i32 %t3, 31
  %t5 = load ptr, ptr %v39, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v39, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  %t10 = srem i32 %t9, 10007
  store i32 %t10, ptr %v41, align 4
  br label %L1
L3:
  %t11 = load i32, ptr %v41, align 4
  ret i32 %t11
}

$"?hash@@YAHPEBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.1 = private unnamed_addr constant [33 x i8] c"S<int *>::S() [T = int *, K = 2]\00", align 1

@.str.2 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.3 = private unnamed_addr constant [27 x i8] c"O::I<char>::I() [T = char]\00", align 1

@.srcloc.0 = private unnamed_addr constant { ptr, ptr, i32, i32 } { ptr @.str.0, ptr @.str.1, i32 5, i32 38 }

@.srcloc.1 = private unnamed_addr constant { ptr, ptr, i32, i32 } { ptr @.str.2, ptr @.str.3, i32 6, i32 38 }

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

