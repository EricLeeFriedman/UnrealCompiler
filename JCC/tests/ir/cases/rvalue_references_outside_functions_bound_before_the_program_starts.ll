target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?called@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Early@@QEAA@XZ"(ptr @"?early@@3UEarly@@A")
  ret void
}

@"?early@@3UEarly@@A" = dso_local global [4 x i8] zeroinitializer, align 4

@"?x1@@3AEAUS@@EA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?c@@3UC@@A", i64 4), align 8

@"?x2@@3$$QEAUS@@EA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?c@@3UC@@A", i64 4), align 8

@"?x3@@3$$QEAUS@@EA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?c@@3UC@@A", i64 4), align 8

@"?y1@@3AEAUB@@EA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?c@@3UC@@A", i64 8), align 8

@"?y2@@3AEAUB@@EA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?c@@3UC@@A", i64 8), align 8

@"?y3@@3$$QEAUB@@EA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?c@@3UC@@A", i64 8), align 8

@"?y4@@3AEAUD@@EA" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?c@@3UC@@A", i64 8), align 8

@"?a@@3$$QEAHEA" = dso_local constant ptr @"?n@@3HA", align 8

@"?b@@3$$QEBHEB" = dso_local constant ptr @"?n@@3HA", align 8

@"?e@@3$$QEBUS@@EB" = dso_local constant ptr getelementptr inbounds (i8, ptr @"?c@@3UC@@A", i64 4), align 8

@"?c@@3UC@@A" = dso_local global [16 x i8] c"\04\00\00\00\05\00\00\00\06\00\00\00\07\00\00\00", align 4

@"?n@@3HA" = dso_local global i32 3, align 4

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??$mv@H@@YA$$QEAHAEAH@Z"(ptr @"?n@@3HA")
  %t1 = load i32, ptr %t0, align 4
  store i32 %t1, ptr @"?$RT1@of_other_type@@3$$QEAJEA", align 4
  store ptr @"?$RT1@of_other_type@@3$$QEAJEA", ptr @"?of_other_type@@3$$QEAJEA", align 8
  ret void
}

@"?$RT1@of_other_type@@3$$QEAJEA" = internal global [4 x i8] zeroinitializer, align 4

@"?of_other_type@@3$$QEAJEA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?$RT1@of_a_value@@3$$QEAHEA" = internal global [4 x i8] c"\07\00\00\00", align 4

@"?of_a_value@@3$$QEAHEA" = dso_local constant ptr @"?$RT1@of_a_value@@3$$QEAHEA", align 8

define dso_local ptr @"??0Early@@QEAA@XZ"(ptr %this) {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr @"?x1@@3AEAUS@@EA", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = load ptr, ptr @"?x2@@3$$QEAUS@@EA", align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = mul nsw i32 %t5, 2
  %t7 = add nsw i32 %t3, %t6
  %t8 = load ptr, ptr @"?x3@@3$$QEAUS@@EA", align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 3
  %t11 = add nsw i32 %t7, %t10
  %t12 = load ptr, ptr @"?y1@@3AEAUB@@EA", align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 4
  %t15 = add nsw i32 %t11, %t14
  %t16 = load ptr, ptr @"?y2@@3AEAUB@@EA", align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 5
  %t19 = add nsw i32 %t15, %t18
  %t20 = load ptr, ptr @"?y3@@3$$QEAUB@@EA", align 8
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 6
  %t23 = add nsw i32 %t19, %t22
  %t24 = load ptr, ptr @"?y4@@3AEAUD@@EA", align 8
  %t25 = getelementptr inbounds i8, ptr %t24, i64 4
  %t26 = load i32, ptr %t25, align 4
  %t27 = mul nsw i32 %t26, 7
  %t28 = add nsw i32 %t23, %t27
  %t29 = load ptr, ptr @"?a@@3$$QEAHEA", align 8
  %t30 = load i32, ptr %t29, align 4
  %t31 = mul nsw i32 %t30, 8
  %t32 = add nsw i32 %t28, %t31
  %t33 = load ptr, ptr @"?b@@3$$QEBHEB", align 8
  %t34 = load i32, ptr %t33, align 4
  %t35 = mul nsw i32 %t34, 9
  %t36 = add nsw i32 %t32, %t35
  %t37 = load ptr, ptr @"?e@@3$$QEBUS@@EB", align 8
  %t38 = load i32, ptr %t37, align 4
  %t39 = mul nsw i32 %t38, 10
  %t40 = add nsw i32 %t36, %t39
  store i32 %t40, ptr %t1, align 4
  %t41 = load ptr, ptr %this.addr, align 8
  ret ptr %t41
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?a@@3$$QEAHEA", align 8
  store i32 10, ptr %t0, align 4
  %t1 = load i32, ptr @"?early@@3UEarly@@A", align 4
  %t2 = load i32, ptr @"?n@@3HA", align 4
  %t3 = add nsw i32 %t1, %t2
  %t4 = load ptr, ptr @"?b@@3$$QEBHEB", align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t3, %t5
  %t7 = mul nsw i32 %t6, 1000
  %t8 = load ptr, ptr @"?of_other_type@@3$$QEAJEA", align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 %t9, 100
  %t11 = add nsw i32 %t7, %t10
  %t12 = load ptr, ptr @"?of_a_value@@3$$QEAHEA", align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 10
  %t15 = add nsw i32 %t11, %t14
  %t16 = load i32, ptr @"?called@@3HA", align 4
  %t17 = add nsw i32 %t15, %t16
  ret i32 %t17
}

define linkonce_odr dso_local ptr @"??$mv@H@@YA$$QEAHAEAH@Z"(ptr %a0) comdat {
L0:
  %v39 = alloca ptr, align 8
  store ptr %a0, ptr %v39, align 8
  call void @"?T@@YAXXZ"()
  %t0 = load ptr, ptr %v39, align 8
  ret ptr %t0
}

$"??$mv@H@@YA$$QEAHAEAH@Z" = comdat any

define linkonce_odr dso_local void @"?T@@YAXXZ"() comdat {
L0:
  %t0 = load i32, ptr @"?called@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?called@@3HA", align 4
  ret void
}

$"?T@@YAXXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

