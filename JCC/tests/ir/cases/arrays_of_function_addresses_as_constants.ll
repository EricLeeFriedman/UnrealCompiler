target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Singletons@@3QBQ6APEAUObj@@H@ZB" = internal constant [2 x ptr] [ptr @"?MakeA@@YAPEAUObj@@H@Z", ptr @"?MakeB@@YAPEAUObj@@H@Z"], align 16

define dso_local ptr @"?MakeB@@YAPEAUObj@@H@Z"(i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  %t0 = load i32, ptr %v16, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi ptr [ @"static.18.0", %L1 ], [ null, %L2 ]
  ret ptr %t2
}

define dso_local ptr @"?MakeA@@YAPEAUObj@@H@Z"(i32 %a0) {
L0:
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v19, align 4
  %t0 = load i32, ptr %v19, align 4
  %t1 = icmp ne i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi ptr [ @"static.21.1", %L1 ], [ null, %L2 ]
  ret ptr %t2
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = sext i32 0 to i64
  %t1 = mul i64 %t0, 8
  %t2 = getelementptr inbounds i8, ptr @"?Singletons@@3QBQ6APEAUObj@@H@ZB", i64 %t1
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call ptr %t3(i32 1)
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr @"?Singletons@@3QBQ6APEAUObj@@H@ZB", i64 %t7
  %t9 = load ptr, ptr %t8, align 8
  %t10 = call ptr %t9(i32 1)
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t5, %t12
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 8
  %t16 = getelementptr inbounds i8, ptr @"?Singletons@@3QBQ6APEAUObj@@H@ZB", i64 %t15
  %t17 = load ptr, ptr %t16, align 8
  %t18 = call ptr %t17(i32 0)
  %t19 = icmp eq ptr %t18, null
  %t20 = zext i1 %t19 to i32
  %t21 = mul nsw i32 %t20, 100
  %t22 = add nsw i32 %t13, %t21
  ret i32 %t22
}

@"static.18.0" = internal global [4 x i8] c"\02\00\00\00", align 4

@"static.21.1" = internal global [4 x i8] c"\01\00\00\00", align 4

