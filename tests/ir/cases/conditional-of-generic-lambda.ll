target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?out@@3HA" = dso_local global i32 0, align 4

define internal void @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v15 = alloca i32, align 4
  store i32 %a0, ptr %v15, align 4
  %t0 = load i32, ptr %v15, align 4
  %t1 = load i32, ptr @"?out@@3HA", align 4
  %t2 = add nsw i32 %t1, %t0
  store i32 %t2, ptr @"?out@@3HA", align 4
  ret void
}

define internal void @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  ret void
}

define internal void @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i32, ptr @"?out@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?out@@3HA", align 4
  ret void
}

define internal void @"lambda.7"(ptr %closure, i32 %a0) {
L0:
  %v20 = alloca i32, align 4
  store i32 %a0, ptr %v20, align 4
  %t0 = load i32, ptr %v20, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr @"?out@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?out@@3HA", align 4
  ret void
}

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v22 = alloca i32, align 4
  store i32 %a0, ptr %v22, align 4
  ret i32 1
}

define internal i32 @"lambda.8"(ptr %closure, i32 %a0) {
L0:
  %v24 = alloca i32, align 4
  store i32 %a0, ptr %v24, align 4
  ret i32 2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %v14 = alloca ptr, align 8
  %v18 = alloca ptr, align 8
  %v21 = alloca [1 x i8], align 1
  %v23 = alloca [1 x i8], align 1
  %v26 = alloca ptr, align 8
  br i1 true, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t0 = phi ptr [ @"lambda.3.invoke", %L1 ], [ @"lambda.4.invoke", %L2 ]
  store ptr %t0, ptr %v14, align 8
  br i1 false, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t1 = phi ptr [ @"lambda.5.invoke", %L4 ], [ @"lambda.7.invoke", %L5 ]
  store ptr %t1, ptr %v18, align 8
  %t2 = load ptr, ptr %v14, align 8
  call void %t2(i32 1)
  %t3 = load ptr, ptr %v18, align 8
  call void %t3(i32 2)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v21, ptr align 1 %m4, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v23, ptr align 1 %m5, i64 1, i1 false)
  %t4 = load i32, ptr @"?out@@3HA", align 4
  %t5 = icmp sgt i32 %t4, 0
  br i1 %t5, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t6 = phi ptr [ @"lambda.8.invoke", %L7 ], [ @"lambda.0.invoke", %L8 ]
  store ptr %t6, ptr %v26, align 8
  %t7 = load i32, ptr @"?out@@3HA", align 4
  %t8 = mul nsw i32 %t7, 10
  %t9 = load ptr, ptr %v26, align 8
  %t10 = call i32 %t9(i32 0)
  %t11 = add nsw i32 %t8, %t10
  ret i32 %t11
}

define internal void @"lambda.3.invoke"(i32 %a0) {
L0:
  call void @"lambda.3"(ptr null, i32 %a0)
  ret void
}

define internal void @"lambda.4.invoke"(i32 %a0) {
L0:
  call void @"lambda.4"(ptr null, i32 %a0)
  ret void
}

define internal void @"lambda.5.invoke"(i32 %a0) {
L0:
  call void @"lambda.5"(ptr null, i32 %a0)
  ret void
}

define internal void @"lambda.7.invoke"(i32 %a0) {
L0:
  call void @"lambda.7"(ptr null, i32 %a0)
  ret void
}

define internal i32 @"lambda.8.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.8"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

