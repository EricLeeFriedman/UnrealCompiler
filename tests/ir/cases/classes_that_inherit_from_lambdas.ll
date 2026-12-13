target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v41, align 4
  %t0 = load i32, ptr %v41, align 4
  %t1 = mul nsw i32 %t0, 10
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.3"(ptr %closure, ptr %a0) {
L0:
  %v47 = alloca ptr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %v47, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %v40 = alloca [1 x i8], align 1
  %v42 = alloca [1 x i8], align 1
  %v44 = alloca [1 x i8], align 1
  %v45 = alloca i32, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v40, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v42, ptr align 1 %m1, i64 1, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v44, i8 0, i64 1, i1 false)
  %t0 = call i32 @"lambda.0"(ptr %v44, i32 5)
  %t1 = getelementptr inbounds i8, ptr %v44, i64 1
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 7, ptr %m2, align 4
  %t2 = call i32 @"lambda.1"(ptr %t1, ptr %m2)
  %t3 = add nsw i32 %t0, %t2
  store i32 %t3, ptr %v45, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m3, i8 0, i64 1, i1 false)
  %t4 = call i32 @"??$Call@U?$Overloaded@V<lambda_3>@?0??run@@YAHXZ@V<lambda_4>@?0??2@YAHXZ@@@@@YAH$$QEAU?$Overloaded@V<lambda_3>@?0??run@@YAHXZ@V<lambda_4>@?0??2@YAHXZ@@@@Z"(ptr %m3)
  %t5 = load i32, ptr %v45, align 4
  %t6 = add nsw i32 %t5, %t4
  store i32 %t6, ptr %v45, align 4
  %t7 = call ptr @"??0View@@QEAA@H@Z"(ptr %m6, i32 0)
  %t8 = load i32, ptr %m6, align 4
  %t9 = call ptr @"??0View@@QEAA@H@Z"(ptr %m7, i32 1)
  %t10 = load i32, ptr %m7, align 4
  %t11 = add nsw i32 %t8, %t10
  %t12 = call ptr @"??0View@@QEAA@H@Z"(ptr %m8, i32 2)
  %t13 = load i32, ptr %m8, align 4
  %t14 = add nsw i32 %t11, %t13
  %t15 = load i32, ptr %v45, align 4
  %t16 = add nsw i32 %t15, %t14
  store i32 %t16, ptr %v45, align 4
  %t17 = load i32, ptr %v45, align 4
  %t18 = add nsw i32 57, 514
  %t19 = add nsw i32 %t18, 77
  %t20 = icmp eq i32 %t17, %t19
  br i1 %t20, label %L1, label %L2
L1:
  br label %L3
L2:
  %t21 = load i32, ptr %v45, align 4
  br label %L3
L3:
  %t22 = phi i32 [ 0, %L1 ], [ %t21, %L2 ]
  ret i32 %t22
}

define internal i32 @"lambda.4"(ptr %closure, ptr %a0) {
L0:
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"??$Call@U?$Overloaded@V<lambda_3>@?0??run@@YAHXZ@V<lambda_4>@?0??2@YAHXZ@@@@@YAH$$QEAU?$Overloaded@V<lambda_3>@?0??run@@YAHXZ@V<lambda_4>@?0??2@YAHXZ@@@@Z"(ptr %a0) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  store i32 5, ptr %m0, align 4
  %t1 = call i32 @"lambda.4"(ptr %t0, ptr %m0)
  %t2 = load ptr, ptr %v24, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 1
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 7, ptr %m1, align 4
  %t4 = call i32 @"lambda.3"(ptr %t3, ptr %m1)
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"??$Call@U?$Overloaded@V<lambda_3>@?0??run@@YAHXZ@V<lambda_4>@?0??2@YAHXZ@@@@@YAH$$QEAU?$Overloaded@V<lambda_3>@?0??run@@YAHXZ@V<lambda_4>@?0??2@YAHXZ@@@@Z" = comdat any

define internal void @"lambda.6"(ptr %closure, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v38 = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  ret void
}

define linkonce_odr dso_local ptr @"??0View@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v35 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v35, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 0, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  %t2 = load ptr, ptr %this.addr, align 8
  store ptr %t2, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 8, i1 false)
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  %t4 = load ptr, ptr %this.addr, align 8
  store ptr %t4, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %t3, ptr align 1 %m2, i64 8, i1 false)
  %t5 = load i32, ptr %v35, align 4
  call void @"??$Visit@U?$Overloaded@V<lambda_1>@?0???0View@@QEAA@H@Z@V<lambda_2>@?0???02@QEAA@H@Z@@@@@YAX$$QEAU?$Overloaded@V<lambda_1>@?0???0View@@QEAA@H@Z@V<lambda_2>@?0???02@QEAA@H@Z@@@H@Z"(ptr %m0, i32 %t5)
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0View@@QEAA@H@Z" = comdat any

define internal void @"lambda.7"(ptr %closure, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  ret void
}

define internal void @"lambda.8"(ptr %closure, ptr %a0) {
L0:
  %this.addr = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %this.at = getelementptr inbounds i8, ptr %closure, i64 0
  %this = load ptr, ptr %this.at, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load double, ptr %t0, align 8
  %t2 = fptosi double %t1 to i32
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr, ptr %this.addr, align 8
  store i32 %t3, ptr %t4, align 4
  ret void
}

define linkonce_odr dso_local void @"??$Visit@U?$Overloaded@V<lambda_1>@?0???0View@@QEAA@H@Z@V<lambda_2>@?0???02@QEAA@H@Z@@@@@YAX$$QEAU?$Overloaded@V<lambda_1>@?0???0View@@QEAA@H@Z@V<lambda_2>@?0???02@QEAA@H@Z@@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [4 x i8], align 4
  %v28 = alloca ptr, align 8
  %v29 = alloca i32, align 4
  store ptr %a0, ptr %v28, align 8
  store i32 %a1, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v28, align 8
  store i32 5, ptr %m0, align 4
  call void @"lambda.7"(ptr %t2, ptr %m0)
  br label %L3
L2:
  %t3 = load i32, ptr %v29, align 4
  %t4 = icmp eq i32 %t3, 1
  br i1 %t4, label %L4, label %L5
L4:
  %t5 = load ptr, ptr %v28, align 8
  store double 0x4004000000000000, ptr %m1, align 8
  call void @"lambda.8"(ptr %t5, ptr %m1)
  br label %L6
L5:
  %t6 = load ptr, ptr %v28, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %m2, i8 0, i64 4, i1 false)
  store i32 7, ptr %m2, align 4
  call void @"lambda.6"(ptr %t7, ptr %m2)
  br label %L6
L6:
  br label %L3
L3:
  ret void
}

$"??$Visit@U?$Overloaded@V<lambda_1>@?0???0View@@QEAA@H@Z@V<lambda_2>@?0???02@QEAA@H@Z@@@@@YAX$$QEAU?$Overloaded@V<lambda_1>@?0???0View@@QEAA@H@Z@V<lambda_2>@?0???02@QEAA@H@Z@@@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

