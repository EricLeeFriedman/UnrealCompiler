target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?N@W@@2_KB" = dso_local constant i64 12, align 8

@"?K@W@@2HB" = dso_local constant i32 3, align 4

define dso_local i32 @"?f@W@@QEAAHXZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  %v21 = alloca [12 x i8], align 1
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %v21, i8 0, i64 12, i1 false)
  %t0 = trunc i32 0 to i8
  store i8 %t0, ptr %v21, align 1
  %t1 = load i64, ptr @"?N@W@@2_KB", align 8
  %t2 = sext i32 1 to i64
  %t3 = sub i64 %t1, %t2
  %t4 = getelementptr inbounds i8, ptr %v21, i64 %t3
  %t5 = trunc i32 5 to i8
  store i8 %t5, ptr %t4, align 1
  %t6 = trunc i64 12 to i32
  %t7 = load i64, ptr @"?N@W@@2_KB", align 8
  %t8 = sext i32 1 to i64
  %t9 = sub i64 %t7, %t8
  %t10 = getelementptr inbounds i8, ptr %v21, i64 %t9
  %t11 = load i8, ptr %t10, align 1
  %t12 = zext i8 %t11 to i32
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t6, %t13
  %t15 = sext i32 0 to i64
  %t16 = getelementptr inbounds i8, ptr %v21, i64 %t15
  %t17 = load i8, ptr %t16, align 1
  %t18 = zext i8 %t17 to i32
  %t19 = add nsw i32 %t14, %t18
  ret i32 %t19
}

define dso_local i32 @"?g@@YAHXZ"() {
L0:
  %v23 = alloca [6 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 24, i1 false)
  store i32 1, ptr %v23, align 4
  %t0 = getelementptr inbounds i8, ptr %v23, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = udiv i64 24, 4
  %t2 = trunc i64 %t1 to i32
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %v23, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  %t7 = mul nsw i32 %t6, 10
  %t8 = add nsw i32 %t2, %t7
  ret i32 %t8
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v25 = alloca [1 x i8], align 1
  %t0 = call i32 @"?f@W@@QEAAHXZ"(ptr %v25)
  %t1 = call i32 @"?g@@YAHXZ"()
  %t2 = mul nsw i32 %t1, 1000
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

