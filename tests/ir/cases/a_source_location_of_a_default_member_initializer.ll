target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?hash_of@@YAHAEBUsource_location@std@@@Z"(ptr %a0) {
L0:
  %v33 = alloca ptr, align 8
  %v35 = alloca i32, align 4
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul i32 %t3, 100
  %t5 = load ptr, ptr %v33, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 20
  %t8 = load i32, ptr %t7, align 4
  %t9 = add i32 %t4, %t8
  store i32 %t9, ptr %v35, align 4
  %t10 = load ptr, ptr %v33, align 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 8
  %t13 = load ptr, ptr %t12, align 8
  store ptr %t13, ptr %v36, align 8
  br label %L1
L1:
  %t14 = load ptr, ptr %v36, align 8
  %t15 = load i8, ptr %t14, align 1
  %t16 = icmp ne i8 %t15, 0
  br i1 %t16, label %L2, label %L4
L2:
  %t17 = load i32, ptr %v35, align 4
  %t18 = mul i32 %t17, 31
  %t19 = load ptr, ptr %v36, align 8
  %t20 = load i8, ptr %t19, align 1
  %t21 = sext i8 %t20 to i32
  %t22 = add i32 %t18, %t21
  store i32 %t22, ptr %v35, align 4
  br label %L3
L3:
  %t23 = load ptr, ptr %v36, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 1
  store ptr %t24, ptr %v36, align 8
  br label %L1
L4:
  %t25 = load i32, ptr %v35, align 4
  %t26 = and i32 %t25, 16777215
  ret i32 %t26
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v38 = alloca [8 x i8], align 8
  %v39 = alloca [8 x i8], align 8
  %v40 = alloca [8 x i8], align 8
  %v41 = alloca [8 x i8], align 8
  %t0 = call i64 @"?current@source_location@std@@SA?AU12@PEBU__impl@12@@Z"(ptr @.srcloc.0)
  store i64 %t0, ptr %v38, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 8, i1 false)
  %t1 = call i64 @"?current@source_location@std@@SA?AU12@PEBU__impl@12@@Z"(ptr @.srcloc.1)
  store i64 %t1, ptr %v39, align 8
  %t2 = call i64 @"?current@source_location@std@@SA?AU12@PEBU__impl@12@@Z"(ptr @.srcloc.2)
  store i64 %t2, ptr %v40, align 8
  %t3 = call ptr @"??0B@n@@QEAA@H@Z"(ptr %v41, i32 3)
  %t4 = call i32 @"?hash_of@@YAHAEBUsource_location@std@@@Z"(ptr %v38)
  %t5 = call i32 @"?hash_of@@YAHAEBUsource_location@std@@@Z"(ptr %v39)
  %t6 = mul nsw i32 3, %t5
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?hash_of@@YAHAEBUsource_location@std@@@Z"(ptr %v40)
  %t9 = mul nsw i32 5, %t8
  %t10 = add nsw i32 %t7, %t9
  %t11 = call i32 @"?hash_of@@YAHAEBUsource_location@std@@@Z"(ptr %v41)
  %t12 = mul nsw i32 7, %t11
  %t13 = add nsw i32 %t10, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i64 @"?current@source_location@std@@SA?AU12@PEBU__impl@12@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v21, align 8
  store ptr %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?current@source_location@std@@SA?AU12@PEBU__impl@12@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0B@n@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i64 @"?current@source_location@std@@SA?AU12@PEBU__impl@12@@Z"(ptr @.srcloc.3)
  store i64 %t2, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0B@n@@QEAA@H@Z" = comdat any

@.str.0 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.1 = private unnamed_addr constant [7 x i8] c"A::A()\00", align 1

@.str.2 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.3 = private unnamed_addr constant [10 x i8] c"int run()\00", align 1

@.str.4 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.5 = private unnamed_addr constant [10 x i8] c"n::B::B()\00", align 1

@.str.6 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.7 = private unnamed_addr constant [13 x i8] c"n::B::B(int)\00", align 1

@.srcloc.0 = private unnamed_addr constant { ptr, ptr, i32, i32 } { ptr @.str.0, ptr @.str.1, i32 15, i32 8 }

@.srcloc.1 = private unnamed_addr constant { ptr, ptr, i32, i32 } { ptr @.str.2, ptr @.str.3, i32 30, i32 9 }

@.srcloc.2 = private unnamed_addr constant { ptr, ptr, i32, i32 } { ptr @.str.4, ptr @.str.5, i32 19, i32 5 }

@.srcloc.3 = private unnamed_addr constant { ptr, ptr, i32, i32 } { ptr @.str.6, ptr @.str.7, i32 20, i32 5 }

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

