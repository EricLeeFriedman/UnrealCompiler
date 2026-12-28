target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?wide@@YAJAEBJ@Z"(ptr %a0) {
L0:
  %v16 = alloca ptr, align 8
  store ptr %a0, ptr %v16, align 8
  %t0 = load ptr, ptr %v16, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?same@@YAHAEBH@Z"(ptr %a0) {
L0:
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  %v34 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v34, align 8
  store i32 1, ptr %m0, align 4
  %t0 = load ptr, ptr %v34, align 8
  %t1 = call ptr @"??$larger@H@@YAAEBHAEBH0@Z"(ptr %t0, ptr %m0)
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

define dso_local i32 @"?one@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v33 = alloca i32, align 4
  store i32 2, ptr %v33, align 4
  %t0 = load i32, ptr %v33, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$called@V<lambda_1>@?1??one@@YAHXZ@@@YAHV<lambda_1>@?1??one@@YAHXZ@@Z"(i32 %t1)
  ret i32 %t2
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %v37 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v37, align 8
  %t0 = load ptr, ptr %v37, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?sum@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v36 = alloca i32, align 4
  store i32 2, ptr %v36, align 4
  %t0 = load i32, ptr %v36, align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t2 = load i32, ptr %m0, align 4
  %t3 = call i32 @"??$called@V<lambda_1>@?1??sum@@YAHXZ@@@YAHV<lambda_1>@?1??sum@@YAHXZ@@Z"(i32 %t2)
  ret i32 %t3
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %v40 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = load ptr, ptr %v40, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?parts@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v39 = alloca i32, align 4
  store i32 4, ptr %v39, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v39, align 4
  store i32 %t0, ptr %m1, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = load i32, ptr %v39, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 8, i1 false)
  %t4 = load i64, ptr %m0, align 4
  %t5 = call i32 @"??$called@V<lambda_1>@?1??parts@@YAHXZ@@@YAHV<lambda_1>@?1??parts@@YAHXZ@@Z"(i64 %t4)
  ret i32 %t5
}

define internal i32 @"lambda.3"(ptr %closure) {
L0:
  %v43 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?referred@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v42 = alloca i32, align 4
  store i32 5, ptr %v42, align 4
  store ptr %v42, ptr %m1, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m0, ptr align 8 %m1, i64 8, i1 false)
  %t0 = load i64, ptr %m0, align 8
  %t1 = call i32 @"??$called@V<lambda_1>@?1??referred@@YAHXZ@@@YAHV<lambda_1>@?1??referred@@YAHXZ@@Z"(i64 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.4"(ptr %closure) {
L0:
  %v46 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v46, align 8
  %t0 = load ptr, ptr %v46, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define dso_local i32 @"?at_once@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %v45 = alloca i32, align 4
  store i32 6, ptr %v45, align 4
  %t0 = load i32, ptr %v45, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = call i32 @"lambda.4"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.5"(ptr %closure, i32 %a0) {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr %v49, align 4
  ret i32 %t0
}

define dso_local i32 @"?by_default@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %v48 = alloca i32, align 4
  store i32 7, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = call i32 @"lambda.5"(ptr %m0, i32 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.6"(ptr %closure) {
L0:
  %v53 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

define internal i32 @"lambda.7"(ptr %closure) {
L0:
  %v52 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v52, align 8
  %t0 = load ptr, ptr %v52, align 8
  %t1 = call i32 @"lambda.6"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?nested@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v51 = alloca i32, align 4
  store i32 8, ptr %v51, align 4
  %t0 = load i32, ptr %v51, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 4, i1 false)
  %t1 = call i32 @"lambda.7"(ptr %m0)
  ret i32 %t1
}

define internal i32 @"lambda.8"(ptr %closure) {
L0:
  %m0 = alloca [4 x i8], align 4
  store i32 3, ptr %m0, align 4
  %t0 = call i32 @"?wide@@YAJAEBJ@Z"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?converted@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v55 = alloca i32, align 4
  store i32 3, ptr %v55, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 %m1, i64 1, i1 false)
  %t0 = load i8, ptr %m0, align 1
  %t1 = call i32 @"??$called_and_size@V<lambda_1>@?1??converted@@YAHXZ@@@YAHV<lambda_1>@?1??converted@@YAHXZ@@Z"(i8 %t0)
  ret i32 %t1
}

