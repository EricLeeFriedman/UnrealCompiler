target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v29 = alloca [4 x i8], align 4
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca [4 x i8], align 4
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [3 x ptr], align 8
  %v34 = alloca i32, align 4
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %t0 = call ptr @"??0?$Bits@UAlloc@@@@QEAA@XZ"(ptr %v29)
  %t1 = call ptr @"??0?$Bits@UAlloc@@@@QEAA@_NH@Z"(ptr %v30, i1 zeroext false, i32 5)
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 4, i1 false)
  store i32 2, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  store i32 7, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 24, i1 false)
  store ptr %v31, ptr %v33, align 8
  %t2 = getelementptr inbounds i8, ptr %v33, i64 8
  store ptr %v32, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %v33, i64 16
  store ptr %v31, ptr %t3, align 8
  store i32 0, ptr %v34, align 4
  store ptr %v33, ptr %m0, align 8
  %t4 = getelementptr inbounds i8, ptr %v33, i64 24
  store ptr %t4, ptr %m1, align 8
  br label %L1
L1:
  %t5 = load ptr, ptr %m0, align 8
  %t6 = load ptr, ptr %m1, align 8
  %t7 = icmp ne ptr %t5, %t6
  br i1 %t7, label %L2, label %L4
L2:
  %t8 = load ptr, ptr %m0, align 8
  store ptr %t8, ptr %v35, align 8
  %t9 = load ptr, ptr %v35, align 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = load i32, ptr %v34, align 4
  %t13 = add nsw i32 %t12, %t11
  store i32 %t13, ptr %v34, align 4
  %t14 = load ptr, ptr %v35, align 8
  %t15 = load ptr, ptr %t14, align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = icmp eq i32 %t16, 7
  br i1 %t17, label %L5, label %L6
L5:
  %t18 = load ptr, ptr %v35, align 8
  store ptr null, ptr %t18, align 8
  br label %L6
L6:
  br label %L3
L3:
  %t19 = load ptr, ptr %m0, align 8
  %t20 = getelementptr inbounds i8, ptr %t19, i64 8
  store ptr %t20, ptr %m0, align 8
  br label %L1
L4:
  %t21 = sext i32 0 to i64
  %t22 = mul i64 %t21, 8
  %t23 = getelementptr inbounds i8, ptr %v33, i64 %t22
  store ptr %t23, ptr %v36, align 8
  %t24 = load ptr, ptr %v36, align 8
  store ptr %t24, ptr %v37, align 8
  %t25 = load i32, ptr %v29, align 4
  %t26 = load i32, ptr %v30, align 4
  %t27 = add nsw i32 %t25, %t26
  %t28 = load i32, ptr %v34, align 4
  %t29 = add nsw i32 %t27, %t28
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 8
  %t32 = getelementptr inbounds i8, ptr %v33, i64 %t31
  %t33 = load ptr, ptr %t32, align 8
  %t34 = icmp eq ptr %t33, null
  br i1 %t34, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t35 = phi i32 [ 100, %L7 ], [ 0, %L8 ]
  %t36 = add nsw i32 %t29, %t35
  %t37 = load ptr, ptr %v37, align 8
  %t38 = load ptr, ptr %t37, align 8
  %t39 = load i32, ptr %t38, align 4
  %t40 = add nsw i32 %t36, %t39
  ret i32 %t40
}

define linkonce_odr dso_local ptr @"??0?$Bits@UAlloc@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 1, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0?$Bits@UAlloc@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0?$Bits@UAlloc@@@@QEAA@_NH@Z"(ptr %this, i1 zeroext %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i8, align 1
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v22, align 1
  store i32 %a1, ptr %v23, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %v23, align 4
  %t4 = load i8, ptr %v22, align 1
  %t5 = trunc i8 %t4 to i1
  %t6 = zext i1 %t5 to i32
  %t7 = add nsw i32 %t3, %t6
  store i32 %t7, ptr %t2, align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0?$Bits@UAlloc@@@@QEAA@_NH@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

