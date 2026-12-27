target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?x@@3HA" = dso_local global i32 5, align 4

@"?y@@3HA" = dso_local global i32 6, align 4

@"?first@@3PEBHEB" = dso_local global <{ ptr }> <{ ptr @"?x@@3HA" }>, align 8

@"?second@@3PEBHEB" = dso_local global <{ ptr }> <{ ptr @"?x@@3HA" }>, align 8

@"?fourth@@3PEBHEB" = internal global <{ ptr }> <{ ptr @"?x@@3HA" }>, align 8

@"?sixth@@3AEAHEA" = dso_local constant ptr @"?x@@3HA", align 8

@"?seventh@@3PERA@@HER1@" = dso_local global [4 x i8] c"\00\00\00\00", align 4

@"?eighth@@3PEBHEB" = dso_local global <{ ptr }> <{ ptr @"?x@@3HA" }>, align 8

define dso_local void @"?change@@YAXXZ"() {
L0:
  store ptr @"?y@@3HA", ptr @"?first@@3PEBHEB", align 8
  store ptr @"?y@@3HA", ptr @"?second@@3PEBHEB", align 8
  store ptr @"?y@@3HA", ptr @"?fourth@@3PEBHEB", align 8
  store ptr @"?y@@3HA", ptr @"?eighth@@3PEBHEB", align 8
  store i32 8, ptr @"?x@@3HA", align 4
  %t0 = load ptr, ptr @"?sixth@@3AEAHEA", align 8
  store i32 9, ptr %t0, align 4
  ret void
}

define dso_local i32 @"?read@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?first@@3PEBHEB", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr @"?second@@3PEBHEB", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load i32, ptr @"?x@@3HA", align 4
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr @"?fourth@@3PEBHEB", align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t6, %t8
  %t10 = load ptr, ptr @"?eighth@@3PEBHEB", align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t9, %t11
  %t13 = add nsw i32 %t12, 7
  ret i32 %t13
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v28 = alloca i32, align 4
  %v29 = alloca [4 x i8], align 4
  %t0 = call i32 @"?read@@YAHXZ"()
  store i32 %t0, ptr %v28, align 4
  call void @"?change@@YAXXZ"()
  call void @llvm.memset.p0.i64(ptr align 4 %v29, i8 0, i64 4, i1 false)
  store i32 3, ptr %v29, align 4
  %t1 = load i32, ptr %v28, align 4
  %t2 = mul nsw i32 %t1, 1000
  %t3 = call i32 @"?read@@YAHXZ"()
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr @"?x@@3HA", align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i32, ptr @"?seventh@@3PERA@@HER1@", align 4
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %v29, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = add nsw i32 %t7, %t11
  ret i32 %t12
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

