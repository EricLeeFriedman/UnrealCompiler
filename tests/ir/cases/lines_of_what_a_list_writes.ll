target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?of_value@@3UPair@@A" = dso_local global [12 x i8] c"\03\00\00\00\07\00\00\00\08\00\00\00", align 4

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?of_call@@3UPair@@A", i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?of_call@@3UPair@@A", i8 0, i64 4, i1 false)
  store i32 3, ptr @"?of_call@@3UPair@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?of_call@@3UPair@@A", i64 4
  %t1 = call i32 @"?given@@YA?AUM@@XZ"()
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr @"?of_call@@3UPair@@A", i64 8
  store i32 10, ptr %t2, align 4
  ret void
}

@"?of_call@@3UPair@@A" = dso_local global [12 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?in_parens@@3UPair@@A", i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?in_parens@@3UPair@@A", i8 0, i64 4, i1 false)
  store i32 11, ptr @"?in_parens@@3UPair@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?in_parens@@3UPair@@A", i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr @"?in_parens@@3UPair@@A", i64 8
  store i32 12, ptr %t1, align 4
  ret void
}

@"?in_parens@@3UPair@@A" = dso_local global [12 x i8] zeroinitializer, align 4

@"?constant@@3UPair@@B" = internal constant [12 x i8] c"\03\00\00\00\0D\00\00\00\0E\00\00\00", align 4

@"?rows@@3UTwice@@A" = dso_local global [12 x i8] c"\03\00\00\00\0F\00\00\00\10\00\00\00", align 4

define dso_local i32 @"?given@@YA?AUM@@XZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = load i32, ptr %m0, align 4
  ret i32 %t0
}

define dso_local i32 @"?sum@@YAHAEBUPair@@@Z"(ptr %a0) {
L0:
  %v29 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  %t0 = load ptr, ptr %v29, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v29, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 100, %t4
  %t6 = add nsw i32 %t1, %t5
  %t7 = load ptr, ptr %v29, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 10000, %t9
  %t11 = add nsw i32 %t6, %t10
  ret i32 %t11
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %v32 = alloca i32, align 4
  %v33 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 4, i1 false)
  store i32 3, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t0, i8 0, i64 4, i1 false)
  store i32 19, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 20, ptr %t1, align 4
  %t2 = call i32 @"?sum@@YAHAEBUPair@@@Z"(ptr %m0)
  store i32 %t2, ptr %v32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 12, i1 false)
  br i1 true, label %L1, label %L2
L1:
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 3, ptr %m1, align 4
  br label %L3
L2:
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  store i32 21, ptr %m1, align 4
  br label %L3
L3:
  %t3 = getelementptr inbounds i8, ptr %m1, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 4, i1 false)
  store i32 3, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %m1, i64 8
  store i32 22, ptr %t4, align 4
  %t5 = call i32 @"?sum@@YAHAEBUPair@@@Z"(ptr %m1)
  store i32 %t5, ptr %v33, align 4
  %t6 = call i32 @"?sum@@YAHAEBUPair@@@Z"(ptr @"?of_value@@3UPair@@A")
  %t7 = call i32 @"?sum@@YAHAEBUPair@@@Z"(ptr @"?of_call@@3UPair@@A")
  %t8 = mul nsw i32 3, %t7
  %t9 = add nsw i32 %t6, %t8
  %t10 = call i32 @"?sum@@YAHAEBUPair@@@Z"(ptr @"?in_parens@@3UPair@@A")
  %t11 = mul nsw i32 5, %t10
  %t12 = add nsw i32 %t9, %t11
  %t13 = call i32 @"?sum@@YAHAEBUPair@@@Z"(ptr @"?constant@@3UPair@@B")
  %t14 = mul nsw i32 7, %t13
  %t15 = add nsw i32 %t12, %t14
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr @"?rows@@3UTwice@@A", i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr @"?rows@@3UTwice@@A", i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 100, %t23
  %t25 = add nsw i32 %t19, %t24
  %t26 = getelementptr inbounds i8, ptr @"?rows@@3UTwice@@A", i64 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = mul nsw i32 10000, %t27
  %t29 = add nsw i32 %t25, %t28
  %t30 = mul nsw i32 11, %t29
  %t31 = add nsw i32 %t15, %t30
  %t32 = load i32, ptr %v32, align 4
  %t33 = mul nsw i32 13, %t32
  %t34 = add nsw i32 %t31, %t33
  %t35 = load i32, ptr %v33, align 4
  %t36 = mul nsw i32 17, %t35
  %t37 = add nsw i32 %t34, %t36
  ret i32 %t37
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

