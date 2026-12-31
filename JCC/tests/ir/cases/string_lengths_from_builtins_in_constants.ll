target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?name@@3UView@@B" = dso_local constant <{ ptr, [8 x i8] }> <{ ptr @.str.0, [8 x i8] c"\05\00\00\00\00\00\00\00" }>, align 8

@"?wname@@3UWView@@B" = dso_local constant <{ ptr, [8 x i8] }> <{ ptr @.str.1, [8 x i8] c"\0B\00\00\00\00\00\00\00" }>, align 8

@"?prefix_len@@3_KB" = dso_local constant i64 12, align 8

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?name@@3UView@@B", i64 8
  %t1 = load i64, ptr %t0, align 8
  %t2 = sext i32 10000 to i64
  %t3 = mul i64 %t1, %t2
  %t4 = getelementptr inbounds i8, ptr @"?wname@@3UWView@@B", i64 8
  %t5 = load i64, ptr %t4, align 8
  %t6 = sext i32 100 to i64
  %t7 = mul i64 %t5, %t6
  %t8 = add i64 %t3, %t7
  %t9 = load i64, ptr @"?prefix_len@@3_KB", align 8
  %t10 = add i64 %t8, %t9
  %t11 = trunc i64 %t10 to i32
  ret i32 %t11
}

define dso_local i64 @"?local@@YA_KXZ"() {
L0:
  %t0 = load i64, ptr @"static.33.0", align 8
  ret i64 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  %t1 = call i64 @"?local@@YA_KXZ"()
  %t2 = trunc i64 %t1 to i32
  %t3 = mul nsw i32 %t2, 1000000
  %t4 = add nsw i32 %t0, %t3
  ret i32 %t4
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [6 x i8] c"abcde\00", align 1

@.str.1 = private unnamed_addr constant [12 x i16] [i16 84, i16 79, i16 98, i16 106, i16 101, i16 99, i16 116, i16 80, i16 116, i16 114, i16 60, i16 0], align 2

@"static.33.0" = internal constant i64 3, align 8

