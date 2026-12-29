target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?counted@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"anonymous.union.12", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"anonymous.union.12", align 4
  %t2 = load i32, ptr @"anonymous.union.12", align 4
  ret i32 %t2
}

define dso_local i32 @"?begun@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"anonymous.union.16", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"anonymous.union.16", align 4
  ret i32 %t0
}

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %t0 = sext i32 0 to i64
  %t1 = getelementptr inbounds i8, ptr @"anonymous.union.20", i64 %t0
  %t2 = load i8, ptr %t1, align 1
  %t3 = zext i8 %t2 to i32
  %t4 = mul nsw i32 %t3, 10
  %t5 = sext i32 1 to i64
  %t6 = getelementptr inbounds i8, ptr @"anonymous.union.20", i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = zext i8 %t7 to i32
  %t9 = add nsw i32 %t4, %t8
  ret i32 %t9
}

define internal i32 @"lambda.1"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"anonymous.union.20", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"anonymous.union.20", align 4
  %t2 = load i32, ptr @"anonymous.union.20", align 4
  ret i32 %t2
}

define dso_local i32 @"?in_lambda@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %v23 = alloca [1 x i8], align 1
  %v24 = alloca [1 x i8], align 1
  store i32 258, ptr @"anonymous.union.20", align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v23, ptr align 1 %m0, i64 1, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v24, ptr align 1 %m1, i64 1, i1 false)
  %t0 = call i32 @"lambda.1"(ptr %v24)
  %t1 = call i32 @"lambda.0"(ptr %v23)
  ret i32 %t1
}

define internal i32 @"lambda.2"(ptr %closure) {
L0:
  %t0 = load i32, ptr @"anonymous.union.25", align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?of_the_file@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  store i32 4, ptr @"anonymous.union.25", align 4
  %t0 = call i32 @"lambda.2"(ptr %m0)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?counted@@YAHXZ"()
  %t1 = call i32 @"?begun@@YAHXZ"()
  %t2 = call i32 @"?counted@@YAHXZ"()
  %t3 = icmp ne i32 %t2, 2
  br i1 %t3, label %L2, label %L1
L1:
  %t4 = call i32 @"?begun@@YAHXZ"()
  %t5 = icmp ne i32 %t4, 8
  br label %L2
L2:
  %t6 = phi i1 [ true, %L0 ], [ %t5, %L1 ]
  br i1 %t6, label %L3, label %L4
L3:
  ret i32 1000
L4:
  %t7 = call i32 @"?in_lambda@@YAHXZ"()
  %t8 = mul nsw i32 %t7, 10
  %t9 = call i32 @"?of_the_file@@YAHXZ"()
  %t10 = add nsw i32 %t8, %t9
  ret i32 %t10
}

@"anonymous.union.12" = internal global [4 x i8] zeroinitializer, align 4

@"anonymous.union.16" = internal global [4 x i8] c"\07\00\00\00", align 4

@"anonymous.union.20" = internal global [4 x i8] zeroinitializer, align 4

@"anonymous.union.25" = internal global [4 x i8] zeroinitializer, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

