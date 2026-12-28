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

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  ret i32 6
}

@"?$RT1@fp@@3AEBQ6AHXZEB" = internal global <{ ptr }> <{ ptr @"lambda.0.invoke" }>, align 8

@"?fp@@3AEBQ6AHXZEB" = dso_local constant ptr @"?$RT1@fp@@3AEBQ6AHXZEB", align 8

@"?$RT1@add@@3AEBV<lambda_1>@0?A0x74C3D617@@EB" = internal global [1 x i8] zeroinitializer, align 1

@"?add@@3AEBV<lambda_1>@0?A0x74C3D617@@EB" = dso_local constant ptr @"?$RT1@add@@3AEBV<lambda_1>@0?A0x74C3D617@@EB", align 8

@"?u@@3UU@@A" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = load i8, ptr @"?u@@3UU@@A", align 1
  %t1 = trunc i8 %t0 to i3
  %t2 = sext i3 %t1 to i32
  store i32 %t2, ptr @"?$RT1@bf@@3AEBHEB", align 4
  store ptr @"?$RT1@bf@@3AEBHEB", ptr @"?bf@@3AEBHEB", align 8
  ret void
}

@"?$RT1@bf@@3AEBHEB" = internal global [4 x i8] zeroinitializer, align 4

@"?bf@@3AEBHEB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?$RT1@qw@@3AEBUQ@@EB", i8 0, i64 4, i1 false)
  store i32 5, ptr @"?$RT1@qw@@3AEBUQ@@EB", align 4
  store ptr @"?$RT1@qw@@3AEBUQ@@EB", ptr @"?qw@@3AEBUQ@@EB", align 8
  %t0 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?$RT1@qw@@3AEBUQ@@EB" = internal global [4 x i8] zeroinitializer, align 4

@"?qw@@3AEBUQ@@EB" = dso_local global [8 x i8] zeroinitializer, align 8

@"?cc@@3AEAHEA" = dso_local constant ptr @"?n@@3HA", align 8

define internal i32 @"lambda.1"(ptr %closure, i32 %a0) {
L0:
  %v29 = alloca i32, align 4
  store i32 %a0, ptr %v29, align 4
  %t0 = load i32, ptr %v29, align 4
  %t1 = add nsw i32 %t0, 1
  ret i32 %t1
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = trunc i32 2 to i8
  %t1 = load i8, ptr @"?u@@3UU@@A", align 1
  %t2 = and i8 %t1, -8
  %t3 = and i8 %t0, 7
  %t4 = shl i8 %t3, 0
  %t5 = or i8 %t2, %t4
  store i8 %t5, ptr @"?u@@3UU@@A", align 1
  %t6 = load ptr, ptr @"??$v@H@@3AEAHEA", align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %t6, align 4
  %t9 = load ptr, ptr @"?cc@@3AEAHEA", align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, 1
  store i32 %t11, ptr %t9, align 4
  %t12 = load ptr, ptr @"?fp@@3AEBQ6AHXZEB", align 8
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call i32 %t13()
  %t15 = load ptr, ptr @"?add@@3AEBV<lambda_1>@0?A0x74C3D617@@EB", align 8
  %t16 = call i32 @"lambda.1"(ptr %t15, i32 1)
  %t17 = add nsw i32 %t14, %t16
  %t18 = load ptr, ptr @"?bf@@3AEBHEB", align 8
  %t19 = load i32, ptr %t18, align 4
  %t20 = add nsw i32 %t17, %t19
  %t21 = load ptr, ptr @"?qw@@3AEBUQ@@EB", align 8
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t20, %t22
  %t24 = load i32, ptr @"?early@@3HA", align 4
  %t25 = add nsw i32 %t24, %t23
  store i32 %t25, ptr @"?early@@3HA", align 4
  %t26 = load ptr, ptr @"?rr@@3$$QEAHEA", align 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t27, 1
  store i32 %t28, ptr %t26, align 4
  %t29 = load i32, ptr @"?n@@3HA", align 4
  %t30 = add nsw i32 %t29, 1
  store i32 %t30, ptr @"?n@@3HA", align 4
  %t31 = load i32, ptr @"?early@@3HA", align 4
  %t32 = mul nsw i32 %t31, 10000
  %t33 = load ptr, ptr @"?r@@3AEBHEB", align 8
  %t34 = load i32, ptr %t33, align 4
  %t35 = mul nsw i32 %t34, 1000
  %t36 = add nsw i32 %t32, %t35
  %t37 = load ptr, ptr @"?rr@@3$$QEAHEA", align 8
  %t38 = load i32, ptr %t37, align 4
  %t39 = mul nsw i32 %t38, 100
  %t40 = add nsw i32 %t36, %t39
  %t41 = load ptr, ptr @"?a@@3AEAHEA", align 8
  %t42 = load i32, ptr %t41, align 4
  %t43 = mul nsw i32 %t42, 10
  %t44 = add nsw i32 %t40, %t43
  %t45 = sext i32 1 to i64
  %t46 = getelementptr inbounds i8, ptr @.str.0, i64 %t45
  %t47 = load i8, ptr %t46, align 1
  %t48 = sext i8 %t47 to i32
  %t49 = add nsw i32 %t44, %t48
  ret i32 %t49
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Q@@QEAA@XZ"(ptr @"?$RT1@qw@@3AEBUQ@@EB")
  ret void
}

define linkonce_odr dso_local void @"??1Q@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Q@@QEAA@XZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

@.str.0 = private unnamed_addr constant [3 x i8] c"dd\00", align 1

define internal i32 @"lambda.0.invoke"() {
L0:
  %r = call i32 @"lambda.0"(ptr null)
  ret i32 %r
}

$"??$v@H@@3AEAHEA" = comdat any

@"??$v@H@@3AEAHEA" = linkonce_odr dso_local constant ptr @"?n@@3HA", comdat, align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

