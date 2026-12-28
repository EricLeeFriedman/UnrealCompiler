target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = internal global i32 0, align 4

@"?ended@@3HA" = internal global i32 0, align 4

@"?order@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?one@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v23 = alloca i32, align 4
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = call ptr @llvm.stacksave.p0()
  store ptr %t3, ptr %m0, align 8
  %v25 = alloca i8, i64 %t2, align 16
  %t4 = udiv i64 %t2, 4
  store i64 0, ptr %m1, align 8
  br label %L1
L1:
  %t5 = load i64, ptr %m1, align 8
  %t6 = icmp ult i64 %t5, %t4
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = getelementptr inbounds [4 x i8], ptr %v25, i64 %t5
  %t8 = call ptr @"??0S@@QEAA@XZ"(ptr %t7)
  %t9 = add i64 %t5, 1
  store i64 %t9, ptr %m1, align 8
  br label %L1
L3:
  store i64 %t4, ptr %m2, align 8
  %t10 = load i32, ptr %v23, align 4
  %t11 = sub nsw i32 %t10, 1
  %t12 = sext i32 %t11 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %v25, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = load i64, ptr %m2, align 8
  store i64 %t16, ptr %m3, align 8
  br label %L4
L4:
  %t17 = load i64, ptr %m3, align 8
  %t18 = icmp ne i64 %t17, 0
  br i1 %t18, label %L5, label %L6
L5:
  %t19 = sub i64 %t17, 1
  store i64 %t19, ptr %m3, align 8
  %t20 = getelementptr inbounds [4 x i8], ptr %v25, i64 %t19
  call void @"??1S@@QEAA@XZ"(ptr %t20)
  br label %L4
L6:
  %t21 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t21)
  ret i32 %t15
}

define dso_local i32 @"?two@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v26 = alloca i32, align 4
  store i32 %a0, ptr %v26, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = load i32, ptr %v26, align 4
  %t3 = add nsw i32 %t2, 1
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = mul i64 %t1, %t5
  %t7 = call ptr @llvm.stacksave.p0()
  store ptr %t7, ptr %m0, align 8
  %v28 = alloca i8, i64 %t6, align 16
  %t8 = udiv i64 %t6, 4
  store i64 0, ptr %m1, align 8
  br label %L1
L1:
  %t9 = load i64, ptr %m1, align 8
  %t10 = icmp ult i64 %t9, %t8
  br i1 %t10, label %L2, label %L3
L2:
  %t11 = getelementptr inbounds [4 x i8], ptr %v28, i64 %t9
  %t12 = call ptr @"??0S@@QEAA@XZ"(ptr %t11)
  %t13 = add i64 %t9, 1
  store i64 %t13, ptr %m1, align 8
  br label %L1
L3:
  store i64 %t8, ptr %m2, align 8
  %t14 = mul i64 %t4, 4
  %t15 = mul i64 %t1, %t14
  %t16 = udiv i64 %t15, 4
  %t17 = trunc i64 %t16 to i32
  %t18 = load i64, ptr %m2, align 8
  store i64 %t18, ptr %m3, align 8
  br label %L4
L4:
  %t19 = load i64, ptr %m3, align 8
  %t20 = icmp ne i64 %t19, 0
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = sub i64 %t19, 1
  store i64 %t21, ptr %m3, align 8
  %t22 = getelementptr inbounds [4 x i8], ptr %v28, i64 %t21
  call void @"??1S@@QEAA@XZ"(ptr %t22)
  br label %L4
L6:
  %t23 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t23)
  ret i32 %t17
}

define dso_local void @"?trivial_ctor@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v29 = alloca i32, align 4
  %v32 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = call ptr @llvm.stacksave.p0()
  store ptr %t3, ptr %m0, align 8
  %v31 = alloca i8, i64 %t2, align 16
  %t4 = udiv i64 %t2, 4
  store i64 0, ptr %m1, align 8
  br label %L1
L1:
  %t5 = load i64, ptr %m1, align 8
  %t6 = icmp ult i64 %t5, %t4
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = getelementptr inbounds [4 x i8], ptr %v31, i64 %t5
  %t8 = add i64 %t5, 1
  store i64 %t8, ptr %m1, align 8
  br label %L1
L3:
  store i64 %t4, ptr %m2, align 8
  store i32 0, ptr %v32, align 4
  br label %L4
