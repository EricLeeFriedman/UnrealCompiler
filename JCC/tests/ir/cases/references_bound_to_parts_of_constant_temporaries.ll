target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?counted@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?early@@YAHXZ"()
  store i32 %t0, ptr @"?seen@@3HB", align 4
  ret void
}

@"?seen@@3HB" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT1@whole_part@@3AEBHEB" = internal global <{ ptr, [24 x i8] }> <{ ptr @"??_7V@@6B@", [24 x i8] c"\01\00\00\00\09\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\00\00\00\00" }>, align 8

@"?whole_part@@3AEBHEB" = dso_local constant ptr getelementptr (i8, ptr @"?$RT1@whole_part@@3AEBHEB", i64 16), align 8

@"?$RT1@element@@3AEBHEB" = internal global <{ ptr, [24 x i8] }> <{ ptr @"??_7V@@6B@", [24 x i8] c"\01\00\00\00\09\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\00\00\00\00" }>, align 8

@"?element@@3AEBHEB" = dso_local constant ptr getelementptr (i8, ptr @"?$RT1@element@@3AEBHEB", i64 24), align 8

@"?$RT1@of_base@@3AEBHEB" = internal global <{ ptr, [24 x i8] }> <{ ptr @"??_7V@@6B@", [24 x i8] c"\03\00\00\00\09\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00\00\00\00\00" }>, align 8

@"?of_base@@3AEBHEB" = dso_local constant ptr getelementptr (i8, ptr @"?$RT1@of_base@@3AEBHEB", i64 12), align 8

@"?$RT1@base@@3AEBUW@@EB" = internal global <{ ptr, [24 x i8] }> <{ ptr @"??_7V@@6B@", [24 x i8] c"\05\00\00\00\09\00\00\00\06\00\00\00\07\00\00\00\08\00\00\00\00\00\00\00" }>, align 8

@"?base@@3AEBUW@@EB" = dso_local constant ptr getelementptr (i8, ptr @"?$RT1@base@@3AEBUW@@EB", i64 8), align 8

@"?$RT1@moved@@3$$QEBUV@@EB" = internal global <{ ptr, [24 x i8] }> <{ ptr @"??_7V@@6B@", [24 x i8] c"\06\00\00\00\09\00\00\00\07\00\00\00\08\00\00\00\09\00\00\00\00\00\00\00" }>, align 8

@"?moved@@3$$QEBUV@@EB" = dso_local constant ptr @"?$RT1@moved@@3$$QEBUV@@EB", align 8

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0Ended@@QEAA@H@Z"(ptr @"?$RT1@of_ended@@3AEBHEB", i32 3)
  %t1 = call i32 @atexit(ptr @"static.end.0")
  store ptr @"?$RT1@of_ended@@3AEBHEB", ptr @"?of_ended@@3AEBHEB", align 8
  ret void
}

@"?of_ended@@3AEBHEB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  %t0 = call i32 @"?given@@YAHXZ"()
  %t1 = call ptr @"??0V@@QEAA@H@Z"(ptr @"?$RT1@at_run_time@@3AEBHEB", i32 %t0)
  %t2 = getelementptr inbounds i8, ptr @"?$RT1@at_run_time@@3AEBHEB", i64 20
  %t3 = sext i32 0 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  store ptr %t5, ptr @"?at_run_time@@3AEBHEB", align 8
  ret void
}

@"?at_run_time@@3AEBHEB" = dso_local global [8 x i8] zeroinitializer, align 8

@"?$RT1@outside@Holder@@2AEBHEB" = internal global <{ ptr, [24 x i8] }> <{ ptr @"??_7V@@6B@", [24 x i8] c"\08\00\00\00\09\00\00\00\09\00\00\00\0A\00\00\00\0B\00\00\00\00\00\00\00" }>, align 8

@"?outside@Holder@@2AEBHEB" = dso_local constant ptr getelementptr (i8, ptr @"?$RT1@outside@Holder@@2AEBHEB", i64 8), align 8

define dso_local i32 @"?early@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?whole_part@@3AEBHEB", align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr @"?element@@3AEBHEB", align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = add nsw i32 %t1, %t4
  %t6 = load ptr, ptr @"?of_base@@3AEBHEB", align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = mul nsw i32 %t7, 100
  %t9 = add nsw i32 %t5, %t8
  %t10 = load ptr, ptr @"?base@@3AEBUW@@EB", align 8
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 1000
  %t13 = add nsw i32 %t9, %t12
  %t14 = load ptr, ptr @"?moved@@3$$QEBUV@@EB", align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 20
  %t16 = sext i32 0 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = mul nsw i32 %t19, 10000
  %t21 = add nsw i32 %t13, %t20
  ret i32 %t21
}

