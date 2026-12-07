target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v33 = alloca i32, align 4
  store i32 %a0, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  %t1 = load i32, ptr %v33, align 4
  %t2 = add nsw i32 %t0, %t1
  ret i32 %t2
}

define internal double @"lambda.2"(ptr %closure, double %a0) {
L0:
  %v33 = alloca double, align 8
  store double %a0, ptr %v33, align 8
  %t0 = load double, ptr %v33, align 8
  %t1 = load double, ptr %v33, align 8
  %t2 = fadd double %t0, %t1
  ret double %t2
}

define dso_local i32 @"?q1@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v32 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v32, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.1"(ptr %v32, i32 4)
  %t1 = call double @"lambda.2"(ptr %v32, double 0x3FF8000000000000)
  %t2 = fptosi double %t1 to i32
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

define dso_local i32 @"?q2@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v35 = alloca i32, align 4
  %v36 = alloca [4 x i8], align 4
  %v37 = alloca [8 x i8], align 8
  store i32 7, ptr %v35, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v36, i8 0, i64 4, i1 false)
  store i32 0, ptr %v36, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v37, i8 0, i64 8, i1 false)
  %t0 = sext i32 0 to i64
  store i64 %t0, ptr %v37, align 8
  store ptr %v35, ptr %m0, align 8
  call void @"??$modify@V<lambda_1>@?0??q2@@YAHXZ@UA@@@@YAXAEAUA@@AEBV<lambda_1>@?0??q2@@YAHXZ@@Z"(ptr %v36, ptr %m0)
  store ptr %v35, ptr %m1, align 8
  call void @"??$modify@V<lambda_2>@?0??q2@@YAHXZ@UB@@@@YAXAEAUB@@AEBV<lambda_2>@?0??q2@@YAHXZ@@Z"(ptr %v37, ptr %m1)
  %t1 = load i32, ptr %v36, align 4
  %t2 = load i64, ptr %v37, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define dso_local i32 @"?q3@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v41 = alloca i32, align 4
  store i32 100, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"??$apply@V<lambda_1>@?0??q3@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0??q3@@YAHXZ@@Z"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.7"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  store ptr %a1, ptr %v46, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v46, align 8
  %t3 = load i16, ptr %t2, align 2
  %t4 = sext i16 %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

define internal i32 @"lambda.8"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  store ptr %a1, ptr %v46, align 8
  %t0 = load ptr, ptr %v45, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v46, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?q4@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %v44 = alloca [1 x i8], align 1
  %v47 = alloca i32, align 4
  %v48 = alloca i16, align 2
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v44, ptr align 1 %m0, i64 1, i1 false)
  store i32 5, ptr %v47, align 4
  %t0 = trunc i32 2 to i16
  store i16 %t0, ptr %v48, align 2
  %t1 = call i32 @"lambda.7"(ptr %v44, ptr %v47, ptr %v48)
  store i32 1, ptr %m1, align 4
  %t2 = call i32 @"lambda.8"(ptr %v44, ptr %m1, ptr %v47)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?q1@@YAHXZ"()
  %t1 = call i32 @"?q2@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 100
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?q3@@YAHXZ"()
  %t5 = mul nsw i32 %t4, 100000
  %t6 = add nsw i32 %t3, %t5
  %t7 = call i32 @"?q4@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 10000000
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

define internal void @"lambda.9"(ptr %closure, ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v35, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load ptr, ptr %v35, align 8
  %t2 = load i32, ptr %t1, align 4
  call void @"?set@A@@QEAAXH@Z"(ptr %t0, i32 %t2)
  ret void
}

define linkonce_odr dso_local void @"??$modify@V<lambda_1>@?0??q2@@YAHXZ@UA@@@@YAXAEAUA@@AEBV<lambda_1>@?0??q2@@YAHXZ@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v23, align 8
  call void @"lambda.9"(ptr %t0, ptr %t1)
  ret void
}

$"??$modify@V<lambda_1>@?0??q2@@YAHXZ@UA@@@@YAXAEAUA@@AEBV<lambda_1>@?0??q2@@YAHXZ@@Z" = comdat any

define internal void @"lambda.10"(ptr %closure, ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v35, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load ptr, ptr %v35, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  call void @"?set@B@@QEAAXH@Z"(ptr %t0, i32 %t3)
  ret void
}

define linkonce_odr dso_local void @"??$modify@V<lambda_2>@?0??q2@@YAHXZ@UB@@@@YAXAEAUB@@AEBV<lambda_2>@?0??q2@@YAHXZ@@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load ptr, ptr %v23, align 8
  call void @"lambda.10"(ptr %t0, ptr %t1)
  ret void
}

$"??$modify@V<lambda_2>@?0??q2@@YAHXZ@UB@@@@YAXAEAUB@@AEBV<lambda_2>@?0??q2@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.11"(ptr %closure, ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v41, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v41, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal double @"lambda.12"(ptr %closure, ptr %a0) {
L0:
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v41, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = load ptr, ptr %v41, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = sitofp i32 %t3 to double
  %t5 = fadd double %t1, %t4
  ret double %t5
}

define linkonce_odr dso_local i32 @"??$apply@V<lambda_1>@?0??q3@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0??q3@@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %v28, align 8
  store i32 3, ptr %m0, align 4
  %t1 = call i32 @"lambda.11"(ptr %t0, ptr %m0)
  %t2 = load ptr, ptr %v28, align 8
  store double 0x4004000000000000, ptr %m1, align 8
  %t3 = call double @"lambda.12"(ptr %t2, ptr %m1)
  %t4 = fptosi double %t3 to i32
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"??$apply@V<lambda_1>@?0??q3@@YAHXZ@@@YAH$$QEAV<lambda_1>@?0??q3@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"?set@A@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v14 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v14, align 4
  %t0 = load i32, ptr %v14, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 %t0, ptr %t1, align 4
  ret void
}

$"?set@A@@QEAAXH@Z" = comdat any

define linkonce_odr dso_local void @"?set@B@@QEAAXH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = sext i32 %t1 to i64
  store i64 %t3, ptr %t2, align 8
  ret void
}

$"?set@B@@QEAAXH@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

