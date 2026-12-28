target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"run"() {
L0:
  %v31 = alloca [8 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v31, i8 0, i64 8, i1 false)
  store i32 1, ptr %v31, align 4
  %t0 = getelementptr inbounds i8, ptr %v31, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = call i32 @"add"(i32 2, i32 3)
  %t2 = call double @"scale"(ptr %v31, double 0x4000000000000000, i32 1)
  %t3 = fptosi double %t2 to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = call i8 @"first"(ptr @.str.0, i32 1)
  %t7 = sext i8 %t6 to i32
  %t8 = icmp eq i32 %t7, 105
  %t9 = zext i1 %t8 to i32
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t5, %t10
  %t12 = call i32 @"both"(i32 4, i32 5)
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t11, %t13
  %t15 = fpext float 0x4004000000000000 to double
  %t16 = call i32 @"twice"(double %t15)
  %t17 = mul nsw i32 %t16, 10000000
  %t18 = add nsw i32 %t14, %t17
  ret i32 %t18
}

define internal i32 @"add"(i32 %a0, i32 %a1) {
L0:
  %v15 = alloca i32, align 4
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  store i32 %a1, ptr %v16, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = load i32, ptr %v16, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal double @"scale"(ptr %a0, double %a1, i32 %a2) {
L0:
  %v18 = alloca ptr, align 8
  %v19 = alloca double, align 8
  %v20 = alloca i32, align 4
  store ptr %a0, ptr %v18, align 8
  store double %a1, ptr %v19, align 8
  store i32 %a2, ptr %v20, align 4
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v18, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  %t6 = load double, ptr %v19, align 8
  %t7 = sitofp i32 %t5 to double
  %t8 = fmul double %t7, %t6
  %t9 = load i32, ptr %v20, align 4
  %t10 = sitofp i32 %t9 to double
  %t11 = fadd double %t8, %t10
  ret double %t11
}

define internal i8 @"first"(ptr %a0, i32 %a1) {
L0:
  %v22 = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %a0, ptr %v22, align 8
  store i32 %a1, ptr %v23, align 4
  %t0 = load ptr, ptr %v22, align 8
  %t1 = load i32, ptr %v23, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  ret i8 %t4
}

define internal i32 @"both"(i32 %a0, i32 %a1) {
L0:
  %v25 = alloca i16, align 2
  %v26 = alloca i16, align 2
  %t0 = trunc i32 %a0 to i16
  store i16 %t0, ptr %v25, align 2
  %t1 = trunc i32 %a1 to i16
  store i16 %t1, ptr %v26, align 2
  %t2 = load i16, ptr %v25, align 2
  %t3 = sext i16 %t2 to i32
  %t4 = mul nsw i32 %t3, 1000
  %t5 = load i16, ptr %v26, align 2
  %t6 = sext i16 %t5 to i32
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

define internal i32 @"twice"(double %a0) {
L0:
  %v28 = alloca float, align 4
  %t0 = fptrunc double %a0 to float
  store float %t0, ptr %v28, align 4
  %t1 = load float, ptr %v28, align 4
  %t2 = fmul float %t1, 0x4000000000000000
  %t3 = fptosi float %t2 to i32
  ret i32 %t3
}

@.str.0 = private unnamed_addr constant [3 x i8] c"hi\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

