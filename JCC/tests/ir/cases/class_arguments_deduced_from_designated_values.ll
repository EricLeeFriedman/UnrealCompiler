target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?variables@@YAHXZ"() {
L0:
  %v31 = alloca [16 x i8], align 8
  %v32 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v31, i8 0, i64 16, i1 false)
  store double 0x4004000000000000, ptr %v31, align 8
  %t0 = getelementptr inbounds i8, ptr %v31, i64 8
  store i32 4, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 8, i1 false)
  store i8 120, ptr %v32, align 1
  %t1 = load double, ptr %v31, align 8
  %t2 = sitofp i32 10 to double
  %t3 = fmul double %t1, %t2
  %t4 = fptosi double %t3 to i32
  %t5 = getelementptr inbounds i8, ptr %v31, i64 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 100
  %t8 = add nsw i32 %t4, %t7
  %t9 = load i8, ptr %v32, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = add nsw i32 %t8, %t10
  %t12 = getelementptr inbounds i8, ptr %v32, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t11, %t13
  ret i32 %t14
}

define dso_local i32 @"?defaulted@@YAHXZ"() {
L0:
  %v34 = alloca [8 x i8], align 4
  %v35 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 8, i1 false)
  store i8 121, ptr %v34, align 1
  call void @llvm.memset.p0.i64(ptr align 4 %v35, i8 0, i64 8, i1 false)
  store i32 1, ptr %v35, align 4
  %t0 = getelementptr inbounds i8, ptr %v35, i64 4
  store i8 99, ptr %t0, align 1
  %t1 = trunc i64 4 to i32
  %t2 = mul nsw i32 %t1, 100
  %t3 = load i8, ptr %v34, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = add nsw i32 %t2, %t4
  %t6 = getelementptr inbounds i8, ptr %v35, i64 4
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t7 to i32
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

define dso_local i32 @"?temporaries@@YAHXZ"() {
L0:
  %v37 = alloca [16 x i8], align 8
  %v38 = alloca ptr, align 8
  %v39 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v37, i8 0, i64 16, i1 false)
  store i32 3, ptr %v37, align 4
  %t0 = getelementptr inbounds i8, ptr %v37, i64 8
  store double 0x4004000000000000, ptr %t0, align 8
  %t1 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 8)
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  store i8 122, ptr %t1, align 1
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 7, ptr %t2, align 4
  store ptr %t1, ptr %v38, align 8
  %t3 = load i32, ptr %v37, align 4
  %t4 = mul nsw i32 %t3, 1000
  %t5 = getelementptr inbounds i8, ptr %v37, i64 8
  %t6 = load double, ptr %t5, align 8
  %t7 = sitofp i32 10 to double
  %t8 = fmul double %t6, %t7
  %t9 = fptosi double %t8 to i32
  %t10 = add nsw i32 %t4, %t9
  %t11 = load ptr, ptr %v38, align 8
  %t12 = load i8, ptr %t11, align 1
  %t13 = sext i8 %t12 to i32
  %t14 = add nsw i32 %t10, %t13
  %t15 = load ptr, ptr %v38, align 8
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t14, %t17
  store i32 %t18, ptr %v39, align 4
  %t19 = load ptr, ptr %v38, align 8
  %t20 = icmp ne ptr %t19, null
  br i1 %t20, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t19, i64 8)
  br label %L2
L2:
  %t21 = load i32, ptr %v39, align 4
  ret i32 %t21
}

define dso_local i32 @"?skipped@@YAHXZ"() {
L0:
  %v41 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v41, i8 0, i64 16, i1 false)
  store i32 7, ptr %v41, align 4
  %t0 = getelementptr inbounds i8, ptr %v41, i64 8
  store double 0x400C000000000000, ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v41, i64 8
  %t2 = load double, ptr %t1, align 8
  %t3 = sitofp i32 10 to double
  %t4 = fmul double %t2, %t3
  %t5 = fptosi double %t4 to i32
  %t6 = load i32, ptr %v41, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?variables@@YAHXZ"()
  %t1 = call i32 @"?defaulted@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 3
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?temporaries@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 5
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?skipped@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

