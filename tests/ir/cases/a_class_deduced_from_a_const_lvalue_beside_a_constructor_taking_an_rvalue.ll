target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"lambda.0"(ptr %closure, ptr sret([16 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v34 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v34, align 8
  store ptr %a0, ptr %v39, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v34, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call ptr @"??0?$Opt@PEAUS@@@@QEAA@AEBQEAUS@@@Z"(ptr %ret, ptr %t4)
  br label %L3
L2:
  %t6 = call ptr @"??0?$Opt@PEAUS@@@@QEAA@XZ"(ptr %ret)
  br label %L3
L3:
  ret void
}

define internal void @"lambda.1"(ptr %closure, ptr sret([16 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v35 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v35, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v35, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call ptr @"??0?$Opt@PEAUS@@@@QEAA@AEBQEAUS@@@Z"(ptr %ret, ptr %t4)
  br label %L3
L2:
  %t6 = call ptr @"??0?$Opt@PEAUS@@@@QEAA@XZ"(ptr %ret)
  br label %L3
L3:
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v32 = alloca [4 x i8], align 4
  %v33 = alloca [1 x ptr], align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca [16 x i8], align 8
  %v37 = alloca [16 x i8], align 8
  %v38 = alloca i32, align 4
  %v40 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v32, i8 0, i64 4, i1 false)
  store i32 5, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v33, i8 0, i64 8, i1 false)
  store ptr %v32, ptr %v33, align 8
  store ptr %v33, ptr %v34, align 8
  store ptr null, ptr %v35, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = call ptr @"??0?$Opt@PEAUS@@@@QEAA@AEBQEAUS@@@Z"(ptr %v36, ptr %t0)
  %t2 = sext i32 0 to i64
  %t3 = mul i64 %t2, 8
  %t4 = getelementptr inbounds i8, ptr %v33, i64 %t3
  %t5 = call ptr @"??0?$Opt@PEAUS@@@@QEAA@AEBQEAUS@@@Z"(ptr %v37, ptr %t4)
  %t6 = load ptr, ptr %v34, align 8
  store ptr %t6, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t7 = load i64, ptr %m0, align 8
  %t8 = call i32 @"??$call@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@PEAUS@@@Z"(i64 %t7, ptr %v32)
  store i32 %t8, ptr %v38, align 4
  %t9 = load ptr, ptr %v35, align 8
  store ptr %t9, ptr %m3, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m3, i64 8, i1 false)
  %t10 = load i64, ptr %m2, align 8
  %t11 = call i32 @"??$call@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@PEAUS@@@Z"(i64 %t10, ptr %v32)
  store i32 %t11, ptr %v40, align 4
  %t12 = load ptr, ptr %v36, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = getelementptr inbounds i8, ptr %v37, i64 8
  %t15 = load i8, ptr %t14, align 1
  %t16 = trunc i8 %t15 to i1
  %t17 = zext i1 %t16 to i32
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 %t13, %t18
  %t20 = load i32, ptr %v38, align 4
  %t21 = mul nsw i32 %t20, 100
  %t22 = add nsw i32 %t19, %t21
  %t23 = load i32, ptr %v40, align 4
  %t24 = add nsw i32 %t23, 2
  %t25 = mul nsw i32 %t24, 1000
  %t26 = add nsw i32 %t22, %t25
  ret i32 %t26
}

define linkonce_odr dso_local ptr @"??0?$Opt@PEAUS@@@@QEAA@AEBQEAUS@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
  %t3 = load ptr, ptr %t2, align 8
  store ptr %t3, ptr %t1, align 8
  %t4 = getelementptr inbounds i8, ptr %t1, i64 8
  %t5 = zext i1 true to i8
  store i8 %t5, ptr %t4, align 1
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0?$Opt@PEAUS@@@@QEAA@AEBQEAUS@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0?$Opt@PEAUS@@@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr null, ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = zext i1 false to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0?$Opt@PEAUS@@@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@PEAUS@@@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v26 = alloca [8 x i8], align 8
  %v27 = alloca ptr, align 8
  %v30 = alloca [16 x i8], align 8
  store i64 %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  call void @"lambda.0"(ptr %v26, ptr sret([16 x i8]) align 8 %v30, ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %v30, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v30, align 8
  %t5 = load i32, ptr %t4, align 4
  br label %L3
L2:
  %t6 = sub nsw i32 0, 1
  br label %L3
L3:
  %t7 = phi i32 [ %t5, %L1 ], [ %t6, %L2 ]
  ret i32 %t7
}

$"??$call@V<lambda_1>@?1??run@@YAHXZ@@@YAHV<lambda_1>@?1??run@@YAHXZ@PEAUS@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$call@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@PEAUS@@@Z"(i64 %a0, ptr %a1) comdat {
L0:
  %v26 = alloca [8 x i8], align 8
  %v27 = alloca ptr, align 8
  %v30 = alloca [16 x i8], align 8
  store i64 %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v27, align 8
  call void @"lambda.1"(ptr %v26, ptr sret([16 x i8]) align 8 %v30, ptr %t0)
  %t1 = getelementptr inbounds i8, ptr %v30, i64 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load ptr, ptr %v30, align 8
  %t5 = load i32, ptr %t4, align 4
  br label %L3
L2:
  %t6 = sub nsw i32 0, 1
  br label %L3
L3:
  %t7 = phi i32 [ %t5, %L1 ], [ %t6, %L2 ]
  ret i32 %t7
}

$"??$call@V<lambda_2>@?1??run@@YAHXZ@@@YAHV<lambda_2>@?1??run@@YAHXZ@PEAUS@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

