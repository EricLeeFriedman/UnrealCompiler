target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?s5@@3V<lambda_1>@0@B" = linkonce_odr dso_local constant [1 x i8] zeroinitializer, comdat, align 1

$"?s5@@3V<lambda_1>@0@B" = comdat any

@"?answers@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  call void @"?part0@@YAXXZ"()
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  ret i32 %t0
}

define internal void @"?part0@@YAXXZ"() {
L0:
  %t0 = call i32 @"??$ff@UNc@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t0)
  %t1 = call i32 @"??$ff@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t1)
  %t2 = call i32 @"?gg@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t2)
  %t3 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t3)
  %t4 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t4)
  %t5 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t5)
  %t6 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t6)
  %t7 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t7)
  %t8 = zext i1 false to i32
  call void @"?told@@YAXH@Z"(i32 %t8)
  %t9 = zext i1 true to i32
  call void @"?told@@YAXH@Z"(i32 %t9)
  %t10 = call i32 @"??$gn@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t10)
  %t11 = call i32 @"??$gn@UNc@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t11)
  %t12 = call i32 @"??$gz@UNc@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t12)
  %t13 = call i32 @"??$gz@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t13)
  %t14 = call i32 @"??$go@UNc@@@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t14)
  %t15 = call i32 @"??$go@H@@YAHXZ"()
  call void @"?told@@YAXH@Z"(i32 %t15)
  ret void
}

define linkonce_odr dso_local i32 @"??$ff@UNc@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v27 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v27, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 false to i32
  ret i32 %t0
}

$"??$ff@UNc@@@@YAHXZ" = comdat any

define internal void @"?told@@YAXH@Z"(i32 %a0) {
L0:
  %v67 = alloca i32, align 4
  store i32 %a0, ptr %v67, align 4
  %t0 = load i32, ptr @"?answers@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v67, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?answers@@3IA", align 4
  ret void
}

define linkonce_odr dso_local i32 @"??$ff@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v27 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v27, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 true to i32
  ret i32 %t0
}

$"??$ff@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?gg@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v30 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v30, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 %t0, 2
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?gg@@YAHXZ" = comdat any

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v51 = alloca i32, align 4
  %v52 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v51, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v52, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 true to i32
  %t1 = add nsw i32 %t0, 0
  ret i32 %t1
}

define internal i32 @"lambda.6"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v51 = alloca [1 x i8], align 1
  %v52 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v51, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v52, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 false to i32
  %t1 = add nsw i32 %t0, 0
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$gn@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v50 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v50, ptr align 1 %m0, i64 1, i1 false)
  %t0 = call i32 @"lambda.4"(ptr %v50, i32 0)
  %t1 = mul nsw i32 %t0, 4
  %t2 = call i32 @"lambda.4"(ptr %v50, i32 1)
  %t3 = mul nsw i32 %t2, 2
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i8, ptr %m1, align 1
  %t6 = call i32 @"lambda.6"(ptr %v50, i8 %t5)
  %t7 = add nsw i32 %t4, %t6
  ret i32 %t7
}

$"??$gn@H@@YAHXZ" = comdat any

define internal i32 @"lambda.9"(ptr %closure, i8 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v51 = alloca [1 x i8], align 1
  %v52 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v51, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v52, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 false to i32
  %t1 = add nsw i32 %t0, 0
  ret i32 %t1
}

define internal i32 @"lambda.11"(ptr %closure, i32 %a0) {
L0:
  %m0 = alloca [1 x i8], align 1
  %v51 = alloca i32, align 4
  %v52 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v51, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v52, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 false to i32
  %t1 = add nsw i32 %t0, 0
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"??$gn@UNc@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v50 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v50, ptr align 1 %m0, i64 1, i1 false)
  %t0 = load i8, ptr %m1, align 1
  %t1 = call i32 @"lambda.9"(ptr %v50, i8 %t0)
  %t2 = mul nsw i32 %t1, 4
  %t3 = call i32 @"lambda.11"(ptr %v50, i32 1)
  %t4 = mul nsw i32 %t3, 2
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i8, ptr %m2, align 1
  %t7 = call i32 @"lambda.9"(ptr %v50, i8 %t6)
  %t8 = add nsw i32 %t5, %t7
  ret i32 %t8
}

$"??$gn@UNc@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$gz@UNc@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v58 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v58, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 false to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$gz@UNc@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$gz@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v58 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v58, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 true to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 true to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 true to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  %t7 = zext i1 true to i32
  %t8 = mul nsw i32 8, %t7
  %t9 = add nsw i32 %t6, %t8
  ret i32 %t9
}

$"??$gz@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$go@UNc@@@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v63 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v63, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$go@UNc@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$go@H@@YAHXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v63 = alloca [1 x i8], align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v63, ptr align 1 %m0, i64 1, i1 false)
  %t0 = zext i1 false to i32
  %t1 = mul nsw i32 2, %t0
  %t2 = zext i1 false to i32
  %t3 = add nsw i32 %t2, %t1
  %t4 = zext i1 false to i32
  %t5 = mul nsw i32 4, %t4
  %t6 = add nsw i32 %t3, %t5
  ret i32 %t6
}

$"??$go@H@@YAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

