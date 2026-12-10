target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v35 = alloca [1 x i8], align 1
  %t0 = call i32 @"?run@?$Tree@H@@QEAAHXZ"(ptr %v35)
  ret i32 %t0
}

define internal zeroext i1 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v28 = alloca i32, align 4
  store i32 %a0, ptr %v28, align 4
  %t0 = load i32, ptr %v28, align 4
  %t1 = icmp sgt i32 %t0, 0
  ret i1 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?run@?$Tree@H@@QEAAHXZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v33 = alloca [8 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call ptr @"??$?0V<lambda_1>@Trav@?$Tree@H@@@?$Fn@$$A6A_NH@Z@@QEAA@V<lambda_1>@Trav@?$Tree@H@@@Z"(ptr %v33, i8 %t0)
  %t2 = getelementptr inbounds i8, ptr %v33, i64 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 %m3, i64 1, i1 false)
  %t3 = load i8, ptr %m2, align 1
  %t4 = call ptr @"??$?0V<lambda_2>@Trav@?$Tree@H@@@?$Fn@$$A6AXH@Z@@QEAA@V<lambda_2>@Trav@?$Tree@H@@@Z"(ptr %t2, i8 %t3)
  %t5 = load i32, ptr %v33, align 4
  %t6 = getelementptr inbounds i8, ptr %v33, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = add nsw i32 %t5, %t8
  ret i32 %t9
}

$"?run@?$Tree@H@@QEAAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@Trav@?$Tree@H@@@?$Fn@$$A6A_NH@Z@@QEAA@V<lambda_1>@Trav@?$Tree@H@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v17, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call zeroext i1 @"lambda.0"(ptr %v17, i32 1)
  %t3 = zext i1 %t2 to i32
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_1>@Trav@?$Tree@H@@@?$Fn@$$A6A_NH@Z@@QEAA@V<lambda_1>@Trav@?$Tree@H@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??$?0V<lambda_2>@Trav@?$Tree@H@@@?$Fn@$$A6AXH@Z@@QEAA@V<lambda_2>@Trav@?$Tree@H@@@Z"(ptr %this, i8 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca [1 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  store i8 %a0, ptr %v17, align 1
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"lambda.1"(ptr %v17, i32 1)
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??$?0V<lambda_2>@Trav@?$Tree@H@@@?$Fn@$$A6AXH@Z@@QEAA@V<lambda_2>@Trav@?$Tree@H@@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

