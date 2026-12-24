target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = load ptr, ptr @"?r@@3AEBHEB", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr @"?rr@@3$$QEAHEA", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  %t5 = load ptr, ptr @"?d@@3AEBNEB", align 8
  %t6 = load double, ptr %t5, align 8
  %t7 = sitofp i32 10 to double
  %t8 = fmul double %t6, %t7
  %t9 = fptosi double %t8 to i32
  %t10 = add nsw i32 %t4, %t9
  %t11 = load ptr, ptr @"?p@@3AEBUP@@EB", align 8
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = add nsw i32 %t10, %t13
  store i32 %t14, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?$RT1@r@@3AEBHEB" = internal global [4 x i8] c"\05\00\00\00", align 4

@"?r@@3AEBHEB" = dso_local constant ptr @"?$RT1@r@@3AEBHEB", align 8

@"?$RT1@rr@@3$$QEAHEA" = internal global [4 x i8] c"\07\00\00\00", align 4

@"?rr@@3$$QEAHEA" = dso_local constant ptr @"?$RT1@rr@@3$$QEAHEA", align 8

@"?$RT1@d@@3AEBNEB" = internal global [8 x i8] c"\00\00\00\00\00\00\04@", align 8

@"?d@@3AEBNEB" = dso_local constant ptr @"?$RT1@d@@3AEBNEB", align 8

@"?$RT1@p@@3AEBUP@@EB" = internal global [8 x i8] c"\03\00\00\00\04\00\00\00", align 4

@"?p@@3AEBUP@@EB" = dso_local constant ptr @"?$RT1@p@@3AEBUP@@EB", align 8

@"?n@@3HA" = dso_local global i32 3, align 4

@"?a@@3AEAHEA" = dso_local constant ptr @"?n@@3HA", align 8

@"?b@@3AEAY02$$CBDEA" = dso_local constant ptr @.str.0, align 8

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?rr@@3$$QEAHEA", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load i32, ptr @"?n@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?n@@3HA", align 4
  %t5 = load i32, ptr @"?early@@3HA", align 4
  %t6 = mul nsw i32 %t5, 10000
  %t7 = load ptr, ptr @"?r@@3AEBHEB", align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 1000
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr @"?rr@@3$$QEAHEA", align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 100
  %t14 = add nsw i32 %t10, %t13
  %t15 = load ptr, ptr @"?a@@3AEAHEA", align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = add nsw i32 %t14, %t17
  %t19 = sext i32 1 to i64
  %t20 = getelementptr inbounds i8, ptr @.str.0, i64 %t19
  %t21 = load i8, ptr %t20, align 1
  %t22 = sext i8 %t21 to i32
  %t23 = add nsw i32 %t18, %t22
  ret i32 %t23
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [3 x i8] c"dd\00", align 1

