target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0, ptr %a1) {
L0:
  %v31 = alloca ptr, align 8
  %v34 = alloca i32, align 4
  %v36 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v31, align 8
  store i32 %a0, ptr %v34, align 4
  store ptr %a1, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load i32, ptr %v34, align 4
  %t2 = call zeroext i1 @"??R?$Ref@$$A6A_NH@Z@@QEBA_NH@Z"(ptr %t0, i32 %t1)
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load i32, ptr %v34, align 4
  %t4 = load ptr, ptr %v31, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  br label %L3
L2:
  %t7 = load ptr, ptr %v31, align 8
  %t8 = load i32, ptr %t7, align 4
  br label %L3
L3:
  %t9 = phi i32 [ %t6, %L1 ], [ %t8, %L2 ]
  ret i32 %t9
}

define internal zeroext i1 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v37 = alloca i32, align 4
  store i32 %a0, ptr %v37, align 4
  %t0 = load i32, ptr %v37, align 4
  %t1 = icmp sgt i32 %t0, 2
  ret i1 %t1
}

define dso_local i32 @"?f@@YAHH@Z"(i32 %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [1 x i8], align 1
  %v31 = alloca i32, align 4
  %v33 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v31, align 4
  %t0 = load i32, ptr %v31, align 4
  store i32 %t0, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v33, ptr align 4 %m0, i64 4, i1 false)
  %t1 = call ptr @"??$?0V<lambda_2>@?0??f@@YAHH@Z@@?$Ref@$$A6A_NH@Z@@QEAA@$$QEAV<lambda_2>@?0??f@@YAHH@Z@@Z"(ptr %m1, ptr %m2)
  %t2 = call i32 @"lambda.0"(ptr %v33, i32 1, ptr %m1)
  %t3 = call ptr @"??$?0V<lambda_2>@?0??f@@YAHH@Z@@?$Ref@$$A6A_NH@Z@@QEAA@$$QEAV<lambda_2>@?0??f@@YAHH@Z@@Z"(ptr %m3, ptr %m4)
  %t4 = call i32 @"lambda.0"(ptr %v33, i32 5, ptr %m3)
  %t5 = mul nsw i32 %t4, 10
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?f@@YAHH@Z"(i32 7)
  ret i32 %t0
}

define linkonce_odr dso_local zeroext i1 @"??R?$Ref@$$A6A_NH@Z@@QEBA_NH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v27, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %v27, align 4
  %t6 = call zeroext i1 %t2(ptr %t4, i32 %t5)
  ret i1 %t6
}

$"??R?$Ref@$$A6A_NH@Z@@QEBA_NH@Z" = comdat any

define internal zeroext i1 @"lambda.2"(ptr %closure, ptr %a0, i32 %a1) {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  store ptr %a0, ptr %v29, align 8
  store i32 %a1, ptr %v30, align 4
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %v30, align 4
  %t2 = call zeroext i1 @"lambda.1"(ptr %t0, i32 %t1)
  ret i1 %t2
}

define linkonce_odr dso_local ptr @"??$?0V<lambda_2>@?0??f@@YAHH@Z@@?$Ref@$$A6A_NH@Z@@QEAA@$$QEAV<lambda_2>@?0??f@@YAHH@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v24, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr @"lambda.2.invoke", ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_2>@?0??f@@YAHH@Z@@?$Ref@$$A6A_NH@Z@@QEAA@$$QEAV<lambda_2>@?0??f@@YAHH@Z@@Z" = comdat any

define internal zeroext i1 @"lambda.2.invoke"(ptr %a0, i32 %a1) {
L0:
  %r = call zeroext i1 @"lambda.2"(ptr null, ptr %a0, i32 %a1)
  ret i1 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

