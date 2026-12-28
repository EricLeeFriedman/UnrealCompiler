target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?x@@3UR@@A", i64 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 1 to i64
  %t4 = mul i64 %t3, 16
  %t5 = getelementptr inbounds i8, ptr @"?arr@@3PAUR@@A", i64 %t4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load ptr, ptr %t6, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t2, %t9
  store i32 %t10, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?x@@3UR@@A" = dso_local global <{ [8 x i8], ptr }> <{ [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"?$RT1@x@@3UR@@A" }>, align 8

@"?arr@@3PAUR@@A" = dso_local global <{ [8 x i8], ptr, [8 x i8], ptr }> <{ [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"?$RT1@arr@@3PAUR@@A", [8 x i8] c"\03\00\00\00\00\00\00\00", ptr @"?$RT2@arr@@3PAUR@@A" }>, align 16

define internal void @"global.init.1"() {
L0:
  %t0 = load ptr, ptr @"?s@@3US@@A", align 8
  %t1 = sext i32 1 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = getelementptr inbounds i8, ptr @"?s@@3US@@A", i64 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 2
  %t11 = sext i8 %t3 to i32
  %t12 = add nsw i32 %t11, %t10
  %t13 = getelementptr inbounds i8, ptr @"?s@@3US@@A", i64 16
  %t14 = load ptr, ptr %t13, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 %t15, 3
  %t17 = add nsw i32 %t12, %t16
  %t18 = getelementptr inbounds i8, ptr @"?s@@3US@@A", i64 24
  %t19 = load ptr, ptr %t18, align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 5
  %t22 = add nsw i32 %t17, %t21
  store i32 %t22, ptr @"?early2@@3HA", align 4
  ret void
}

@"?early2@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?s@@3US@@A" = dso_local global <{ ptr, ptr, ptr, ptr }> <{ ptr @.str.0, ptr @"?$RT1@s@@3US@@A", ptr @"?$RT2@s@@3US@@A", ptr @"?$RT3@s@@3US@@A" }>, align 8

define internal void @"global.init.2"() {
L0:
  %t0 = load ptr, ptr @"?t@@3UT@@A", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 10
  %t3 = getelementptr inbounds i8, ptr @"?t@@3UT@@A", i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  store i32 %t6, ptr @"?early3@@3HA", align 4
  ret void
}

@"?early3@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?t@@3UT@@A" = dso_local global <{ ptr, ptr }> <{ ptr @"?$RT1@t@@3UT@@A", ptr @"?$RT2@t@@3UT@@A" }>, align 8

define internal void @"global.init.3"() {
L0:
  %t0 = load ptr, ptr @"?q@@3UQ@@A", align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr @"?q@@3UQ@@A", i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 8
  %t7 = getelementptr inbounds i8, ptr %t4, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t2, %t9
  store i32 %t10, ptr @"?early4@@3HA", align 4
  ret void
}

@"?early4@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?q@@3UQ@@A" = dso_local global <{ ptr, ptr }> <{ ptr @"?$RT1@q@@3UQ@@A", ptr @"?$RT2@q@@3UQ@@A" }>, align 8

define internal void @"global.init.4"() {
L0:
  %t0 = load ptr, ptr @"?nn@@3UN@@A", align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = getelementptr inbounds i8, ptr @"?nn@@3UN@@A", i64 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t3, %t5
  store i32 %t6, ptr @"?early5@@3HA", align 4
  ret void
}

@"?early5@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?nn@@3UN@@A" = dso_local global <{ ptr, [8 x i8] }> <{ ptr @"?$RT1@nn@@3UN@@A", [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?x@@3UR@@A", i64 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load i32, ptr @"?early@@3HA", align 4
  %t3 = load i32, ptr @"?early2@@3HA", align 4
  %t4 = mul nsw i32 %t3, 100
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr @"?early3@@3HA", align 4
  %t7 = mul nsw i32 %t6, 10000
  %t8 = add nsw i32 %t5, %t7
  %t9 = load i32, ptr @"?early4@@3HA", align 4
  %t10 = mul nsw i32 %t9, 100000
  %t11 = add nsw i32 %t8, %t10
  %t12 = load i32, ptr @"?early5@@3HA", align 4
  %t13 = mul nsw i32 %t12, 1000000
  %t14 = add nsw i32 %t11, %t13
  %t15 = load ptr, ptr @"?q@@3UQ@@A", align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = add nsw i32 %t14, %t16
  %t18 = getelementptr inbounds i8, ptr @"?q@@3UQ@@A", i64 8
  %t19 = load ptr, ptr %t18, align 8
  %t20 = sext i32 0 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  %t23 = getelementptr inbounds i8, ptr %t22, i64 4
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t17, %t24
  %t26 = load ptr, ptr @"?nn@@3UN@@A", align 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t25, %t27
  ret i32 %t28
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@"?$RT1@x@@3UR@@A" = internal global [4 x i8] c"*\00\00\00", align 4

@"?$RT1@arr@@3PAUR@@A" = internal global [4 x i8] c"\02\00\00\00", align 4

@"?$RT2@arr@@3PAUR@@A" = internal global [4 x i8] c"\04\00\00\00", align 4

@"?$RT1@s@@3US@@A" = internal global [8 x i8] c"\05\00\00\00\06\00\00\00", align 4

@"?$RT2@s@@3US@@A" = internal global [4 x i8] c"\07\00\00\00", align 4

@"?$RT3@s@@3US@@A" = internal global [4 x i8] c"\08\00\00\00", align 4

@"?$RT1@t@@3UT@@A" = internal global [4 x i8] c"\01\00\00\00", align 4

@"?$RT2@t@@3UT@@A" = internal global [4 x i8] c"\02\00\00\00", align 4

@"?$RT1@q@@3UQ@@A" = internal global [8 x i8] c"\01\00\00\00\02\00\00\00", align 4

@"?$RT2@q@@3UQ@@A" = internal global [16 x i8] c"\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00", align 4

@"?$RT2@nn@@3UN@@A" = internal global [4 x i8] c"\0B\00\00\00", align 4

@"?$RT1@nn@@3UN@@A" = internal global <{ [8 x i8], ptr }> <{ [8 x i8] c"\09\00\00\00\00\00\00\00", ptr @"?$RT2@nn@@3UN@@A" }>, align 8

