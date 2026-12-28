target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?seen@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?take@@YAHHP6AXAEBUDg@@PEAX@Z@Z"(i32 %a0, ptr %a1) {
L0:
  %v18 = alloca i32, align 4
  %v19 = alloca ptr, align 8
  %v21 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v18, align 4
  store ptr %a1, ptr %v19, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v21, i8 0, i64 4, i1 false)
  %t0 = load i32, ptr %v18, align 4
  store i32 %t0, ptr %v21, align 4
  %t1 = load ptr, ptr %v19, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v19, align 8
  call void %t3(ptr %v21, ptr @"?seen@@3HA")
  br label %L2
L2:
  %t4 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t4
}

define internal void @"lambda.0"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

define dso_local i32 @"?a1@@YAHP6AXAEBUDg@@PEAX@Z@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v26 = alloca ptr, align 8
  %v28 = alloca [1 x i8], align 1
  store ptr %a0, ptr %v26, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v28, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load ptr, ptr %v26, align 8
  %t1 = icmp ne ptr %t0, null
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load ptr, ptr %v26, align 8
  br label %L3
L2:
  br label %L3
L3:
  %t3 = phi ptr [ %t2, %L1 ], [ @"lambda.0.invoke", %L2 ]
  %t4 = call i32 @"?take@@YAHHP6AXAEBUDg@@PEAX@Z@Z"(i32 3, ptr %t3)
  ret i32 %t4
}

define internal void @"lambda.1"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %a0, ptr %v34, align 8
  store ptr %a1, ptr %v35, align 8
  %t0 = load ptr, ptr %v34, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v35, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

define internal i32 @"lambda.2"(ptr %closure, i32 %a0) {
L0:
  %v31 = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v31, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v33, align 8
  store i32 %a0, ptr %v37, align 4
  %t0 = load ptr, ptr %v31, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp ne ptr %t1, null
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = load ptr, ptr %v31, align 8
  %t4 = load ptr, ptr %t3, align 8
  br label %L3
L2:
  %t5 = load ptr, ptr %v33, align 8
  br label %L3
L3:
  %t6 = phi ptr [ %t4, %L1 ], [ @"lambda.1.invoke", %L2 ]
  %t7 = load i32, ptr %v37, align 4
  %t8 = call i32 @"?take@@YAHHP6AXAEBUDg@@PEAX@Z@Z"(i32 %t7, ptr %t6)
  store i32 %t8, ptr %v38, align 4
  %t9 = load i32, ptr %v38, align 4
  ret i32 %t9
}

define dso_local i32 @"?a2@@YAHP6AXAEBUDg@@PEAX@Z@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [16 x i8], align 8
  %v31 = alloca ptr, align 8
  %v33 = alloca [1 x i8], align 1
  %v36 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v31, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v33, ptr align 1 %m0, i64 1, i1 false)
  store ptr %v31, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v33, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v36, ptr align 8 %m1, i64 16, i1 false)
  %t1 = call i32 @"lambda.2"(ptr %v36, i32 4)
  ret i32 %t1
}

define internal void @"lambda.3"(ptr %closure, ptr %a0, ptr %a1) {
L0:
  %v42 = alloca ptr, align 8
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  store ptr %a1, ptr %v43, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v43, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  ret void
}

define internal void @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v39 = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %v46 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v39, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v41, align 8
  store i32 %a0, ptr %v45, align 4
  store i32 0, ptr %v46, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v46, align 4
  %t1 = icmp slt i32 %t0, 2
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load ptr, ptr %v39, align 8
  %t3 = load ptr, ptr %t2, align 8
  %t4 = icmp ne ptr %t3, null
  br i1 %t4, label %L5, label %L6
L5:
  %t5 = load ptr, ptr %v39, align 8
  %t6 = load ptr, ptr %t5, align 8
  br label %L7
L6:
  %t7 = load ptr, ptr %v41, align 8
  br label %L7
L7:
  %t8 = phi ptr [ %t6, %L5 ], [ @"lambda.3.invoke", %L6 ]
  %t9 = load i32, ptr %v45, align 4
  %t10 = call i32 @"?take@@YAHHP6AXAEBUDg@@PEAX@Z@Z"(i32 %t9, ptr %t8)
  store i32 %t10, ptr %v47, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v46, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v46, align 4
  br label %L1
L4:
  ret void
}

define dso_local i32 @"?a3@@YAHP6AXAEBUDg@@PEAX@Z@Z"(ptr %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [16 x i8], align 8
  %v39 = alloca ptr, align 8
  %v41 = alloca [1 x i8], align 1
  %v44 = alloca [16 x i8], align 8
  store ptr %a0, ptr %v39, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v41, ptr align 1 %m0, i64 1, i1 false)
  store ptr %v39, ptr %m1, align 8
  %t0 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %v41, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v44, ptr align 8 %m1, i64 16, i1 false)
  call void @"lambda.4"(ptr %v44, i32 4)
  %t1 = load i32, ptr @"?seen@@3HA", align 4
  ret i32 %t1
}

define dso_local void @"?other@@YAXAEBUDg@@PEAX@Z"(ptr %a0, ptr %a1) {
L0:
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v48, align 8
  store ptr %a1, ptr %v49, align 8
  %t0 = load ptr, ptr %v48, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 100, %t1
  %t3 = load ptr, ptr %v49, align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t4, %t2
  store i32 %t5, ptr %t3, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?a1@@YAHP6AXAEBUDg@@PEAX@Z@Z"(ptr null)
  %t1 = call i32 @"?a2@@YAHP6AXAEBUDg@@PEAX@Z@Z"(ptr null)
  %t2 = mul nsw i32 %t1, 10
  %t3 = add nsw i32 %t0, %t2
  %t4 = call i32 @"?a3@@YAHP6AXAEBUDg@@PEAX@Z@Z"(ptr @"?other@@YAXAEBUDg@@PEAX@Z")
  %t5 = add nsw i32 %t3, %t4
  ret i32 %t5
}

define internal void @"lambda.0.invoke"(ptr %a0, ptr %a1) {
L0:
  call void @"lambda.0"(ptr null, ptr %a0, ptr %a1)
  ret void
}

define internal void @"lambda.1.invoke"(ptr %a0, ptr %a1) {
L0:
  call void @"lambda.1"(ptr null, ptr %a0, ptr %a1)
  ret void
}

define internal void @"lambda.3.invoke"(ptr %a0, ptr %a1) {
L0:
  call void @"lambda.3"(ptr null, ptr %a0, ptr %a1)
  ret void
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

