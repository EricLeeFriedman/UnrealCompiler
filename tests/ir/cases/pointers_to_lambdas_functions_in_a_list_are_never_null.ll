target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  %t0 = load i32, ptr %v17, align 4
  %t1 = mul nsw i32 %t0, 3
  ret i32 %t1
}

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 8 @"?Table@@3UOps@@B", i8 0, i64 16, i1 false)
  store i32 8, ptr @"?Table@@3UOps@@B", align 4
  %t0 = getelementptr inbounds i8, ptr @"?Table@@3UOps@@B", i64 8
  store ptr @"lambda.0.invoke", ptr %t0, align 8
  ret void
}

@"?Table@@3UOps@@B" = internal global [16 x i8] zeroinitializer, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?Table@@3UOps@@B", i64 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = call i32 %t1(i32 2)
  %t3 = getelementptr inbounds i8, ptr @"?Inline@Holder@@2UOps@@B", i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = call i32 %t4(i32 1)
  %t6 = add nsw i32 %t2, %t5
  %t7 = sub nsw i32 %t6, 8
  ret i32 %t7
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?Inline@Holder@@2UOps@@B@@YAXXZ", ptr @"?Inline@Holder@@2UOps@@B" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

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

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v21 = alloca i32, align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define linkonce_odr dso_local void @"??__E?Inline@Holder@@2UOps@@B@@YAXXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 8 @"?Inline@Holder@@2UOps@@B", i8 0, i64 16, i1 false)
  store i32 4, ptr @"?Inline@Holder@@2UOps@@B", align 4
  %t0 = getelementptr inbounds i8, ptr @"?Inline@Holder@@2UOps@@B", i64 8
  store ptr @"lambda.1.invoke", ptr %t0, align 8
  ret void
}

$"??__E?Inline@Holder@@2UOps@@B@@YAXXZ" = comdat any

$"?Inline@Holder@@2UOps@@B" = comdat any

@"?Inline@Holder@@2UOps@@B" = linkonce_odr dso_local global [16 x i8] zeroinitializer, comdat, align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

