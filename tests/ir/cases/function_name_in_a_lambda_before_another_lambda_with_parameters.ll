target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v21 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v21, align 8
  %t0 = trunc i64 55 to i32
  %t1 = load ptr, ptr %v21, align 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  %t5 = add nsw i32 %t0, %t4
  ret i32 %t5
}

define internal zeroext i1 @"lambda.1"(ptr %closure, ptr %a0) {
L0:
  %v24 = alloca ptr, align 8
  %v25 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v24, align 8
  store ptr %a0, ptr %v25, align 8
  %t0 = load ptr, ptr %v25, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  ret i1 %t4
}

define dso_local i32 @"?f@S@@QEAAHPEAH_N@Z"(ptr %this, ptr %a0, i1 zeroext %a1) {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v21 = alloca ptr, align 8
  %v22 = alloca i8, align 1
  %v24 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v21, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v22, align 1
  store ptr %v21, ptr %m0, align 8
  %t1 = call i32 @"lambda.0"(ptr %m0)
  store i32 %t1, ptr %v24, align 4
  %t2 = load i8, ptr %v22, align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = load i32, ptr %v24, align 4
  store ptr %v24, ptr %m2, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m2, i64 8, i1 false)
  %t5 = load i64, ptr %m1, align 8
  %t6 = call i32 @"??$find@V<lambda_2>@?0??f@S@@QEAAHPEAH_N@Z@@@YAHHV<lambda_2>@?0??f@S@@QEAAHPEAH_N@Z@@Z"(i32 %t4, i64 %t5)
  %t7 = icmp ne i32 %t6, 0
  %t8 = xor i1 %t7, true
  br i1 %t8, label %L3, label %L4
L3:
  ret i32 7
L4:
  br label %L2
L2:
  %t9 = load i32, ptr %v24, align 4
  %t10 = mul nsw i32 %t9, 100
  ret i32 %t10
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v27 = alloca [1 x i8], align 1
  %v28 = alloca i32, align 4
  store i32 0, ptr %v28, align 4
  %t0 = call i32 @"?f@S@@QEAAHPEAH_N@Z"(ptr %v27, ptr %v28, i1 zeroext true)
  ret i32 %t0
}

define linkonce_odr dso_local i32 @"??$find@V<lambda_2>@?0??f@S@@QEAAHPEAH_N@Z@@@YAHHV<lambda_2>@?0??f@S@@QEAAHPEAH_N@Z@@Z"(i32 %a0, i64 %a1) comdat {
L0:
  %v12 = alloca i32, align 4
  %v13 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v12, align 4
  store i64 %a1, ptr %v13, align 8
  %t0 = call zeroext i1 @"lambda.1"(ptr %v13, ptr %v12)
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr %v12, align 4
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi i32 [ %t1, %L1 ], [ 0, %L2 ]
  ret i32 %t2
}

$"??$find@V<lambda_2>@?0??f@S@@QEAAHPEAH_N@Z@@@YAHHV<lambda_2>@?0??f@S@@QEAAHPEAH_N@Z@@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

