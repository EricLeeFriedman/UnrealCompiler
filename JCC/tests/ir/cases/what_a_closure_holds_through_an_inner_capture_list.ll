target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@PEAHH@Z"(ptr %this, ptr %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca ptr, align 8
  %v16 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v15, align 8
  store i32 %a1, ptr %v16, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v15, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  %t4 = load i32, ptr %v16, align 4
  store i32 %t4, ptr %t3, align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Counted@@QEAA@PEAHH@Z" = comdat any

define internal void @"lambda.1"(ptr %closure) {
L0:
  %v26 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v26, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v31, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 10, %t2
  %t4 = load ptr, ptr %v31, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t5, %t3
  store i32 %t6, ptr %t4, align 4
  ret void
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %v26 = alloca ptr, align 8
  %v30 = alloca [16 x i8], align 8
  %v31 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = call ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %v30, ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %v30, i64 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %v31, align 4
  %t4 = load ptr, ptr %v26, align 8
  store ptr %t4, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v31, ptr %t5, align 8
  call void @"lambda.1"(ptr %m0)
  %t6 = load i32, ptr %v31, align 4
  call void @"??1Counted@@QEAA@XZ"(ptr %v30)
  ret i32 %t6
}

define linkonce_odr dso_local void @"??$by_reference@N@@YA?A_PAEBUCounted@@N@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0, double %a1) comdat {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca double, align 8
  store ptr %a0, ptr %v26, align 8
  store double %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = call ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %ret, ptr %t0)
  ret void
}

$"??$by_reference@N@@YA?A_PAEBUCounted@@N@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v18, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = load ptr, ptr %v18, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t4, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0Counted@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??1Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counted@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$which@V<lambda_1>@?1???$by_reference@N@@YA?A_PAEBUCounted@@N@Z@@@YAHV<lambda_1>@?1???$by_reference@N@@YA?A_PAEBUCounted@@N@Z@@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0)
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 1000, %t2
  %t4 = add nsw i32 %t1, %t3
  call void @"??1Counted@@QEAA@XZ"(ptr %a0)
  ret i32 %t4
}

$"??$which@V<lambda_1>@?1???$by_reference@N@@YA?A_PAEBUCounted@@N@Z@@@YAHV<lambda_1>@?1???$by_reference@N@@YA?A_PAEBUCounted@@N@Z@@Z" = comdat any

define internal void @"lambda.3"(ptr %closure) {
L0:
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v38, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v39, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 12
  store ptr %c2, ptr %v40, align 8
  %t0 = load ptr, ptr %v39, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v40, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 100, %t3
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr %v38, align 8
  store i32 %t5, ptr %t6, align 4
  ret void
}

define internal void @"lambda.4"(ptr %closure) {
L0:
  %v38 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v38, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v34, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v38, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v34 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v38 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v34, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  store ptr %c1, ptr %v33, align 8
  store i32 0, ptr %v38, align 4
  store ptr %v38, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = load ptr, ptr %v34, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t0, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 12
  %t5 = load ptr, ptr %v33, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t4, align 4
  call void @"lambda.3"(ptr %m0)
  store ptr %v38, ptr %m1, align 8
  %t8 = getelementptr inbounds i8, ptr %m1, i64 8
  %t9 = load ptr, ptr %v34, align 8
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %t8, align 4
  call void @"lambda.4"(ptr %m1)
  %t11 = load i32, ptr %v38, align 4
  ret i32 %t11
}

define linkonce_odr dso_local void @"??$by_initializer@H@@YA?A_PAEBUCounted@@HH@Z"(ptr sret([24 x i8]) align 8 %ret, ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %v35 = alloca i32, align 4
  store ptr %a0, ptr %v33, align 8
  store i32 %a1, ptr %v34, align 4
  store i32 %a2, ptr %v35, align 4
  %t0 = load i32, ptr %v34, align 4
  store i32 %t0, ptr %ret, align 4
  %t1 = getelementptr inbounds i8, ptr %ret, i64 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = call ptr @"??0Counted@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  ret void
}

$"??$by_initializer@H@@YA?A_PAEBUCounted@@HH@Z" = comdat any

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %v42 = alloca i32, align 4
  %v43 = alloca i32, align 4
  %v44 = alloca [16 x i8], align 8
  store i32 0, ptr %v42, align 4
  store i32 0, ptr %v43, align 4
  %t0 = call ptr @"??0Counted@@QEAA@PEAHH@Z"(ptr %v44, ptr %v42, i32 3)
  call void @"??$by_reference@N@@YA?A_PAEBUCounted@@N@Z"(ptr sret([16 x i8]) align 8 %m0, ptr %v44, double 0x0000000000000000)
  %t1 = call i32 @"??$which@V<lambda_1>@?1???$by_reference@N@@YA?A_PAEBUCounted@@N@Z@@@YAHV<lambda_1>@?1???$by_reference@N@@YA?A_PAEBUCounted@@N@Z@@Z"(ptr %m0)
  call void @"??$by_initializer@H@@YA?A_PAEBUCounted@@HH@Z"(ptr sret([24 x i8]) align 8 %m1, ptr %v44, i32 4, i32 0)
  %t2 = call i32 @"??$which@V<lambda_1>@?1???$by_initializer@H@@YA?A_PAEBUCounted@@HH@Z@@@YAHV<lambda_1>@?1???$by_initializer@H@@YA?A_PAEBUCounted@@HH@Z@@Z"(ptr %m1)
  %t3 = mul nsw i32 7, %t2
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %v43, align 4
  call void @"??1Counted@@QEAA@XZ"(ptr %v44)
  %t5 = load i32, ptr %v43, align 4
  %t6 = mul nsw i32 %t5, 100
  %t7 = load i32, ptr %v42, align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local i32 @"??$which@V<lambda_1>@?1???$by_initializer@H@@YA?A_PAEBUCounted@@HH@Z@@@YAHV<lambda_1>@?1???$by_initializer@H@@YA?A_PAEBUCounted@@HH@Z@@Z"(ptr %a0) comdat {
L0:
  %v22 = alloca ptr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %v22, align 8
  %t1 = call i32 @"lambda.2"(ptr %t0)
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 1000, %t2
  %t4 = add nsw i32 %t1, %t3
  %t5 = getelementptr inbounds i8, ptr %a0, i64 8
  call void @"??1Counted@@QEAA@XZ"(ptr %t5)
  ret i32 %t4
}

$"??$which@V<lambda_1>@?1???$by_initializer@H@@YA?A_PAEBUCounted@@HH@Z@@@YAHV<lambda_1>@?1???$by_initializer@H@@YA?A_PAEBUCounted@@HH@Z@@Z" = comdat any