L4:
  %t9 = load i32, ptr %v32, align 4
  %t10 = load i32, ptr %v29, align 4
  %t11 = icmp slt i32 %t9, %t10
  br i1 %t11, label %L5, label %L7
L5:
  %t12 = load i32, ptr %v32, align 4
  %t13 = load i32, ptr %v32, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %v31, i64 %t15
  store i32 %t12, ptr %t16, align 4
  br label %L6
L6:
  %t17 = load i32, ptr %v32, align 4
  %t18 = add nsw i32 %t17, 1
  store i32 %t18, ptr %v32, align 4
  br label %L4
L7:
  %t19 = load i64, ptr %m2, align 8
  store i64 %t19, ptr %m3, align 8
  br label %L8
L8:
  %t20 = load i64, ptr %m3, align 8
  %t21 = icmp ne i64 %t20, 0
  br i1 %t21, label %L9, label %L10
L9:
  %t22 = sub i64 %t20, 1
  store i64 %t22, ptr %m3, align 8
  %t23 = getelementptr inbounds [4 x i8], ptr %v31, i64 %t22
  call void @"??1D@@QEAA@XZ"(ptr %t23)
  br label %L8
L10:
  %t24 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t24)
  ret void
}

define dso_local void @"?loop@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %v33 = alloca i32, align 4
  %v35 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  store i32 0, ptr %v35, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v35, align 4
  %t1 = load i32, ptr %v33, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v35, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = call ptr @llvm.stacksave.p0()
  store ptr %t6, ptr %m0, align 8
  %v36 = alloca i8, i64 %t5, align 16
  %t7 = udiv i64 %t5, 4
  store i64 0, ptr %m1, align 8
  br label %L5
L5:
  %t8 = load i64, ptr %m1, align 8
  %t9 = icmp ult i64 %t8, %t7
  br i1 %t9, label %L6, label %L7
L6:
  %t10 = getelementptr inbounds [4 x i8], ptr %v36, i64 %t8
  %t11 = call ptr @"??0S@@QEAA@XZ"(ptr %t10)
  %t12 = add i64 %t8, 1
  store i64 %t12, ptr %m1, align 8
  br label %L5
L7:
  store i64 %t7, ptr %m2, align 8
  %t13 = load i32, ptr %v35, align 4
  %t14 = icmp eq i32 %t13, 2
  br i1 %t14, label %L8, label %L9
L8:
  %t15 = load i64, ptr %m2, align 8
  store i64 %t15, ptr %m3, align 8
  br label %L10
L10:
  %t16 = load i64, ptr %m3, align 8
  %t17 = icmp ne i64 %t16, 0
  br i1 %t17, label %L11, label %L12
L11:
  %t18 = sub i64 %t16, 1
  store i64 %t18, ptr %m3, align 8
  %t19 = getelementptr inbounds [4 x i8], ptr %v36, i64 %t18
  call void @"??1S@@QEAA@XZ"(ptr %t19)
  br label %L10
L12:
  %t20 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t20)
  br label %L4
L9:
  %t21 = load i32, ptr %v35, align 4
  %t22 = icmp eq i32 %t21, 1
  br i1 %t22, label %L13, label %L14
L13:
  %t23 = load i64, ptr %m2, align 8
  store i64 %t23, ptr %m4, align 8
  br label %L15
L15:
  %t24 = load i64, ptr %m4, align 8
  %t25 = icmp ne i64 %t24, 0
  br i1 %t25, label %L16, label %L17
L16:
  %t26 = sub i64 %t24, 1
  store i64 %t26, ptr %m4, align 8
  %t27 = getelementptr inbounds [4 x i8], ptr %v36, i64 %t26
  call void @"??1S@@QEAA@XZ"(ptr %t27)
  br label %L15
L17:
  %t28 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t28)
  br label %L3
L14:
  %t29 = load i64, ptr %m2, align 8
  store i64 %t29, ptr %m5, align 8
  br label %L18
L18:
  %t30 = load i64, ptr %m5, align 8
  %t31 = icmp ne i64 %t30, 0
  br i1 %t31, label %L19, label %L20
L19:
  %t32 = sub i64 %t30, 1
  store i64 %t32, ptr %m5, align 8
  %t33 = getelementptr inbounds [4 x i8], ptr %v36, i64 %t32
  call void @"??1S@@QEAA@XZ"(ptr %t33)
  br label %L18
L20:
  %t34 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t34)
  br label %L3
