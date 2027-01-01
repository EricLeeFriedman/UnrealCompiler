target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal i32 @"lambda.0"(ptr %closure, i32 %a0) {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v29, align 8
  store i32 %a0, ptr %v30, align 4
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define linkonce_odr dso_local void @"??__Ecapturing@@3V<lambda_1>@0@A@@YAXXZ"() comdat {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 1, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"?capturing@@3V<lambda_1>@0@A", ptr align 1 %m0, i64 4, i1 false)
  ret void
}

$"??__Ecapturing@@3V<lambda_1>@0@A@@YAXXZ" = comdat any

$"?capturing@@3V<lambda_1>@0@A" = comdat any

@"?capturing@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

@"?empty_one@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?empty_one@@3V<lambda_1>@0@A" = comdat any

@"?empty_two@@3V<lambda_1>@0@A" = linkonce_odr dso_local global [1 x i8] zeroinitializer, comdat, align 1

$"?empty_two@@3V<lambda_1>@0@A" = comdat any

define internal void @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v93 = alloca ptr, align 8
  %v95 = alloca i32, align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v93, align 8
  store i32 %a0, ptr %v95, align 4
  %t0 = load ptr, ptr %v93, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = load i32, ptr %v95, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %v93, align 8
  store i32 %t4, ptr %t5, align 4
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %v93 = alloca i32, align 4
  %v94 = alloca [8 x i8], align 8
  store i32 0, ptr %v93, align 4
  store ptr %v93, ptr %m0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v94, ptr align 8 %m0, i64 8, i1 false)
  %t0 = zext i1 false to i32
  call void @"lambda.1"(ptr %v94, i32 %t0)
  %t1 = zext i1 false to i32
  call void @"lambda.1"(ptr %v94, i32 %t1)
  %t2 = zext i1 true to i32
  call void @"lambda.1"(ptr %v94, i32 %t2)
  %t3 = zext i1 true to i32
  call void @"lambda.1"(ptr %v94, i32 %t3)
  %t4 = zext i1 true to i32
  call void @"lambda.1"(ptr %v94, i32 %t4)
  %t5 = zext i1 false to i32
  call void @"lambda.1"(ptr %v94, i32 %t5)
  %t6 = zext i1 true to i32
  call void @"lambda.1"(ptr %v94, i32 %t6)
  %t7 = zext i1 false to i32
  call void @"lambda.1"(ptr %v94, i32 %t7)
  %t8 = zext i1 false to i32
  call void @"lambda.1"(ptr %v94, i32 %t8)
  %t9 = zext i1 false to i32
  call void @"lambda.1"(ptr %v94, i32 %t9)
  %t10 = zext i1 true to i32
  call void @"lambda.1"(ptr %v94, i32 %t10)
  %t11 = zext i1 false to i32
  call void @"lambda.1"(ptr %v94, i32 %t11)
  %t12 = zext i1 false to i32
  call void @"lambda.1"(ptr %v94, i32 %t12)
  %t13 = zext i1 false to i32
  call void @"lambda.1"(ptr %v94, i32 %t13)
  %t14 = zext i1 false to i32
  call void @"lambda.1"(ptr %v94, i32 %t14)
  %t15 = load i32, ptr %v93, align 4
  ret i32 %t15
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__Ecapturing@@3V<lambda_1>@0@A@@YAXXZ", ptr @"?capturing@@3V<lambda_1>@0@A" }]

@llvm.used = appending global [1 x ptr] [ptr @"?capturing@@3V<lambda_1>@0@A"], section "llvm.metadata"

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

