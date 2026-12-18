target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?gp@@3PEQA@@HEQ1@" = dso_local global i32 4294967295, align 4

@"?ga@@3PAPEQA@@HA" = dso_local global [2 x i32] [i32 -1, i32 -1], align 4

define internal void @"global.init.0"() {
L0:
  ret void
}

@"?gb@@3UB@@A" = dso_local global [4 x i8] c"\FF\FF\FF\FF", align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?gp@@3PEQA@@HEQ1@", align 4
  %t1 = icmp ne i32 %t0, -1
  %t2 = load i32, ptr @"static.21.0", align 4
  %t3 = icmp ne i32 %t2, -1
  %t4 = zext i1 %t1 to i32
  %t5 = zext i1 %t3 to i32
  %t6 = add nsw i32 %t4, %t5
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr @"?ga@@3PAPEQA@@HA", i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp ne i32 %t10, -1
  %t12 = zext i1 %t11 to i32
  %t13 = add nsw i32 %t6, %t12
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr @"static.22.1", i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp ne i32 %t17, -1
  %t19 = zext i1 %t18 to i32
  %t20 = add nsw i32 %t13, %t19
  %t21 = load i32, ptr @"?gb@@3UB@@A", align 4
  %t22 = icmp ne i32 %t21, -1
  %t23 = zext i1 %t22 to i32
  %t24 = add nsw i32 %t20, %t23
  ret i32 %t24
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@"static.21.0" = internal global i32 -1, align 4

@"static.22.1" = internal global [8 x i8] c"\FF\FF\FF\FF\FF\FF\FF\FF", align 4

