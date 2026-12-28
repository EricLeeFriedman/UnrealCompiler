target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?buf@@3PAHA" = dso_local global [8 x i32] [i32 10, i32 11, i32 12, i32 13, i32 14, i32 15, i32 16, i32 17], align 16

@"?cells@Table@@2PAHA" = dso_local global [16 x i32] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v37 = alloca [1 x i8], align 1
  %v38 = alloca [1 x i8], align 1
  %v39 = alloca [1 x i8], align 1
  %v40 = alloca [256 x i8], align 4
  %v41 = alloca i32, align 4
  %t0 = call ptr @"??ATable@@SAAEAHH@Z"(i32 3)
  store i32 5, ptr %t0, align 4
  %t1 = call ptr @"??ATable@@SAAEAHHH@Z"(i32 1, i32 2)
  store i32 7, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 256, i1 false)
  store i32 0, ptr %v41, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v41, align 4
  %t3 = icmp slt i32 %t2, 64
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr %v41, align 4
  %t5 = sub nsw i32 64, %t4
  %t6 = load i32, ptr %v41, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %v40, i64 %t8
  store i32 %t5, ptr %t9, align 4
  br label %L3
L3:
  %t10 = load i32, ptr %v41, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %v41, align 4
  br label %L1
L4:
  %t12 = call ptr @"??AGrid@@QEAAAEAHXZ"(ptr %v40)
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %t12, align 4
  %t15 = call ptr @"??AGrid@@QEAAAEAHHJ@Z"(ptr %v40, i32 3, i32 2)
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %t15, align 4
  %t18 = call ptr @"??BPointer@@QEAAPEAHXZ"(ptr %v39)
  %t19 = call i32 @"??BIndex@@QEAAHXZ"(ptr %v38)
  %t20 = sext i32 %t19 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t18, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = call i32 @"??BIndex@@QEAAHXZ"(ptr %v38)
  %t25 = call ptr @"??BPointer@@QEAAPEAHXZ"(ptr %v39)
  %t26 = sext i32 %t24 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = add nsw i32 %t23, %t29
  %t31 = call ptr @"??AGrid@@QEAAAEAHXZ"(ptr %v40)
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t30, %t32
  %t34 = call ptr @"??AGrid@@QEAAAEAHHJ@Z"(ptr %v40, i32 4, i32 5)
  %t35 = load i32, ptr %t34, align 4
  %t36 = add nsw i32 %t33, %t35
  %t37 = call ptr @"??AGrid@@QEAAAEAHH@Z"(ptr %v40, i32 3)
  %t38 = load i32, ptr %t37, align 4
  %t39 = add nsw i32 %t36, %t38
  %t40 = call ptr @"??ATable@@SAAEAHH@Z"(i32 3)
  %t41 = load i32, ptr %t40, align 4
  %t42 = add nsw i32 %t39, %t41
  %t43 = call ptr @"??ATable@@SAAEAHHH@Z"(i32 1, i32 2)
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t42, %t44
  ret i32 %t45
}

define linkonce_odr dso_local ptr @"??ATable@@SAAEAHH@Z"(i32 %a0) comdat {
L0:
  %v30 = alloca i32, align 4
  store i32 %a0, ptr %v30, align 4
  %t0 = load i32, ptr %v30, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr @"?cells@Table@@2PAHA", i64 %t2
  ret ptr %t3
}

$"??ATable@@SAAEAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??ATable@@SAAEAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v32, align 4
  store i32 %a1, ptr %v33, align 4
  %t0 = load i32, ptr %v32, align 4
  %t1 = mul nsw i32 %t0, 4
  %t2 = load i32, ptr %v33, align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr @"?cells@Table@@2PAHA", i64 %t5
  ret ptr %t6
}

$"??ATable@@SAAEAHHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??AGrid@@QEAAAEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"??AGrid@@QEAAAEAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??AGrid@@QEAAAEAHHJ@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca i32, align 4
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v24, align 4
  store i32 %a1, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v24, align 4
  %t2 = load i32, ptr %v25, align 4
  %t3 = mul nsw i32 %t2, 8
  %t4 = add nsw i32 %t1, %t3
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t0, i64 %t6
  ret ptr %t7
}

$"??AGrid@@QEAAAEAHHJ@Z" = comdat any

define linkonce_odr dso_local ptr @"??BPointer@@QEAAPEAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret ptr @"?buf@@3PAHA"
}

$"??BPointer@@QEAAPEAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BIndex@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 3
}

$"??BIndex@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??AGrid@@QEAAAEAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v22, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??AGrid@@QEAAAEAHH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