L3:
  %t35 = load i32, ptr %v35, align 4
  %t36 = add nsw i32 %t35, 1
  store i32 %t36, ptr %v35, align 4
  br label %L1
L4:
  ret void
}

define dso_local void @"?early@@YAXH@Z"(i32 %a0) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = call ptr @llvm.stacksave.p0()
  store ptr %t3, ptr %m0, align 8
  %v39 = alloca i8, i64 %t2, align 16
  %t4 = udiv i64 %t2, 4
  store i64 0, ptr %m1, align 8
  br label %L1
L1:
  %t5 = load i64, ptr %m1, align 8
  %t6 = icmp ult i64 %t5, %t4
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = getelementptr inbounds [4 x i8], ptr %v39, i64 %t5
  %t8 = call ptr @"??0S@@QEAA@XZ"(ptr %t7)
  %t9 = add i64 %t5, 1
  store i64 %t9, ptr %m1, align 8
  br label %L1
L3:
  store i64 %t4, ptr %m2, align 8
  %t10 = load i32, ptr %v37, align 4
  %t11 = icmp sgt i32 %t10, 1
  br i1 %t11, label %L4, label %L5
L4:
  %t12 = load i64, ptr %m2, align 8
  store i64 %t12, ptr %m3, align 8
  br label %L6
L6:
  %t13 = load i64, ptr %m3, align 8
  %t14 = icmp ne i64 %t13, 0
  br i1 %t14, label %L7, label %L8
L7:
  %t15 = sub i64 %t13, 1
  store i64 %t15, ptr %m3, align 8
  %t16 = getelementptr inbounds [4 x i8], ptr %v39, i64 %t15
  call void @"??1S@@QEAA@XZ"(ptr %t16)
  br label %L6
L8:
  %t17 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t17)
  ret void
L5:
  %t18 = load i64, ptr %m2, align 8
  store i64 %t18, ptr %m4, align 8
  br label %L9
L9:
  %t19 = load i64, ptr %m4, align 8
  %t20 = icmp ne i64 %t19, 0
  br i1 %t20, label %L10, label %L11
L10:
  %t21 = sub i64 %t19, 1
  store i64 %t21, ptr %m4, align 8
  %t22 = getelementptr inbounds [4 x i8], ptr %v39, i64 %t21
  call void @"??1S@@QEAA@XZ"(ptr %t22)
  br label %L9
L11:
  %t23 = load ptr, ptr %m0, align 8
  call void @llvm.stackrestore.p0(ptr %t23)
  %t24 = load i32, ptr @"?ended@@3HA", align 4
  %t25 = add nsw i32 %t24, 1
  store i32 %t25, ptr @"?ended@@3HA", align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v41 = alloca i32, align 4
  %t0 = call i32 @"?one@@YAHH@Z"(i32 3)
  %t1 = call i32 @"?two@@YAHH@Z"(i32 2)
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  store i32 %t3, ptr %v41, align 4
  call void @"?trivial_ctor@@YAXH@Z"(i32 3)
  call void @"?loop@@YAXH@Z"(i32 5)
  call void @"?early@@YAXH@Z"(i32 2)
  call void @"?early@@YAXH@Z"(i32 1)
  %t4 = load i32, ptr %v41, align 4
  %t5 = load i32, ptr @"?made@@3HA", align 4
  %t6 = mul nsw i32 %t5, 10000
  %t7 = add nsw i32 %t4, %t6
  %t8 = load i32, ptr @"?ended@@3HA", align 4
  %t9 = mul nsw i32 %t8, 1000000
  %t10 = add nsw i32 %t7, %t9
  %t11 = load i32, ptr @"?order@@3HA", align 4
  %t12 = and i32 %t11, 1023
  %t13 = mul nsw i32 %t12, 100000000
  %t14 = add nsw i32 %t10, %t13
  ret i32 %t14
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load i32, ptr @"?made@@3HA", align 4
  store i32 %t4, ptr %t1, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?order@@3HA", align 4
  %t1 = mul nsw i32 %t0, 7
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?order@@3HA", align 4
  %t5 = load i32, ptr @"?ended@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t7 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1D@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?order@@3HA", align 4
  %t1 = mul nsw i32 %t0, 5
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?order@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1D@@QEAA@XZ" = comdat any

declare ptr @llvm.stacksave.p0()

declare void @llvm.stackrestore.p0(ptr)

