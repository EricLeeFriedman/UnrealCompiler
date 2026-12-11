target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  %v45 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  store ptr %a0, ptr %v45, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = zext i1 true to i8
  store i8 %t1, ptr %t0, align 1
  %t2 = load ptr, ptr %v45, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 2
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %v42 = alloca [4 x i8], align 4
  %v43 = alloca i8, align 1
  %v44 = alloca [8 x i8], align 8
  store i32 0, ptr %v42, align 4
  %t0 = zext i1 false to i8
  store i8 %t0, ptr %v43, align 1
  store ptr %v43, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v44, ptr align 8 %m0, i64 8, i1 false)
  %t1 = call ptr @"??$?0V<lambda_1>@?0??run@@YAHXZ@@Ref@@QEAA@AEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %m1, ptr %v44)
  call void @"?Add@P@@QEAAXHURef@@@Z"(ptr %v42, i32 3, ptr %m1)
  %t2 = load i32, ptr %v42, align 4
  %t3 = load i8, ptr %v43, align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t5 = phi i32 [ 100, %L1 ], [ 0, %L2 ]
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define internal i32 @"lambda.1"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load ptr, ptr %v27, align 8
  %t2 = call i32 @"lambda.0"(ptr %t0, ptr %t1)
  ret i32 %t2
}

define linkonce_odr dso_local ptr @"??$?0V<lambda_1>@?0??run@@YAHXZ@@Ref@@QEAA@AEAV<lambda_1>@?0??run@@YAHXZ@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v21, align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t1, i64 8
  store ptr @"lambda.1.invoke", ptr %t3, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??$?0V<lambda_1>@?0??run@@YAHXZ@@Ref@@QEAA@AEAV<lambda_1>@?0??run@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local void @"?Add@P@@QEAAXHURef@@@Z"(ptr %this, i32 %a0, ptr %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  %v32 = alloca ptr, align 8
  %v40 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  store ptr %a1, ptr %v32, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v31, align 4
  store i32 %t0, ptr %v40, align 4
  %t1 = load ptr, ptr %v32, align 8
  %t2 = call i32 @"??RRef@@QEBAHAEBUH@@@Z"(ptr %t1, ptr %v40)
  %t3 = load ptr, ptr %this.addr, align 8
  store i32 %t2, ptr %t3, align 4
  ret void
}

$"?Add@P@@QEAAXHURef@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??RRef@@QEBAHAEBUH@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load ptr, ptr %v24, align 8
  %t6 = call i32 %t2(ptr %t4, ptr %t5)
  ret i32 %t6
}

$"??RRef@@QEBAHAEBUH@@@Z" = comdat any

define internal i32 @"lambda.1.invoke"(ptr %a0, ptr %a1) {
L0:
  %r = call i32 @"lambda.1"(ptr null, ptr %a0, ptr %a1)
  ret i32 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

