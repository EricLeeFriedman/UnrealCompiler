target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v57 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 16
  store ptr %c1, ptr %v59, align 8
  %t0 = load ptr, ptr %v59, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v57, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp slt i32 %t1, %t4
  br i1 %t5, label %L1, label %L2
L1:
  %t6 = load ptr, ptr %v57, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load ptr, ptr %v59, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr %t8, align 4
  %t11 = sext i32 %t9 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t7, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t15 = phi i32 [ %t14, %L1 ], [ 0, %L2 ]
  ret i32 %t15
}

define dso_local i32 @"?SortView@@YAHUFView@@@Z"(ptr %a0) {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [24 x i8], align 8
  %v57 = alloca ptr, align 8
  store ptr %a0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 %t0, i64 16, i1 false)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 16
  store i32 0, ptr %t1, align 4
  %t2 = call ptr @"??$?0V<lambda_1>@?0??SortView@@YAHUFView@@@Z@@FFunctionRef@@QEAA@$$QEAV<lambda_1>@?0??SortView@@YAHUFView@@@Z@@Z"(ptr %m0, ptr %m1)
  %t3 = call i32 @"?Sort@@YAHUFFunctionRef@@@Z"(ptr %m0)
  ret i32 %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %v61 = alloca [3 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 12, i1 false)
  store i32 4, ptr %v61, align 4
  %t0 = getelementptr inbounds i8, ptr %v61, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v61, i64 8
  store i32 6, ptr %t1, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 16, i1 false)
  store ptr %v61, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = call i32 @"?SortView@@YAHUFView@@@Z"(ptr %m0)
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v52 = alloca ptr, align 8
  store ptr %a0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = call i32 @"lambda.0"(ptr %t0)
  ret i32 %t1
}

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?0??SortView@@YAHUFView@@@Z@@FFunctionRef@@QEAA@$$QEAV<lambda_1>@?0??SortView@@YAHUFView@@@Z@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store ptr @"lambda.1.invoke", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load ptr, ptr %v49, align 8
  store ptr %t3, ptr %t2, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_1>@?0??SortView@@YAHUFView@@@Z@@FFunctionRef@@QEAA@$$QEAV<lambda_1>@?0??SortView@@YAHUFView@@@Z@@Z" = comdat any

define internal i32 @"?Sort@@YAHUFFunctionRef@@@Z"(ptr %a0) {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %v53, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t1(ptr %t4)
  %t6 = load ptr, ptr %v53, align 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load ptr, ptr %v53, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = call i32 %t7(ptr %t10)
  %t12 = add nsw i32 %t5, %t11
  ret i32 %t12
}

define internal i32 @"lambda.1.invoke"(ptr %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, ptr %a0)
  ret i32 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

