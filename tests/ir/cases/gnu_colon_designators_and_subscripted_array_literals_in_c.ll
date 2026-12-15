target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"s" = internal global [12 x i8] c"\02\00\00\00\05\00\00\00\00\00\00\00", align 4

define dso_local i32 @"run"() {
L0:
  %m0 = alloca [16 x i8], align 4
  %t0 = load i32, ptr @"s", align 4
  %t1 = getelementptr inbounds i8, ptr @"s", i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 10
  %t4 = add nsw i32 %t0, %t3
  %t5 = call i32 @"pick"(i32 1)
  %t6 = mul nsw i32 %t5, 100
  %t7 = add nsw i32 %t4, %t6
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 16, i1 false)
  store i32 1, ptr %m0, align 4
  %t8 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 2, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 3, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %m0, i64 12
  store i32 4, ptr %t10, align 4
  %t11 = call i32 @"sum"(ptr %m0, i32 4)
  %t12 = mul nsw i32 %t11, 10000
  %t13 = add nsw i32 %t7, %t12
  ret i32 %t13
}

define internal i32 @"pick"(i32 %a0) {
L0:
  %m0 = alloca [12 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %v17 = alloca i32, align 4
  store i32 %a0, ptr %v17, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 12, i1 false)
  store i32 10, ptr %m0, align 4
  %t0 = getelementptr inbounds i8, ptr %m0, i64 4
  store i32 20, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %m0, i64 8
  store i32 30, ptr %t1, align 4
  %t2 = load i32, ptr %v17, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %m0, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 12, i1 false)
  store i32 1, ptr %m1, align 4
  %t7 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 zeroinitializer, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %m1, i64 8
  %t9 = trunc i32 3 to i8
  store i8 %t9, ptr %t8, align 1
  %t10 = getelementptr inbounds i8, ptr %m1, i64 8
  %t11 = load i8, ptr %t10, align 1
  %t12 = sext i8 %t11 to i32
  %t13 = add nsw i32 %t6, %t12
  ret i32 %t13
}

define internal i32 @"sum"(ptr %a0, i32 %a1) {
L0:
  %v19 = alloca ptr, align 8
  %v20 = alloca i32, align 4
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  store ptr %a0, ptr %v19, align 8
  store i32 %a1, ptr %v20, align 4
  store i32 0, ptr %v22, align 4
  store i32 0, ptr %v23, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v23, align 4
  %t1 = load i32, ptr %v20, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load ptr, ptr %v19, align 8
  %t4 = load i32, ptr %v23, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = mul i64 %t5, 4
  %t7 = getelementptr inbounds i8, ptr %t3, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = load i32, ptr %v22, align 4
  %t10 = add nsw i32 %t9, %t8
  store i32 %t10, ptr %v22, align 4
  br label %L3
L3:
  %t11 = load i32, ptr %v23, align 4
  %t12 = add nsw i32 %t11, 1
  store i32 %t12, ptr %v23, align 4
  br label %L1
L4:
  %t13 = load i32, ptr %v22, align 4
  ret i32 %t13
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

