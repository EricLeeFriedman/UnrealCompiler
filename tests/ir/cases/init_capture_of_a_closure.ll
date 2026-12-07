target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v38 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = sext i32 3 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v37 = alloca i32, align 4
  %v38 = alloca [16 x i8], align 4
  %v39 = alloca [16 x i8], align 8
  %v40 = alloca i32, align 4
  %v41 = alloca i32, align 4
  store i32 3, ptr %v37, align 4
  %t0 = call ptr @"??0Big@@QEAA@H@Z"(ptr %v38, i32 5)
  call void @llvm.memset.p0.i64(ptr align 8 %v39, i8 0, i64 16, i1 false)
  %t1 = load i32, ptr %v37, align 4
  store i32 %t1, ptr %m0, align 4
  %t2 = call i32 @"??$run@V<lambda_1>@?0??0@YAHXZ@@Task@@QEAAH$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %v39, ptr %m0)
  store i32 %t2, ptr %v40, align 4
  store ptr %v38, ptr %m1, align 8
  %t3 = call i32 @"??$run@V<lambda_2>@?0??0@YAHXZ@@Task@@QEAAH$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z"(ptr %v39, ptr %m1)
  store i32 %t3, ptr %v41, align 4
  %t4 = load i32, ptr %v40, align 4
  %t5 = mul nsw i32 %t4, 1000
  %t6 = load i32, ptr %v41, align 4
  %t7 = add nsw i32 %t5, %t6
  ret i32 %t7
}

define linkonce_odr dso_local ptr @"??0Big@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  %v22 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %v22, align 4
  br label %L1
L1:
  %t2 = load i32, ptr %v22, align 4
  %t3 = icmp slt i32 %t2, 4
  br i1 %t3, label %L2, label %L4
L2:
  %t4 = load i32, ptr %v18, align 4
  %t5 = load i32, ptr %v22, align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %v22, align 4
  %t9 = sext i32 %t8 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t7, i64 %t10
  store i32 %t6, ptr %t11, align 4
  br label %L3
L3:
  %t12 = load i32, ptr %v22, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v22, align 4
  br label %L1
L4:
  %t14 = load ptr, ptr %this.addr, align 8
  ret ptr %t14
}

$"??0Big@@QEAA@H@Z" = comdat any

define internal i32 @"lambda.2"(ptr %closure, i1 zeroext %a0) {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v34, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v35, align 1
  %t1 = load i8, ptr %v35, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v34, align 8
  %t4 = call i32 @"lambda.0"(ptr %t3)
  br label %L3
L2:
  %t5 = sub nsw i32 0, 1
  br label %L3
L3:
  %t6 = phi i32 [ %t4, %L1 ], [ %t5, %L2 ]
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$run@V<lambda_1>@?0??0@YAHXZ@@Task@@QEAAH$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v33 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call ptr @"??$Forward@V<lambda_1>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t1, i64 4, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v33, ptr align 4 %m0, i64 4, i1 false)
  %t2 = call i32 @"lambda.2"(ptr %v33, i1 zeroext true)
  %t3 = mul nsw i32 %t2, 10
  %t4 = call i32 @"lambda.2"(ptr %v33, i1 zeroext false)
  %t5 = add nsw i32 %t3, %t4
  %t6 = add nsw i32 %t5, 20
  ret i32 %t6
}

$"??$run@V<lambda_1>@?0??0@YAHXZ@@Task@@QEAAH$$QEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define internal i32 @"lambda.3"(ptr %closure, i1 zeroext %a0) {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca i8, align 1
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v34, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v35, align 1
  %t1 = load i8, ptr %v35, align 1
  %t2 = trunc i8 %t1 to i1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v34, align 8
  %t4 = call i32 @"lambda.1"(ptr %t3)
  br label %L3
L2:
  %t5 = sub nsw i32 0, 1
  br label %L3
L3:
  %t6 = phi i32 [ %t4, %L1 ], [ %t5, %L2 ]
  ret i32 %t6
}

define linkonce_odr dso_local i32 @"??$run@V<lambda_2>@?0??0@YAHXZ@@Task@@QEAAH$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v33 = alloca [8 x i8], align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = call ptr @"??$Forward@V<lambda_2>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %t0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %t1, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v33, ptr align 8 %m0, i64 8, i1 false)
  %t2 = call i32 @"lambda.3"(ptr %v33, i1 zeroext true)
  %t3 = mul nsw i32 %t2, 10
  %t4 = call i32 @"lambda.3"(ptr %v33, i1 zeroext false)
  %t5 = add nsw i32 %t3, %t4
  %t6 = add nsw i32 %t5, 20
  ret i32 %t6
}

$"??$run@V<lambda_2>@?0??0@YAHXZ@@Task@@QEAAH$$QEAV<lambda_2>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@V<lambda_1>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$Forward@V<lambda_1>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_1>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$Forward@V<lambda_2>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z"(ptr %a0) comdat {
L0:
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  %t0 = load ptr, ptr %v12, align 8
  ret ptr %t0
}

$"??$Forward@V<lambda_2>@?0??run@@YAHXZ@@@YA$$QEAV<lambda_2>@?0??run@@YAHXZ@AEAV0?0??1@YAHXZ@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

