target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?counted@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?into_else@@YAHH@Z"(i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = icmp sgt i32 %t0, 9
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  %t2 = load i32, ptr %v15, align 4
  %t3 = icmp sgt i32 %t2, 5
  br i1 %t3, label %L4, label %L5
L4:
  %t4 = load i32, ptr %v15, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr %v15, align 4
  br label %L6
L5:
  br label %L3
L3:
  %t6 = load i32, ptr %v15, align 4
  %t7 = add nsw i32 %t6, 2
  store i32 %t7, ptr %v15, align 4
  br label %L6
L6:
  %t8 = load i32, ptr %v15, align 4
  ret i32 %t8
}

define dso_local i32 @"?into_loop@@YAHPEAH_N@Z"(ptr %a0, i1 zeroext %a1) {
L0:
  %v17 = alloca ptr, align 8
  %v18 = alloca i8, align 1
  %v20 = alloca i32, align 4
  store ptr %a0, ptr %v17, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v18, align 1
  %t1 = load i8, ptr %v18, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L4
L4:
  store i32 0, ptr %v20, align 4
  br label %L7
L7:
  %t3 = load i32, ptr %v20, align 4
  %t4 = icmp slt i32 %t3, 3
  br i1 %t4, label %L8, label %L10
L8:
  %t5 = load ptr, ptr %v17, align 8
  %t6 = load i32, ptr %v20, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t5, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp eq i32 %t10, 7
  br i1 %t11, label %L11, label %L12
L11:
  %t12 = load i32, ptr %v20, align 4
  ret i32 %t12
L12:
  br label %L9
L9:
  %t13 = load i32, ptr %v20, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr %v20, align 4
  br label %L7
L10:
  %t15 = load ptr, ptr %v17, align 8
  %t16 = mul i64 1, 4
  %t17 = getelementptr inbounds i8, ptr %t15, i64 %t16
  store ptr %t17, ptr %v17, align 8
  br label %L3
L3:
  br label %L5
L5:
  %t18 = load ptr, ptr %v17, align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = icmp ne i32 %t19, 0
  br i1 %t20, label %L4, label %L6
L6:
  %t21 = sub nsw i32 0, 1
  ret i32 %t21
}

define dso_local i32 @"?with_object@@YAHH@Z"(i32 %a0) {
L0:
  %v21 = alloca i32, align 4
  %v23 = alloca [1 x i8], align 1
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  store i32 0, ptr %v24, align 4
  br label %L4
L4:
  %t2 = load i32, ptr %v24, align 4
  %t3 = icmp slt i32 %t2, 2
  br i1 %t3, label %L5, label %L7
L5:
  %t4 = load i32, ptr %v21, align 4
  %t5 = add nsw i32 %t4, 10
  store i32 %t5, ptr %v21, align 4
  br label %L3
L3:
  %t6 = load i32, ptr %v21, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %v21, align 4
  br label %L6
L6:
  %t8 = load i32, ptr %v24, align 4
  %t9 = add nsw i32 %t8, 1
  store i32 %t9, ptr %v24, align 4
  br label %L4
L7:
  %t10 = load i32, ptr %v21, align 4
  call void @"??1Counter@@QEAA@XZ"(ptr %v23)
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v26 = alloca [7 x i32], align 4
  %v27 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 28, i1 false)
  store i32 1, ptr %v26, align 4
  %t0 = getelementptr inbounds i8, ptr %v26, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v26, i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v26, i64 12
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v26, i64 16
  store i32 7, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v26, i64 20
  store i32 0, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v26, i64 24
  store i32 0, ptr %t5, align 4
  %t6 = call i32 @"?into_else@@YAHH@Z"(i32 10)
  %t7 = call i32 @"?into_else@@YAHH@Z"(i32 7)
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?into_else@@YAHH@Z"(i32 3)
  %t11 = mul nsw i32 %t10, 10000
  %t12 = add nsw i32 %t9, %t11
  store i32 %t12, ptr %v27, align 4
  %t13 = call i32 @"?into_loop@@YAHPEAH_N@Z"(ptr %v26, i1 zeroext true)
  %t14 = call i32 @"?into_loop@@YAHPEAH_N@Z"(ptr %v26, i1 zeroext false)
  %t15 = mul nsw i32 %t14, 10
  %t16 = add nsw i32 %t13, %t15
  %t17 = load i32, ptr %v27, align 4
  %t18 = add nsw i32 %t17, %t16
  store i32 %t18, ptr %v27, align 4
  %t19 = call i32 @"?with_object@@YAHH@Z"(i32 0)
  %t20 = mul nsw i32 %t19, 1000
  %t21 = call i32 @"?with_object@@YAHH@Z"(i32 1)
  %t22 = mul nsw i32 %t21, 100000
  %t23 = add nsw i32 %t20, %t22
  %t24 = load i32, ptr @"?counted@@3HA", align 4
  %t25 = mul nsw i32 %t24, 10000000
  %t26 = add nsw i32 %t23, %t25
  %t27 = load i32, ptr %v27, align 4
  %t28 = add nsw i32 %t27, %t26
  store i32 %t28, ptr %v27, align 4
  %t29 = load i32, ptr %v27, align 4
  ret i32 %t29
}

define linkonce_odr dso_local void @"??1Counter@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?counted@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?counted@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counter@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

