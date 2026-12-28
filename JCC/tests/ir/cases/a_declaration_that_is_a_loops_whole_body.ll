target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?n@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?picked@@YAX_N@Z"(i1 zeroext %a0) {
L0:
  %v18 = alloca i8, align 1
  %v20 = alloca [4 x i8], align 4
  %v21 = alloca [4 x i8], align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v18, align 1
  %t1 = load i8, ptr %v18, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = call ptr @"??0S@@QEAA@H@Z"(ptr %v20, i32 4)
  call void @"??1S@@QEAA@XZ"(ptr %v20)
  br label %L3
L2:
  %t4 = call ptr @"??0S@@QEAA@H@Z"(ptr %v21, i32 5)
  call void @"??1S@@QEAA@XZ"(ptr %v21)
  br label %L3
L3:
  %t5 = load i32, ptr @"?n@@3HA", align 4
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t6, 7
  store i32 %t7, ptr @"?n@@3HA", align 4
  ret void
}

define dso_local void @"?rounds@@YAXXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v23 = alloca i32, align 4
  %v24 = alloca [4 x i8], align 4
  %v25 = alloca i32, align 4
  %v26 = alloca [4 x i8], align 4
  %v27 = alloca [4 x i8], align 4
  %v28 = alloca [2 x i32], align 4
  %v29 = alloca i32, align 4
  %v30 = alloca [4 x i8], align 4
  store i32 0, ptr %v23, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v23, align 4
  %t1 = icmp slt i32 %t0, 2
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = call ptr @"??0S@@QEAA@H@Z"(ptr %v24, i32 1)
  call void @"??1S@@QEAA@XZ"(ptr %v24)
  br label %L3
L3:
  %t3 = load i32, ptr %v23, align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr %v23, align 4
  br label %L1
L4:
  %t5 = load i32, ptr @"?n@@3HA", align 4
  %t6 = mul nsw i32 %t5, 3
  %t7 = add nsw i32 %t6, 2
  store i32 %t7, ptr @"?n@@3HA", align 4
  store i32 0, ptr %v25, align 4
  br label %L5
L5:
  %t8 = load i32, ptr %v25, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v25, align 4
  %t10 = icmp slt i32 %t8, 2
  br i1 %t10, label %L6, label %L7
L6:
  %t11 = call ptr @"??0S@@QEAA@H@Z"(ptr %v26, i32 3)
  call void @"??1S@@QEAA@XZ"(ptr %v26)
  br label %L5
L7:
  %t12 = load i32, ptr @"?n@@3HA", align 4
  %t13 = mul nsw i32 %t12, 3
  %t14 = add nsw i32 %t13, 2
  store i32 %t14, ptr @"?n@@3HA", align 4
  store i32 0, ptr %v25, align 4
  br label %L8
L8:
  %t15 = call ptr @"??0S@@QEAA@H@Z"(ptr %v27, i32 5)
  call void @"??1S@@QEAA@XZ"(ptr %v27)
  br label %L9
L9:
  %t16 = load i32, ptr %v25, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %v25, align 4
  %t18 = load i32, ptr %v25, align 4
  %t19 = icmp slt i32 %t18, 2
  br i1 %t19, label %L8, label %L10
L10:
  %t20 = load i32, ptr @"?n@@3HA", align 4
  %t21 = mul nsw i32 %t20, 3
  %t22 = add nsw i32 %t21, 2
  store i32 %t22, ptr @"?n@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 8, i1 false)
  store i32 0, ptr %v28, align 4
  %t23 = getelementptr inbounds i8, ptr %v28, i64 4
  store i32 0, ptr %t23, align 4
  store ptr %v28, ptr %m0, align 8
  %t24 = getelementptr inbounds i8, ptr %v28, i64 8
  store ptr %t24, ptr %m1, align 8
  br label %L11
L11:
  %t25 = load ptr, ptr %m0, align 8
  %t26 = load ptr, ptr %m1, align 8
  %t27 = icmp ne ptr %t25, %t26
  br i1 %t27, label %L12, label %L14
L12:
  %t28 = load ptr, ptr %m0, align 8
  %t29 = load i32, ptr %t28, align 4
  store i32 %t29, ptr %v29, align 4
  %t30 = load i32, ptr %v29, align 4
  %t31 = add nsw i32 %t30, 6
  %t32 = call ptr @"??0S@@QEAA@H@Z"(ptr %v30, i32 %t31)
  call void @"??1S@@QEAA@XZ"(ptr %v30)
  br label %L13
L13:
  %t33 = load ptr, ptr %m0, align 8
  %t34 = getelementptr inbounds i8, ptr %t33, i64 4
  store ptr %t34, ptr %m0, align 8
  br label %L11
L14:
  %t35 = load i32, ptr @"?n@@3HA", align 4
  %t36 = mul nsw i32 %t35, 3
  %t37 = add nsw i32 %t36, 2
  store i32 %t37, ptr @"?n@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?rounds@@YAXXZ"()
  call void @"?picked@@YAX_N@Z"(i1 zeroext true)
  call void @"?picked@@YAX_N@Z"(i1 zeroext false)
  %t0 = load i32, ptr @"?n@@3HA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?n@@3HA", align 4
  %t1 = mul nsw i32 %t0, 3
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?n@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

