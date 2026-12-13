target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?G@@3UView@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @.str.0, [8 x i8] c"\04\00\00\00\00\00\00\00" }>, align 8

@"?Z@@3UView@@B" = internal constant [16 x i8] c"\00\00\00\00\00\00\00\00\02\00\00\00\00\00\00\00", align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v34 = alloca [24 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v34, i8 0, i64 24, i1 false)
  %t0 = trunc i64 20 to i32
  %t1 = load ptr, ptr @"?G@@3UView@@B", align 8
  %t2 = sext i32 1 to i64
  %t3 = getelementptr inbounds i8, ptr %t1, i64 %t2
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = sext i8 98 to i32
  %t7 = icmp eq i32 %t5, %t6
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 100
  %t10 = add nsw i32 %t0, %t9
  ret i32 %t10
}

@.str.0 = private unnamed_addr constant [5 x i8] c"abcd\00", align 1

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

