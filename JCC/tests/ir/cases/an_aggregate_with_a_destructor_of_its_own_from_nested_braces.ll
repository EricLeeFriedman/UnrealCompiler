target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Count@@3HA" = dso_local global i32 0, align 4

define dso_local void @"??1Iter@C@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?Count@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?Count@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

define dso_local void @"?Read@C@@SA?AUIter@1@PEAU1@@Z"(ptr sret([24 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = icmp ne ptr %t0, null
  %t2 = xor i1 %t1, true
  br i1 %t2, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 24, i1 false)
  ret void
L2:
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %ret, i8 0, i64 24, i1 false)
  %t3 = load ptr, ptr %v22, align 8
  store ptr %t3, ptr %ret, align 8
  %t4 = getelementptr inbounds i8, ptr %ret, i64 8
  %t5 = load ptr, ptr %v22, align 8
  store ptr %t5, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %ret, i64 16
  %t7 = load ptr, ptr %v22, align 8
  store ptr %t7, ptr %t6, align 8
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [4 x i8], align 4
  %v31 = alloca i32, align 4
  %v32 = alloca [24 x i8], align 8
  %v33 = alloca [24 x i8], align 8
  %v34 = alloca [12 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v30, i8 0, i64 4, i1 false)
  store i32 5, ptr %v30, align 4
  store i32 0, ptr %v31, align 4
  call void @"?Read@C@@SA?AUIter@1@PEAU1@@Z"(ptr sret([24 x i8]) align 8 %v32, ptr %v30)
  %t0 = sext i32 2 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr %v32, i64 %t1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = load i32, ptr %v31, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v31, align 4
  call void @"?Read@C@@SA?AUIter@1@PEAU1@@Z"(ptr sret([24 x i8]) align 8 %v33, ptr null)
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %v33, i64 %t8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = icmp eq ptr %t10, null
  br i1 %t11, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t12 = phi i32 [ 10, %L1 ], [ 0, %L2 ]
  %t13 = load i32, ptr %v31, align 4
  %t14 = add nsw i32 %t13, %t12
  store i32 %t14, ptr %v31, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 12, i1 false)
  store i32 1, ptr %v34, align 4
  %t15 = getelementptr inbounds i8, ptr %v34, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t15, i8 0, i64 8, i1 false)
  store i32 2, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  store i32 3, ptr %t16, align 4
  %t17 = load i32, ptr %v34, align 4
  %t18 = getelementptr inbounds i8, ptr %v34, i64 4
  %t19 = sext i32 0 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = getelementptr inbounds i8, ptr %v34, i64 4
  %t24 = sext i32 1 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t22, %t27
  %t29 = mul nsw i32 %t28, 100
  %t30 = add nsw i32 %t17, %t29
  %t31 = load i32, ptr %v31, align 4
  %t32 = add nsw i32 %t31, %t30
  store i32 %t32, ptr %v31, align 4
  call void @"??1P@@QEAA@XZ"(ptr %v34)
  call void @"??1Iter@C@@QEAA@XZ"(ptr %v33)
  call void @"??1Iter@C@@QEAA@XZ"(ptr %v32)
  %t33 = load i32, ptr %v31, align 4
  %t34 = load i32, ptr @"?Count@@3HA", align 4
  %t35 = mul nsw i32 %t34, 1000
  %t36 = add nsw i32 %t33, %t35
  ret i32 %t36
}

define linkonce_odr dso_local void @"??1P@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?Count@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?Count@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1P@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

