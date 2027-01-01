target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v65 = alloca i32, align 4
  store i32 %a0, ptr %v65, align 4
  %t0 = load i32, ptr %v65, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v63 = alloca i32, align 4
  store i32 %a0, ptr %v63, align 4
  %t0 = load i32, ptr %v63, align 4
  ret i32 %t0
}

@"?x@@3UV@@B" = internal constant <{ ptr, ptr }> <{ ptr @"lambda.0.invoke", ptr @"lambda.1.invoke" }>, align 8

@"?y@@3UV@@B" = internal constant <{ ptr, ptr }> <{ ptr @"lambda.1.invoke", ptr @"lambda.1.invoke" }>, align 8

define dso_local void @"?unset@@YAXAEAUContext@@@Z"(ptr %a0) {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  ret void
}

define dso_local i32 @"?six@@YAHXZ"() {
L0:
  ret i32 6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v69 = alloca [4 x i8], align 4
  %t0 = load ptr, ptr @"?x@@3UV@@B", align 8
  %t1 = call i32 %t0(i32 2)
  %t2 = icmp ne i32 %t1, 6
  br i1 %t2, label %L2, label %L1
L1:
  %t3 = getelementptr inbounds i8, ptr @"?x@@3UV@@B", i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(i32 2)
  %t6 = icmp ne i32 %t5, 2
  br label %L2
L2:
  %t7 = phi i1 [ true, %L0 ], [ %t6, %L1 ]
  br i1 %t7, label %L4, label %L3
L3:
  %t8 = load ptr, ptr @"?y@@3UV@@B", align 8
  %t9 = call i32 %t8(i32 4)
  %t10 = icmp ne i32 %t9, 4
  br label %L4
L4:
  %t11 = phi i1 [ true, %L2 ], [ %t10, %L3 ]
  br i1 %t11, label %L5, label %L6
L5:
  ret i32 1
L6:
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v69, ptr align 4 @.const.2, i64 4, i1 false)
  %t12 = load i32, ptr %v69, align 4
  ret i32 %t12
}

define internal i32 @"lambda.0.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.0"(ptr null, i32 %a0)
  ret i32 %r
}

define internal i32 @"lambda.1.invoke"(i32 %a0) {
L0:
  %r = call i32 @"lambda.1"(ptr null, i32 %a0)
  ret i32 %r
}

@.const.2 = private unnamed_addr constant [4 x i8] c"\9C\01\00\00", align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