define dso_local i32 @"?given@@YAHXZ"() {
L0:
  ret i32 4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?seen@@3HB", align 4
  %t1 = add nsw i32 2, 40
  %t2 = add nsw i32 %t1, 900
  %t3 = add nsw i32 %t2, 5000
  %t4 = add nsw i32 %t3, 80000
  %t5 = icmp ne i32 %t0, %t4
  br i1 %t5, label %L1, label %L2
L1:
  ret i32 1
L2:
  %t6 = load ptr, ptr @"?of_ended@@3AEBHEB", align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = icmp ne i32 %t7, 3
  br i1 %t8, label %L4, label %L3
L3:
  %t9 = load ptr, ptr @"?at_run_time@@3AEBHEB", align 8
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp ne i32 %t10, 6
  br label %L4
L4:
  %t12 = phi i1 [ true, %L2 ], [ %t11, %L3 ]
  br i1 %t12, label %L6, label %L5
L5:
  %t13 = load i32, ptr @"?counted@@3HA", align 4
  %t14 = icmp ne i32 %t13, 0
  br label %L6
L6:
  %t15 = phi i1 [ true, %L4 ], [ %t14, %L5 ]
  br i1 %t15, label %L7, label %L8
L7:
  ret i32 2
L8:
  %t16 = load ptr, ptr @"?held@Holder@@2AEBHEB", align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp ne i32 %t17, 9
  br i1 %t18, label %L10, label %L9
L9:
  %t19 = load ptr, ptr @"?outside@Holder@@2AEBHEB", align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = icmp ne i32 %t20, 8
  br label %L10
L10:
  %t22 = phi i1 [ true, %L8 ], [ %t21, %L9 ]
  br i1 %t22, label %L12, label %L11
L11:
  %t23 = load ptr, ptr @"?moved@@3$$QEBUV@@EB", align 8
  %t24 = load ptr, ptr %t23, align 8
  %t25 = getelementptr inbounds ptr, ptr %t24, i64 0
  %t26 = load ptr, ptr %t25, align 8
  %t27 = call i32 %t26(ptr %t23)
  %t28 = icmp ne i32 %t27, 7
  br label %L12
L12:
  %t29 = phi i1 [ true, %L10 ], [ %t28, %L11 ]
  br i1 %t29, label %L13, label %L14
L13:
  ret i32 3
L14:
  %t30 = load atomic i32, ptr @"static.52.0.guard" unordered, align 4
  %t31 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t32 = load i32, ptr %t31, align 4
  %t33 = icmp sgt i32 %t30, %t32
  br i1 %t33, label %L15, label %L17, !prof !{!"branch_weights", i32 1, i32 2000}
L15:
  call void @_Init_thread_header(ptr @"static.52.0.guard")
  %t34 = load atomic i32, ptr @"static.52.0.guard" unordered, align 4
  %t35 = icmp eq i32 %t34, -1
  br i1 %t35, label %L16, label %L17
L16:
  %v52 = getelementptr inbounds i8, ptr @"static.52.0", i64 0
  %t36 = call ptr @"??0V@@QEAA@H@Z"(ptr @"static.52.0.rt1", i32 9)
  %t37 = getelementptr inbounds i8, ptr @"static.52.0.rt1", i64 20
  %t38 = sext i32 1 to i64
  %t39 = mul i64 %t38, 4
  %t40 = getelementptr inbounds i8, ptr %t37, i64 %t39
  store ptr %t40, ptr %v52, align 8
  call void @_Init_thread_footer(ptr @"static.52.0.guard")
  br label %L17
L17:
  %t41 = load ptr, ptr @"static.52.0", align 8
  %t42 = load i32, ptr %t41, align 4
  %t43 = icmp eq i32 %t42, 12
  br i1 %t43, label %L18, label %L19
L18:
  %t44 = load ptr, ptr @"?whole_part@@3AEBHEB", align 8
  %t45 = load i32, ptr %t44, align 4
  %t46 = icmp eq i32 %t45, 2
  br label %L19
L19:
  %t47 = phi i1 [ false, %L17 ], [ %t46, %L18 ]
  br i1 %t47, label %L20, label %L21
L20:
  br label %L22
L21:
  br label %L22
L22:
  %t48 = phi i32 [ 0, %L20 ], [ 4, %L21 ]
  ret i32 %t48
}

define internal void @"static.end.0"() {
L0:
  call void @"??1Ended@@QEAA@XZ"(ptr @"?$RT1@of_ended@@3AEBHEB")
  ret void
}

define linkonce_odr dso_local ptr @"??0Ended@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v26, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v26, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Ended@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v19 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v19, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  %t2 = load i32, ptr %v19, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 9, ptr %t3, align 4
  store ptr @"??_7V@@6B@", ptr %t0, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 16
  %t6 = load i32, ptr %v19, align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr %t5, align 4
  %t8 = getelementptr inbounds i8, ptr %t4, i64 20
  call void @llvm.memset.p0.i64(ptr align 4 %t8, i8 0, i64 8, i1 false)
  %t9 = load i32, ptr %v19, align 4
  %t10 = add nsw i32 %t9, 2
  store i32 %t10, ptr %t8, align 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 4
  %t12 = load i32, ptr %v19, align 4
  %t13 = add nsw i32 %t12, 3
  store i32 %t13, ptr %t11, align 4
  %t14 = load ptr, ptr %this.addr, align 8
  ret ptr %t14
}

$"??0V@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Ended@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?counted@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?counted@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Ended@@QEAA@XZ" = comdat any

@"??_7V@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?f@V@@UEBAHXZ"], comdat, align 8

$"??_7V@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?f@V@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 16
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?f@V@@UEBAHXZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"?$RT1@of_ended@@3AEBHEB" = internal global [4 x i8] zeroinitializer, align 4

@"?$RT1@at_run_time@@3AEBHEB" = internal global [32 x i8] zeroinitializer, align 8

$"?$RT1@held@Holder@@2AEBHEB" = comdat any

@"?$RT1@held@Holder@@2AEBHEB" = linkonce_odr dso_local global <{ ptr, [24 x i8] }> <{ ptr @"??_7V@@6B@", [24 x i8] c"\07\00\00\00\09\00\00\00\08\00\00\00\09\00\00\00\0A\00\00\00\00\00\00\00" }>, comdat, align 8

$"?held@Holder@@2AEBHEB" = comdat any

@"?held@Holder@@2AEBHEB" = linkonce_odr dso_local constant ptr getelementptr (i8, ptr @"?$RT1@held@Holder@@2AEBHEB", i64 20), comdat, align 8

@"static.52.0" = internal global ptr null, align 8

@"static.52.0.guard" = internal global i32 0, align 4

@"static.52.0.rt1" = internal global [32 x i8] zeroinitializer, align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

