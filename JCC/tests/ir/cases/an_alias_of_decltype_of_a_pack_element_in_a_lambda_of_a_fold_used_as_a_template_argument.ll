target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v40 = alloca [4 x i8], align 4
  %v41 = alloca i64, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 4, i1 false)
  store i32 4, ptr %v40, align 4
  %t0 = sext i32 8 to i64
  store i64 %t0, ptr %v41, align 8
  store i32 4, ptr %m0, align 4
  %t1 = call i32 @"??$M@H@@YAHPEBUBase@@$$QEAH@Z"(ptr %v40, ptr %m0)
  %t2 = call i32 @"??$M@AEA_J@@YAHPEBUBase@@AEA_J@Z"(ptr %v40, ptr %v41)
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define internal void @"lambda.0"(ptr %closure) {
L0:
  %v33 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v37, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v43, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp eq i32 %t2, 4
  %t4 = load ptr, ptr %v37, align 8
  %t5 = zext i1 %t3 to i8
  store i8 %t5, ptr %t4, align 1
  ret void
}

define linkonce_odr dso_local i32 @"??$M@H@@YAHPEBUBase@@$$QEAH@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v33 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v37 = alloca i8, align 1
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v37, align 1
  %t1 = load ptr, ptr %v33, align 8
  store ptr %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v37, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  %t4 = load ptr, ptr %v43, align 8
  store ptr %t4, ptr %t3, align 8
  call void @"lambda.0"(ptr %m0)
  %t5 = load i8, ptr %v37, align 1
  %t6 = trunc i8 %t5 to i1
  br i1 %t6, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t7
}

$"??$M@H@@YAHPEBUBase@@$$QEAH@Z" = comdat any

define internal void @"lambda.1"(ptr %closure) {
L0:
  %v33 = alloca ptr, align 8
  %v37 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v33, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v37, align 8
  %c2 = getelementptr inbounds i8, ptr %closure, i64 16
  %r2 = load ptr, ptr %c2, align 8
  store ptr %r2, ptr %v43, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp eq i32 %t2, 8
  %t4 = load ptr, ptr %v37, align 8
  %t5 = zext i1 %t3 to i8
  store i8 %t5, ptr %t4, align 1
  ret void
}

define linkonce_odr dso_local i32 @"??$M@AEA_J@@YAHPEBUBase@@AEA_J@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %m0 = alloca [24 x i8], align 8
  %v33 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  %v37 = alloca i8, align 1
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = zext i1 true to i8
  store i8 %t0, ptr %v37, align 1
  %t1 = load ptr, ptr %v33, align 8
  store ptr %t1, ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr %v37, ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 16
  %t4 = load ptr, ptr %v43, align 8
  store ptr %t4, ptr %t3, align 8
  call void @"lambda.1"(ptr %m0)
  %t5 = load i8, ptr %v37, align 1
  %t6 = trunc i8 %t5 to i1
  br i1 %t6, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t7 = phi i32 [ 1, %L1 ], [ 0, %L2 ]
  ret i32 %t7
}

$"??$M@AEA_J@@YAHPEBUBase@@AEA_J@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

