target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [2 x i8], align 2
  %v25 = alloca [8 x i8], align 2
  %v26 = alloca i32, align 4
  %v27 = alloca i32, align 4
  %v28 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 2 %v25, i8 0, i64 8, i1 false)
  store i32 0, ptr %v26, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v26, align 4
  %t1 = icmp slt i32 %t0, 4
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v26, align 4
  %t3 = add nsw i32 %t2, 1
  %t4 = load i32, ptr %v26, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 2
  %t7 = getelementptr inbounds i8, ptr %v25, i64 %t6
  %t8 = trunc i32 %t3 to i16
  %t9 = load i16, ptr %t7, align 1
  %t10 = and i16 %t9, -32
  %t11 = and i16 %t8, 31
  %t12 = shl i16 %t11, 0
  %t13 = or i16 %t10, %t12
  store i16 %t13, ptr %t7, align 1
  %t14 = load i32, ptr %v26, align 4
  %t15 = mul nsw i32 10, %t14
  %t16 = load i32, ptr %v26, align 4
  %t17 = sext i32 %t16 to i64
  %t18 = mul i64 %t17, 2
  %t19 = getelementptr inbounds i8, ptr %v25, i64 %t18
  %t20 = trunc i32 %t15 to i16
  %t21 = load i16, ptr %t19, align 1
  %t22 = and i16 %t21, -65505
  %t23 = and i16 %t20, 2047
  %t24 = shl i16 %t23, 5
  %t25 = or i16 %t22, %t24
  store i16 %t25, ptr %t19, align 1
  br label %L3
L3:
  %t26 = load i32, ptr %v26, align 4
  %t27 = add nsw i32 %t26, 1
  store i32 %t27, ptr %v26, align 4
  br label %L1
L4:
  store i32 0, ptr %v27, align 4
  store ptr %v25, ptr %m0, align 8
  %t28 = getelementptr inbounds i8, ptr %v25, i64 8
  store ptr %t28, ptr %m1, align 8
  br label %L5
L5:
  %t29 = load ptr, ptr %m0, align 8
  %t30 = load ptr, ptr %m1, align 8
  %t31 = icmp ne ptr %t29, %t30
  br i1 %t31, label %L6, label %L8
L6:
  %t32 = load ptr, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %m2, ptr align 2 %t32, i64 2, i1 false)
  %t33 = load i16, ptr %m2, align 2
  %t34 = call ptr @"??0Unpacked@@QEAA@UPacked@@@Z"(ptr %v28, i16 %t33)
  %t35 = load i32, ptr %v28, align 4
  %t36 = mul nsw i32 %t35, 100
  %t37 = getelementptr inbounds i8, ptr %v28, i64 4
  %t38 = load i32, ptr %t37, align 4
  %t39 = add nsw i32 %t36, %t38
  %t40 = load i32, ptr %v27, align 4
  %t41 = add nsw i32 %t40, %t39
  store i32 %t41, ptr %v27, align 4
  br label %L7
L7:
  %t42 = load ptr, ptr %m0, align 8
  %t43 = getelementptr inbounds i8, ptr %t42, i64 2
  store ptr %t43, ptr %m0, align 8
  br label %L5
L8:
  %t44 = load i32, ptr %v27, align 4
  ret i32 %t44
}

define linkonce_odr dso_local ptr @"??0Unpacked@@QEAA@UPacked@@@Z"(ptr %this, i16 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca [2 x i8], align 2
  store ptr %this, ptr %this.addr, align 8
  store i16 %a0, ptr %v19, align 2
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i8, ptr %v19, align 1
  %t3 = trunc i8 %t2 to i5
  %t4 = zext i5 %t3 to i32
  store i32 %t4, ptr %t1, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 4
  %t6 = load i16, ptr %v19, align 1
  %t7 = lshr i16 %t6, 5
  %t8 = trunc i16 %t7 to i11
  %t9 = zext i11 %t8 to i32
  store i32 %t9, ptr %t5, align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0Unpacked@@QEAA@UPacked@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

