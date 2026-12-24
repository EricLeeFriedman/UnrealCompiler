target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?d@@3UD@@A" = dso_local global [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", align 4

define internal void @"global.init.0"() {
L0:
  store i32 1, ptr @"?ds@@3PAUD@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?ds@@3PAUD@@A", i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr @"?ds@@3PAUD@@A", i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr @"?ds@@3PAUD@@A", i64 12
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 3, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr @"?ds@@3PAUD@@A", i64 24
  store i32 1, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 2, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %t5, i64 8
  store i32 3, ptr %t7, align 4
  ret void
}

@"?ds@@3PAUD@@A" = dso_local global [36 x i8] zeroinitializer, align 4

@"?p@@3PEAUB@@EA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?d@@3UD@@A", i64 4) }>, align 8

@"?q@@3PEAUB@@EA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr getelementptr (i8, ptr @"?ds@@3PAUD@@A", i64 12), i64 4) }>, align 8

@"?r@@3PEAUB@@EA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr getelementptr (i8, ptr @"?ds@@3PAUD@@A", i64 12), i64 4) }>, align 8

@"?s@@3PEBUB@@EB" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr getelementptr (i8, ptr @"?ds@@3PAUD@@A", i64 24), i64 4) }>, align 8

@"?t@@3PEAUB@@EA" = dso_local global ptr null, align 8

@"?u@@3PEAUB@@EA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?d@@3UD@@A", i64 4) }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?p@@3PEAUB@@EA", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  %t3 = load ptr, ptr @"?p@@3PEAUB@@EA", align 8
  %t4 = ptrtoint ptr %t3 to i64
  %t5 = ptrtoint ptr @"?d@@3UD@@A" to i64
  %t6 = sub i64 %t4, %t5
  %t7 = trunc i64 %t6 to i32
  %t8 = mul nsw i32 %t7, 1000
  %t9 = add nsw i32 %t2, %t8
  %t10 = load ptr, ptr @"?q@@3PEAUB@@EA", align 8
  %t11 = ptrtoint ptr %t10 to i64
  %t12 = ptrtoint ptr @"?ds@@3PAUD@@A" to i64
  %t13 = sub i64 %t11, %t12
  %t14 = trunc i64 %t13 to i32
  %t15 = mul nsw i32 %t14, 10000
  %t16 = add nsw i32 %t9, %t15
  %t17 = load ptr, ptr @"?r@@3PEAUB@@EA", align 8
  %t18 = ptrtoint ptr %t17 to i64
  %t19 = ptrtoint ptr @"?ds@@3PAUD@@A" to i64
  %t20 = sub i64 %t18, %t19
  %t21 = trunc i64 %t20 to i32
  %t22 = add nsw i32 %t16, %t21
  %t23 = load ptr, ptr @"?s@@3PEBUB@@EB", align 8
  %t24 = ptrtoint ptr %t23 to i64
  %t25 = ptrtoint ptr @"?ds@@3PAUD@@A" to i64
  %t26 = sub i64 %t24, %t25
  %t27 = trunc i64 %t26 to i32
  %t28 = mul nsw i32 %t27, 7
  %t29 = add nsw i32 %t22, %t28
  %t30 = load ptr, ptr @"?t@@3PEAUB@@EA", align 8
  %t31 = icmp eq ptr %t30, null
  %t32 = zext i1 %t31 to i32
  %t33 = add nsw i32 %t29, %t32
  %t34 = load ptr, ptr @"?u@@3PEAUB@@EA", align 8
  %t35 = load i32, ptr %t34, align 4
  %t36 = add nsw i32 %t33, %t35
  ret i32 %t36
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

