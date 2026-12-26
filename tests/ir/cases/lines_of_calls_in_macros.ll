target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?at@@YAHHHH@Z"(i32 %a0, i32 %a1, i32 %a2) {
L0:
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  store i32 %a1, ptr %v25, align 4
  store i32 %a2, ptr %v26, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr %v26, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr %v24, align 4
  %t6 = add nsw i32 %t4, %t5
  ret i32 %t6
}

define dso_local i32 @"?length@@YAHUsource_location@std@@@Z"(i64 %a0) {
L0:
  %v28 = alloca [8 x i8], align 8
  %v30 = alloca i32, align 4
  store i64 %a0, ptr %v28, align 8
  store i32 0, ptr %v30, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v28, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %v30, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  %t6 = load i8, ptr %t5, align 1
  %t7 = sext i8 %t6 to i32
  %t8 = icmp ne i32 %t7, 0
  br i1 %t8, label %L2, label %L3
L2:
  %t9 = load i32, ptr %v30, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %v30, align 4
  br label %L1
L3:
  %t11 = load i32, ptr %v30, align 4
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v38 = alloca i32, align 4
  %v39 = alloca [2 x i32], align 4
  %v40 = alloca [1 x i8], align 1
  store i32 0, ptr %v38, align 4
  %t0 = call i32 @"?at@@YAHHHH@Z"(i32 1, i32 20, i32 9)
  %t1 = load i32, ptr %v38, align 4
  %t2 = mul nsw i32 %t1, 3
  %t3 = call i32 @"?at@@YAHHHH@Z"(i32 1, i32 21, i32 25)
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v38, align 4
  %t5 = load i32, ptr %v38, align 4
  %t6 = mul nsw i32 %t5, 3
  %t7 = call i32 @"?at@@YAHHHH@Z"(i32 2, i32 23, i32 27)
  %t8 = mul nsw i32 %t7, 7
  %t9 = call i32 @"?at@@YAHHHH@Z"(i32 3, i32 23, i32 27)
  %t10 = add nsw i32 %t8, %t9
  %t11 = add nsw i32 %t6, %t10
  store i32 %t11, ptr %v38, align 4
  %t12 = load i32, ptr %v38, align 4
  %t13 = mul nsw i32 %t12, 3
  %t14 = call i32 @"?at@@YAHHHH@Z"(i32 4, i32 26, i32 5)
  %t15 = add nsw i32 %t13, %t14
  store i32 %t15, ptr %v38, align 4
  %t16 = load i32, ptr %v38, align 4
  %t17 = icmp ne i32 %t16, 0
  br i1 %t17, label %L1, label %L2
L1:
  %t18 = call i32 @"?at@@YAHHHH@Z"(i32 5, i32 28, i32 13)
  %t19 = load i32, ptr %v38, align 4
  %t20 = add i32 %t19, 28
  store i32 %t20, ptr %v38, align 4
  br label %L2
L2:
  call void @llvm.memset.p0.i64(ptr align 4 %v39, i8 0, i64 8, i1 false)
  store i32 30, ptr %v39, align 4
  %t21 = getelementptr inbounds i8, ptr %v39, i64 4
  store i32 31, ptr %t21, align 4
  %t22 = load i32, ptr %v38, align 4
  %t23 = mul nsw i32 %t22, 3
  %t24 = sext i32 0 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %v39, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 %t27, 100
  %t29 = add nsw i32 %t23, %t28
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr %v39, i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t29, %t33
  store i32 %t34, ptr %v38, align 4
  %t35 = load i32, ptr %v38, align 4
  %t36 = srem i32 %t35, 100000
  %t37 = mul nsw i32 %t36, 100
  %t38 = call i64 @"?now@source_location@std@@SA?AU12@PEBU__impl@12@@Z"(ptr @.srcloc.0)
  store i64 %t38, ptr %m0, align 8
  %t39 = load i64, ptr %m0, align 8
  %t40 = call i32 @"?length@@YAHUsource_location@std@@@Z"(i64 %t39)
  %t41 = mul nsw i32 %t40, 7
  %t42 = add nsw i32 %t37, %t41
  %t43 = call i32 @"?m@?$S@H@@QEBAHH@Z"(ptr %v40, i32 1)
  %t44 = add nsw i32 %t42, %t43
  ret i32 %t44
}

define linkonce_odr dso_local i64 @"?now@source_location@std@@SA?AU12@PEBU__impl@12@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %v21 = alloca ptr, align 8
  %v23 = alloca [8 x i8], align 8
  store ptr %a0, ptr %v21, align 8
  store ptr null, ptr %v23, align 8
  %t0 = load ptr, ptr %v21, align 8
  store ptr %t0, ptr %v23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %v23, i64 8, i1 false)
  %t1 = load i64, ptr %m0, align 8
  ret i64 %t1
}

$"?now@source_location@std@@SA?AU12@PEBU__impl@12@@Z" = comdat any

define linkonce_odr dso_local i32 @"?m@?$S@H@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = call i64 @"?now@source_location@std@@SA?AU12@PEBU__impl@12@@Z"(ptr @.srcloc.1)
  store i64 %t0, ptr %m0, align 8
  %t1 = load i64, ptr %m0, align 8
  %t2 = call i32 @"?length@@YAHUsource_location@std@@@Z"(i64 %t1)
  ret i32 %t2
}

$"?m@?$S@H@@QEBAHH@Z" = comdat any

@.str.0 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.1 = private unnamed_addr constant [10 x i8] c"int run()\00", align 1

@.str.2 = private unnamed_addr constant [9 x i8] c"main.cpp\00", align 1

@.str.3 = private unnamed_addr constant [33 x i8] c"int S<int>::m(T) const [T = int]\00", align 1

@.srcloc.0 = private unnamed_addr constant { ptr, ptr, i32, i32 } { ptr @.str.0, ptr @.str.1, i32 34, i32 35 }

@.srcloc.1 = private unnamed_addr constant { ptr, ptr, i32, i32 } { ptr @.str.2, ptr @.str.3, i32 11, i32 55 }

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

