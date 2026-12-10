target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?fill@@YAHPEAHPEAUStr@@H@Z"(ptr %a0, ptr %a1, i32 %a2) {
L0:
  %v20 = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store ptr %a0, ptr %v20, align 8
  store ptr %a1, ptr %v21, align 8
  store i32 %a2, ptr %v22, align 4
  store i32 0, ptr %v24, align 4
  store i32 0, ptr %v25, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v25, align 4
  %t1 = load i32, ptr %v22, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v25, align 4
  %t4 = load ptr, ptr %v20, align 8
  %t5 = load i32, ptr %v25, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t4, i64 %t7
  store i32 %t3, ptr %t8, align 4
  %t9 = load ptr, ptr %v21, align 8
  %t10 = load i32, ptr %v25, align 4
  %t11 = sext i32 %t10 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr %t9, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = load i32, ptr %v24, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v24, align 4
  br label %L3
L3:
  %t17 = load i32, ptr %v25, align 4
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %v25, align 4
  br label %L1
L4:
  %t19 = load i32, ptr %v24, align 4
  ret i32 %t19
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v28 = alloca [200 x i32], align 4
  %v29 = alloca [200 x [8 x i8]], align 4
  %v30 = alloca [100 x [4 x i8]], align 4
  %v31 = alloca i32, align 4
  store i64 0, ptr %m0, align 8
  br label %L1
L1:
  %t0 = load i64, ptr %m0, align 8
  %t1 = icmp ult i64 %t0, 200
  br i1 %t1, label %L2, label %L3
L2:
  %t2 = mul i64 %t0, 8
  %t3 = getelementptr inbounds i8, ptr %v29, i64 %t2
  %t4 = call ptr @"??0Str@@QEAA@XZ"(ptr %t3)
  %t5 = load i64, ptr %m0, align 8
  %t6 = add i64 %t5, 1
  store i64 %t6, ptr %m0, align 8
  br label %L1
L3:
  store i64 0, ptr %m1, align 8
  br label %L4
L4:
  %t7 = load i64, ptr %m1, align 8
  %t8 = icmp ult i64 %t7, 100
  br i1 %t8, label %L5, label %L6
L5:
  %t9 = mul i64 %t7, 4
  %t10 = getelementptr inbounds i8, ptr %v30, i64 %t9
  store i32 7, ptr %t10, align 4
  %t11 = load i64, ptr %m1, align 8
  %t12 = add i64 %t11, 1
  store i64 %t12, ptr %m1, align 8
  br label %L4
L6:
  %t13 = load i32, ptr @"static.27.0", align 4
  %t14 = call i32 @"?fill@@YAHPEAHPEAUStr@@H@Z"(ptr %v28, ptr %v29, i32 %t13)
  store i32 %t14, ptr %v31, align 4
  %t15 = load i32, ptr %v31, align 4
  %t16 = sext i32 99 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %v30, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t15, %t19
  %t21 = sext i32 0 to i64
  %t22 = mul i64 %t21, 4
  %t23 = getelementptr inbounds i8, ptr %v30, i64 %t22
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 1000
  %t26 = add nsw i32 %t20, %t25
  store i64 200, ptr %m2, align 8
  br label %L7
L7:
  %t27 = load i64, ptr %m2, align 8
  %t28 = icmp ne i64 %t27, 0
  br i1 %t28, label %L8, label %L9
L8:
  %t29 = sub i64 %t27, 1
  store i64 %t29, ptr %m2, align 8
  %t30 = mul i64 %t29, 8
  %t31 = getelementptr inbounds i8, ptr %v29, i64 %t30
  call void @"??1Str@@QEAA@XZ"(ptr %t31)
  br label %L7
L9:
  ret i32 %t26
}

define linkonce_odr dso_local ptr @"??0Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 0, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Str@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Str@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Str@@QEAA@XZ" = comdat any

@"static.27.0" = internal global i32 200, align 4

