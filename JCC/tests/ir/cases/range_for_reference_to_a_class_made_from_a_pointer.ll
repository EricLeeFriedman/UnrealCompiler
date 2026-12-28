target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 4
  %v31 = alloca i32, align 4
  %v32 = alloca ptr, align 8
  %v33 = alloca [2 x ptr], align 8
  %v34 = alloca ptr, align 8
  store i32 0, ptr %v31, align 4
  store ptr @.str.0, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr @.str.1, ptr %t0, align 8
  store ptr %m0, ptr %m1, align 8
  %t1 = getelementptr inbounds i8, ptr %m0, i64 16
  store ptr %t1, ptr %m2, align 8
  br label %L1
L1:
  %t2 = load ptr, ptr %m1, align 8
  %t3 = load ptr, ptr %m2, align 8
  %t4 = icmp ne ptr %t2, %t3
  br i1 %t4, label %L2, label %L4
L2:
  %t5 = load ptr, ptr %m1, align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr %m3, ptr %t6)
  store ptr %m3, ptr %v32, align 8
  %t8 = load ptr, ptr %v32, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = load ptr, ptr %v32, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t9, %t12
  %t14 = load i32, ptr %v31, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v31, align 4
  br label %L3
L3:
  %t16 = load ptr, ptr %m1, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  store ptr %t17, ptr %m1, align 8
  br label %L1
L4:
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 16, i1 false)
  store ptr @.str.2, ptr %v33, align 8
  %t18 = getelementptr inbounds i8, ptr %v33, i64 8
  store ptr @.str.3, ptr %t18, align 8
  store ptr %v33, ptr %m4, align 8
  %t19 = getelementptr inbounds i8, ptr %v33, i64 16
  store ptr %t19, ptr %m5, align 8
  br label %L5
L5:
  %t20 = load ptr, ptr %m4, align 8
  %t21 = load ptr, ptr %m5, align 8
  %t22 = icmp ne ptr %t20, %t21
  br i1 %t22, label %L6, label %L8
L6:
  %t23 = load ptr, ptr %m4, align 8
  %t24 = load ptr, ptr %t23, align 8
  %t25 = call ptr @"??0Name@@QEAA@PEBD@Z"(ptr %m6, ptr %t24)
  store ptr %m6, ptr %v34, align 8
  %t26 = load ptr, ptr %v34, align 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = load ptr, ptr %v34, align 8
  %t29 = getelementptr inbounds i8, ptr %t28, i64 4
  %t30 = load i32, ptr %t29, align 4
  %t31 = mul nsw i32 %t27, %t30
  %t32 = load i32, ptr %v31, align 4
  %t33 = add nsw i32 %t32, %t31
  store i32 %t33, ptr %v31, align 4
  br label %L7
L7:
  %t34 = load ptr, ptr %m4, align 8
  %t35 = getelementptr inbounds i8, ptr %t34, i64 8
  store ptr %t35, ptr %m4, align 8
  br label %L5
L8:
  %t36 = load i32, ptr %v31, align 4
  ret i32 %t36
}

define linkonce_odr dso_local ptr @"??0Name@@QEAA@PEBD@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v28, align 8
  %t3 = sext i32 0 to i64
  %t4 = getelementptr inbounds i8, ptr %t2, i64 %t3
  %t5 = load i8, ptr %t4, align 1
  %t6 = sext i8 %t5 to i32
  store i32 %t6, ptr %t1, align 4
  %t7 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t7, align 4
  br label %L1
L1:
  %t8 = load ptr, ptr %v28, align 8
  %t9 = load ptr, ptr %this.addr, align 8
  %t10 = getelementptr inbounds i8, ptr %t9, i64 4
  %t11 = load i32, ptr %t10, align 4
  %t12 = sext i32 %t11 to i64
  %t13 = getelementptr inbounds i8, ptr %t8, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = sext i8 %t14 to i32
  %t16 = icmp ne i32 %t15, 0
  br i1 %t16, label %L2, label %L3
L2:
  %t17 = load ptr, ptr %this.addr, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 4
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t19, 1
  store i32 %t20, ptr %t18, align 4
  br label %L1
L3:
  %t21 = load ptr, ptr %this.addr, align 8
  ret ptr %t21
}

$"??0Name@@QEAA@PEBD@Z" = comdat any

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"cde\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"f\00", align 1

@.str.3 = private unnamed_addr constant [3 x i8] c"gh\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

