target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"?frames@@YA_J_J0@Z"(i64 %a0, i64 %a1) {
L0:
  %v26 = alloca i64, align 8
  %v27 = alloca i64, align 8
  store i64 %a0, ptr %v26, align 8
  store i64 %a1, ptr %v27, align 8
  %t0 = load i64, ptr %v26, align 8
  %t1 = load i64, ptr %v27, align 8
  %t2 = sub nsw i64 %t0, %t1
  %t3 = load i64, ptr %v26, align 8
  %t4 = trunc i64 %t3 to i32
  %t5 = call i64 @"?Clamp@@YA_J_JHH@Z"(i64 %t2, i32 0, i32 %t4)
  ret i64 %t5
}

define dso_local double @"?copied@@YANN@Z"(double %a0) {
L0:
  %v38 = alloca double, align 8
  %v40 = alloca [4 x double], align 8
  %v41 = alloca [4 x double], align 8
  store double %a0, ptr %v38, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v40, i8 0, i64 32, i1 false)
  %t0 = load double, ptr %v38, align 8
  store double %t0, ptr %v40, align 8
  %t1 = getelementptr inbounds i8, ptr %v40, i64 8
  %t2 = sitofp i32 2 to double
  store double %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %v40, i64 16
  %t4 = sitofp i32 3 to double
  store double %t4, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %v40, i64 24
  %t6 = sitofp i32 4 to double
  store double %t6, ptr %t5, align 8
  call void @"??$Copy@$$BY03N@@YAXAEAY03NAEAY03$$CBN@Z"(ptr %v41, ptr %v40)
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 8
  %t9 = getelementptr inbounds i8, ptr %v41, i64 %t8
  %t10 = load double, ptr %t9, align 8
  %t11 = sext i32 3 to i64
  %t12 = mul i64 %t11, 8
  %t13 = getelementptr inbounds i8, ptr %v41, i64 %t12
  %t14 = load double, ptr %t13, align 8
  %t15 = fadd double %t10, %t14
  ret double %t15
}

define dso_local i32 @"?written_then_deduced@@YAHXZ"() {
L0:
  %v58 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v58, i8 0, i64 16, i1 false)
  store ptr null, ptr %v58, align 8
  %t0 = getelementptr inbounds i8, ptr %v58, i64 8
  store i32 4, ptr %t0, align 4
  %t1 = call i32 @"??$count_of@UComponent@@H@@YAHAEAU?$Pair@PEAUComponent@@H@@@Z"(ptr %v58)
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 10 to i64
  %t1 = sext i32 3 to i64
  %t2 = call i64 @"?frames@@YA_J_J0@Z"(i64 %t0, i64 %t1)
  %t3 = sext i32 10 to i64
  %t4 = sext i32 30 to i64
  %t5 = call i64 @"?frames@@YA_J_J0@Z"(i64 %t3, i64 %t4)
  %t6 = add nsw i64 %t2, %t5
  %t7 = sitofp i32 1 to double
  %t8 = call double @"?copied@@YANN@Z"(double %t7)
  %t9 = sitofp i64 %t6 to double
  %t10 = fadd double %t9, %t8
  %t11 = fptosi double %t10 to i32
  %t12 = call i32 @"?written_then_deduced@@YAHXZ"()
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

define linkonce_odr dso_local i64 @"?Clamp@@YA_J_JHH@Z"(i64 %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v22 = alloca i64, align 8
  %v23 = alloca i32, align 4
  %v24 = alloca i32, align 4
  store i64 %a0, ptr %v22, align 8
  store i32 %a1, ptr %v23, align 4
  store i32 %a2, ptr %v24, align 4
  %t0 = load i64, ptr %v22, align 8
  %t1 = load i32, ptr %v23, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = load i32, ptr %v24, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = call i64 @"??$Clamp@_J@@YA_J_J00@Z"(i64 %t0, i64 %t2, i64 %t4)
  ret i64 %t5
}

$"?Clamp@@YA_J_JHH@Z" = comdat any

define linkonce_odr dso_local void @"??$Copy@$$BY03N@@YAXAEAY03NAEAY03$$CBN@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %v31, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr %t0, ptr %t1, i64 32, i1 false)
  ret void
}

$"??$Copy@$$BY03N@@YAXAEAY03NAEAY03$$CBN@Z" = comdat any

define linkonce_odr dso_local i32 @"??$count_of@UComponent@@H@@YAHAEAU?$Pair@PEAUComponent@@H@@@Z"(ptr %a0) comdat {
L0:
  %v54 = alloca ptr, align 8
  store ptr %a0, ptr %v54, align 8
  %t0 = load ptr, ptr %v54, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  ret i32 %t3
}

$"??$count_of@UComponent@@H@@YAHAEAU?$Pair@PEAUComponent@@H@@@Z" = comdat any

define linkonce_odr dso_local i64 @"??$Clamp@_J@@YA_J_J00@Z"(i64 %a0, i64 %a1, i64 %a2) comdat {
L0:
  %v13 = alloca i64, align 8
  %v14 = alloca i64, align 8
  %v15 = alloca i64, align 8
  store i64 %a0, ptr %v13, align 8
  store i64 %a1, ptr %v14, align 8
  store i64 %a2, ptr %v15, align 8
  %t0 = load i64, ptr %v13, align 8
  %t1 = load i64, ptr %v14, align 8
  %t2 = icmp slt i64 %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  br label %L3
L2:
  %t3 = load i64, ptr %v13, align 8
  %t4 = load i64, ptr %v15, align 8
  %t5 = icmp sgt i64 %t3, %t4
  br i1 %t5, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t6 = phi ptr [ %v15, %L4 ], [ %v13, %L5 ]
  br label %L3
L3:
  %t7 = phi ptr [ %v14, %L1 ], [ %t6, %L6 ]
  %t8 = load i64, ptr %t7, align 8
  ret i64 %t8
}

$"??$Clamp@_J@@YA_J_J00@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

