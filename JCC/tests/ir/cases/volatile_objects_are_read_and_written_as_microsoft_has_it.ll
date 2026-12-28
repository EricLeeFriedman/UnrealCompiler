target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Ready@@3_NC" = dso_local global i8 0, align 1

@"?Shared@@3REAHEA" = dso_local global ptr null, align 8

define dso_local i32 @"?Wait@@YAHH@Z"(i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  %v19 = alloca i32, align 4
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  store i32 0, ptr %v19, align 4
  store i32 0, ptr %v20, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v20, align 4
  %t1 = load i32, ptr %v17, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L5, label %L6
L5:
  %t3 = load atomic volatile i8, ptr @"?Ready@@3_NC" acquire, align 1
  %t4 = trunc i8 %t3 to i1
  %t5 = xor i1 %t4, true
  br label %L6
L6:
  %t6 = phi i1 [ false, %L1 ], [ %t5, %L5 ]
  br i1 %t6, label %L2, label %L4
L2:
  %t7 = load i32, ptr %v19, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v19, align 4
  br label %L3
L3:
  %t9 = load i32, ptr %v20, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %v20, align 4
  br label %L1
L4:
  %t11 = load i32, ptr %v19, align 4
  ret i32 %t11
}

define dso_local i32 @"?Read@@YAHPEAUCounter@@@Z"(ptr %a0) {
L0:
  %v21 = alloca ptr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %v21, align 8
  %t1 = load atomic volatile i32, ptr %t0 acquire, align 4
  %t2 = load ptr, ptr %v21, align 8
  %t3 = load atomic volatile i32, ptr %t2 acquire, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr %v21, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t4, %t7
  ret i32 %t8
}

define dso_local void @"?Write@@YAXPEAUCounter@@PEC_JPECM@Z"(ptr %a0, ptr %a1, ptr %a2) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  store ptr %a2, ptr %v25, align 8
  %t0 = load ptr, ptr %v23, align 8
  store atomic volatile i32 3, ptr %t0 release, align 4
  %t1 = load ptr, ptr %v23, align 8
  %t2 = load atomic volatile i32, ptr %t1 acquire, align 4
  %t3 = add nsw i32 %t2, 2
  store atomic volatile i32 %t3, ptr %t1 release, align 4
  %t4 = load ptr, ptr %v23, align 8
  %t5 = load atomic volatile i32, ptr %t4 acquire, align 4
  %t6 = add nsw i32 %t5, 1
  store atomic volatile i32 %t6, ptr %t4 release, align 4
  %t7 = load ptr, ptr %v24, align 8
  %t8 = sext i32 7 to i64
  store atomic volatile i64 %t8, ptr %t7 release, align 8
  %t9 = load ptr, ptr %v25, align 8
  store atomic volatile float 0x3FF8000000000000, ptr %t9 release, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca [8 x i8], align 4
  %v29 = alloca i64, align 8
  %v30 = alloca float, align 4
  %v31 = alloca i32, align 4
  %v32 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v28, i8 0, i64 8, i1 false)
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v29, align 8
  %t1 = sitofp i32 0 to float
  store float %t1, ptr %v30, align 4
  call void @"?Write@@YAXPEAUCounter@@PEC_JPECM@Z"(ptr %v28, ptr %v29, ptr %v30)
  %t2 = call i32 @"?Read@@YAHPEAUCounter@@@Z"(ptr %v28)
  %t3 = mul nsw i32 %t2, 31
  %t4 = load atomic volatile i64, ptr %v29 acquire, align 8
  %t5 = trunc i64 %t4 to i32
  %t6 = add nsw i32 %t3, %t5
  %t7 = load atomic volatile float, ptr %v30 acquire, align 4
  %t8 = sitofp i32 2 to float
  %t9 = fmul float %t7, %t8
  %t10 = fptosi float %t9 to i32
  %t11 = add nsw i32 %t6, %t10
  store i32 %t11, ptr %v31, align 4
  %t12 = zext i1 true to i8
  store atomic volatile i8 %t12, ptr @"?Ready@@3_NC" release, align 1
  %t13 = load i32, ptr %v31, align 4
  %t14 = mul nsw i32 %t13, 31
  %t15 = call i32 @"?Wait@@YAHH@Z"(i32 5)
  %t16 = add nsw i32 %t14, %t15
  store i32 %t16, ptr %v31, align 4
  store i32 9, ptr %v32, align 4
  store atomic volatile ptr %v32, ptr @"?Shared@@3REAHEA" release, align 8
  %t17 = load i32, ptr %v31, align 4
  %t18 = mul nsw i32 %t17, 31
  %t19 = load atomic volatile ptr, ptr @"?Shared@@3REAHEA" acquire, align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

