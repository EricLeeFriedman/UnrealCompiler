target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?read_early@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?one@@3Uvec3@@B" = dso_local constant [24 x i8] c"\00\00\00\00\00\00\F0?\00\00\00\00\00\00\F0?\00\00\00\00\00\00\F0?", align 8

@"?identity@@3Uquat@@B" = dso_local constant [32 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\F0?", align 8

@"?two@@3Upair@@B" = dso_local constant [12 x i8] c"\04\00\00\00\05\00\00\00\06\00\00\00", align 4

@"?partial@@3Uvec3@@B" = dso_local constant [24 x i8] c"\00\00\00\00\00\00\22@\00\00\00\00\00\00\1C@\00\00\00\00\00\00\00\00", align 8

define dso_local i32 @"?read_early@@YAHXZ"() {
L0:
  %t0 = load double, ptr @"?one@@3Uvec3@@B", align 8
  %t1 = getelementptr inbounds i8, ptr @"?one@@3Uvec3@@B", i64 16
  %t2 = load double, ptr %t1, align 8
  %t3 = fadd double %t0, %t2
  %t4 = fptosi double %t3 to i32
  %t5 = mul nsw i32 %t4, 100000
  %t6 = getelementptr inbounds i8, ptr @"?identity@@3Uquat@@B", i64 24
  %t7 = load double, ptr %t6, align 8
  %t8 = fptosi double %t7 to i32
  %t9 = mul nsw i32 %t8, 10000
  %t10 = add nsw i32 %t5, %t9
  %t11 = getelementptr inbounds i8, ptr @"?two@@3Upair@@B", i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t10, %t13
  %t15 = getelementptr inbounds i8, ptr @"?two@@3Upair@@B", i64 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 100
  %t18 = add nsw i32 %t14, %t17
  %t19 = getelementptr inbounds i8, ptr @"?partial@@3Uvec3@@B", i64 8
  %t20 = load double, ptr %t19, align 8
  %t21 = fptosi double %t20 to i32
  %t22 = mul nsw i32 %t21, 10
  %t23 = add nsw i32 %t18, %t22
  %t24 = getelementptr inbounds i8, ptr @"?partial@@3Uvec3@@B", i64 16
  %t25 = load double, ptr %t24, align 8
  %t26 = fptosi double %t25 to i32
  %t27 = add nsw i32 %t23, %t26
  ret i32 %t27
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  ret i32 %t0
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