define internal i32 @"lambda.9"(ptr %closure) {
L0:
  %v57 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v57, align 8
  %t0 = load ptr, ptr %v57, align 8
  %t1 = call i32 @"?same@@YAHAEBH@Z"(ptr %t0)
  ret i32 %t1
}

define dso_local i32 @"?bound@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %v57 = alloca i32, align 4
  store i32 3, ptr %v57, align 4
  %t0 = load i32, ptr %v57, align 4
  store i32 %t0, ptr %m1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %m1, i64 4, i1 false)
  %t1 = load i32, ptr %m0, align 4
  %t2 = call i32 @"??$called_and_size@V<lambda_1>@?1??bound@@YAHXZ@@@YAHV<lambda_1>@?1??bound@@YAHXZ@@Z"(i32 %t1)
  ret i32 %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??$larger@H@@YAAEBHAEBH0@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v12 = alloca ptr, align 8
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v12, align 8
  store ptr %a1, ptr %v13, align 8
  %t0 = load ptr, ptr %v12, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v13, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v13, align 8
  br label %L3
L2:
  %t6 = load ptr, ptr %v12, align 8
  br label %L3
L3:
  %t7 = phi ptr [ %t5, %L1 ], [ %t6, %L2 ]
  ret ptr %t7
}

$"??$larger@H@@YAAEBHAEBH0@Z" = comdat any

define linkonce_odr dso_local i32 @"??$called@V<lambda_1>@?1??one@@YAHXZ@@@YAHV<lambda_1>@?1??one@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v21 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = call i32 @"lambda.0"(ptr %v21)
  ret i32 %t0
}

$"??$called@V<lambda_1>@?1??one@@YAHXZ@@@YAHV<lambda_1>@?1??one@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$called@V<lambda_1>@?1??sum@@YAHXZ@@@YAHV<lambda_1>@?1??sum@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v21 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v21, align 4
  %t0 = call i32 @"lambda.1"(ptr %v21)
  ret i32 %t0
}

$"??$called@V<lambda_1>@?1??sum@@YAHXZ@@@YAHV<lambda_1>@?1??sum@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$called@V<lambda_1>@?1??parts@@YAHXZ@@@YAHV<lambda_1>@?1??parts@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v21 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v21, align 4
  %t0 = call i32 @"lambda.2"(ptr %v21)
  ret i32 %t0
}

$"??$called@V<lambda_1>@?1??parts@@YAHXZ@@@YAHV<lambda_1>@?1??parts@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$called@V<lambda_1>@?1??referred@@YAHXZ@@@YAHV<lambda_1>@?1??referred@@YAHXZ@@Z"(i64 %a0) comdat {
L0:
  %v21 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v21, align 8
  %t0 = call i32 @"lambda.3"(ptr %v21)
  ret i32 %t0
}

$"??$called@V<lambda_1>@?1??referred@@YAHXZ@@@YAHV<lambda_1>@?1??referred@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$called_and_size@V<lambda_1>@?1??converted@@YAHXZ@@@YAHV<lambda_1>@?1??converted@@YAHXZ@@Z"(i8 %a0) comdat {
L0:
  %v25 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v25, align 1
  %t0 = call i32 @"lambda.8"(ptr %v25)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 1 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$called_and_size@V<lambda_1>@?1??converted@@YAHXZ@@@YAHV<lambda_1>@?1??converted@@YAHXZ@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$called_and_size@V<lambda_1>@?1??bound@@YAHXZ@@@YAHV<lambda_1>@?1??bound@@YAHXZ@@Z"(i32 %a0) comdat {
L0:
  %v25 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = call i32 @"lambda.9"(ptr %v25)
  %t1 = mul nsw i32 %t0, 1000
  %t2 = trunc i64 4 to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$called_and_size@V<lambda_1>@?1??bound@@YAHXZ@@@YAHV<lambda_1>@?1??bound@@YAHXZ@@Z" = comdat any

define internal void @"?part0@@YAXXZ"() {
L0:
  %t0 = call i32 @"?one@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"?sum@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"?parts@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = call i32 @"?referred@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = call i32 @"?at_once@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = call i32 @"?by_default@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = call i32 @"?nested@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = call i32 @"?converted@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = call i32 @"?bound@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t8)
  ret void
}

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v59, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

