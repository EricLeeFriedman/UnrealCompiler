target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v34 = alloca [8 x i8], align 4
  %v35 = alloca [8 x i8], align 4
  %t0 = call ptr @"??0?$vec@$01J@@QEAA@JJ@Z"(ptr %v34, i32 50, i32 80)
  %t1 = call ptr @"??$?ZH@?$vec@$01J@@QEAAAEAU0@H@Z"(ptr %v34, i32 1)
  %t2 = call ptr @"??0?$vec@$01J@@QEAA@JJ@Z"(ptr %m0, i32 1, i32 2)
  %t3 = call ptr @"??Z?$vec@$01J@@QEAAAEAU0@AEBU0@@Z"(ptr %v34, ptr %m0)
  %t4 = call ptr @"??0?$vec@$01J@@QEAA@JJ@Z"(ptr %v35, i32 50, i32 80)
  %t5 = call ptr @"??0?$vec@$01J@@QEAA@JJ@Z"(ptr %m1, i32 3, i32 4)
  %t6 = call ptr @"??Z?$vec@$01J@@QEAAAEAU0@AEBU0@@Z"(ptr %v35, ptr %m1)
  %t7 = call ptr @"??$?ZH@?$vec@$01J@@QEAAAEAU0@H@Z"(ptr %v35, i32 2)
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v34, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 100
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr %v34, i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t12, %t16
  %t18 = sext i32 0 to i64
  %t19 = mul i64 %t18, 4
  %t20 = getelementptr inbounds i8, ptr %v35, i64 %t19
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 100
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %v35, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t22, %t26
  %t28 = mul nsw i32 %t27, 10000
  %t29 = add nsw i32 %t17, %t28
  ret i32 %t29
}

define linkonce_odr dso_local ptr @"??0?$vec@$01J@@QEAA@JJ@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  store i32 %a1, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  %t2 = load i32, ptr %v18, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = load i32, ptr %v19, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0?$vec@$01J@@QEAA@JJ@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?ZH@?$vec@$01J@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  store i32 0, ptr %v31, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v31, align 4
  %t1 = icmp slt i32 %t0, 2
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v22, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load i32, ptr %v31, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = sub nsw i32 %t8, %t2
  store i32 %t9, ptr %t7, align 4
  br label %L3
L3:
  %t10 = load i32, ptr %v31, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v31, align 4
  br label %L1
L4:
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??$?ZH@?$vec@$01J@@QEAAAEAU0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??Z?$vec@$01J@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v29 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %v29, align 8
  %t2 = call ptr @"??$?ZJ@?$vec@$01J@@QEAAAEAU0@AEBU0@@Z"(ptr %t0, ptr %t1)
  ret ptr %t2
}

$"??Z?$vec@$01J@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?ZJ@?$vec@$01J@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  %v32 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  store i32 0, ptr %v32, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v32, align 4
  %t1 = icmp slt i32 %t0, 2
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load ptr, ptr %v26, align 8
  %t3 = load i32, ptr %v32, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t2, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load i32, ptr %v32, align 4
  %t10 = sext i32 %t9 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t8, i64 %t11
  %t13 = load i32, ptr %t12, align 4
  %t14 = sub nsw i32 %t13, %t7
  store i32 %t14, ptr %t12, align 4
  br label %L3
L3:
  %t15 = load i32, ptr %v32, align 4
  %t16 = add nsw i32 %t15, 1
  store i32 %t16, ptr %v32, align 4
  br label %L1
L4:
  %t17 = load ptr, ptr %this.addr, align 8
  ret ptr %t17
}

$"??$?ZJ@?$vec@$01J@@QEAAAEAU0@AEBU0@@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

