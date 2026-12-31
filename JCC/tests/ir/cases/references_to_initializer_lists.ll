target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0S@@QEAA@H@Z"(ptr @"?$RT2@g@@3$$QEAU?$initializer_list@US@@@std@@EA", i32 1)
  %t1 = getelementptr inbounds i8, ptr @"?$RT2@g@@3$$QEAU?$initializer_list@US@@@std@@EA", i64 4
  %t2 = call ptr @"??0S@@QEAA@H@Z"(ptr %t1, i32 2)
  %t3 = call i32 @atexit(ptr @"static.end.0")
  store ptr @"?$RT2@g@@3$$QEAU?$initializer_list@US@@@std@@EA", ptr @"?$RT1@g@@3$$QEAU?$initializer_list@US@@@std@@EA", align 8
  %t4 = getelementptr inbounds i8, ptr @"?$RT1@g@@3$$QEAU?$initializer_list@US@@@std@@EA", i64 8
  store i64 2, ptr %t4, align 8
  store ptr @"?$RT1@g@@3$$QEAU?$initializer_list@US@@@std@@EA", ptr @"?g@@3$$QEAU?$initializer_list@US@@@std@@EA", align 8
  ret void
}

@"?$RT1@g@@3$$QEAU?$initializer_list@US@@@std@@EA" = internal global [16 x i8] zeroinitializer, align 8

@"?g@@3$$QEAU?$initializer_list@US@@@std@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?$RT1@h@@3AEBU?$initializer_list@H@std@@EB" = internal global <{ ptr, [8 x i8] }> <{ ptr @"?$RT2@h@@3AEBU?$initializer_list@H@std@@EB", [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

@"?h@@3AEBU?$initializer_list@H@std@@EB" = dso_local constant ptr @"?$RT1@h@@3AEBU?$initializer_list@H@std@@EB", align 8

@"?$RT1@i@@3$$QEAU?$initializer_list@N@std@@EA" = internal global <{ ptr, [8 x i8] }> <{ ptr @"?$RT2@i@@3$$QEAU?$initializer_list@N@std@@EA", [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8

@"?i@@3$$QEAU?$initializer_list@N@std@@EA" = internal constant ptr @"?$RT1@i@@3$$QEAU?$initializer_list@N@std@@EA", align 8

define internal i32 @"lambda.0"(ptr %closure) {
L0:
  %v43 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  %r0 = load ptr, ptr %c0, align 8
  store ptr %r0, ptr %v43, align 8
  %t0 = load ptr, ptr %v43, align 8
  %t1 = call ptr @"?begin@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ"(ptr %t0)
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr @"static.49.0", align 8
  %t4 = call ptr @"?begin@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ"(ptr %t3)
  %t5 = load i32, ptr %t4, align 4
  %t6 = add nsw i32 %t2, %t5
  ret i32 %t6
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [8 x i8], align 8
  %m10 = alloca [8 x i8], align 8
  %v43 = alloca ptr, align 8
  %v44 = alloca i32, align 4
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %v48 = alloca double, align 8
  %v50 = alloca [8 x i8], align 8
  %t0 = call ptr @"??0S@@QEAA@H@Z"(ptr %m1, i32 3)
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = call ptr @"??0S@@QEAA@H@Z"(ptr %t1, i32 4)
  store ptr %m1, ptr %m0, align 8
  %t3 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 2, ptr %t3, align 8
  store ptr %m0, ptr %v43, align 8
  %t4 = call i32 (ptr, ...) @"printf"(ptr @.str.0)
  store i32 0, ptr %v44, align 4
  %t5 = load ptr, ptr %v43, align 8
  %t6 = call ptr @"?begin@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ"(ptr %t5)
  store ptr %t6, ptr %m2, align 8
  %t7 = call ptr @"?end@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ"(ptr %t5)
  store ptr %t7, ptr %m3, align 8
  br label %L1
L1:
  %t8 = load ptr, ptr %m2, align 8
  %t9 = load ptr, ptr %m3, align 8
  %t10 = icmp ne ptr %t8, %t9
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load ptr, ptr %m2, align 8
  store ptr %t11, ptr %v45, align 8
  %t12 = load ptr, ptr %v45, align 8
  %t13 = load i32, ptr %t12, align 4
  %t14 = load i32, ptr %v44, align 4
  %t15 = add nsw i32 %t14, %t13
  store i32 %t15, ptr %v44, align 4
  br label %L3
L3:
  %t16 = load ptr, ptr %m2, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  store ptr %t17, ptr %m2, align 8
  br label %L1
L4:
  %t18 = load ptr, ptr @"?g@@3$$QEAU?$initializer_list@US@@@std@@EA", align 8
  %t19 = call ptr @"?begin@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ"(ptr %t18)
  store ptr %t19, ptr %m4, align 8
  %t20 = call ptr @"?end@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ"(ptr %t18)
  store ptr %t20, ptr %m5, align 8
  br label %L5
L5:
  %t21 = load ptr, ptr %m4, align 8
  %t22 = load ptr, ptr %m5, align 8
  %t23 = icmp ne ptr %t21, %t22
  br i1 %t23, label %L6, label %L8
L6:
  %t24 = load ptr, ptr %m4, align 8
  store ptr %t24, ptr %v46, align 8
  %t25 = load ptr, ptr %v46, align 8
  %t26 = load i32, ptr %t25, align 4
  %t27 = load i32, ptr %v44, align 4
  %t28 = add nsw i32 %t27, %t26
  store i32 %t28, ptr %v44, align 4
  br label %L7
L7:
  %t29 = load ptr, ptr %m4, align 8
  %t30 = getelementptr inbounds i8, ptr %t29, i64 4
  store ptr %t30, ptr %m4, align 8
  br label %L5
L8:
  %t31 = load ptr, ptr @"?h@@3AEBU?$initializer_list@H@std@@EB", align 8
  %t32 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t31)
  store ptr %t32, ptr %m6, align 8
  %t33 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t31)
  store ptr %t33, ptr %m7, align 8
  br label %L9
L9:
  %t34 = load ptr, ptr %m6, align 8
  %t35 = load ptr, ptr %m7, align 8
  %t36 = icmp ne ptr %t34, %t35
  br i1 %t36, label %L10, label %L12
L10:
  %t37 = load ptr, ptr %m6, align 8
  %t38 = load i32, ptr %t37, align 4
  store i32 %t38, ptr %v47, align 4
  %t39 = load i32, ptr %v47, align 4
  %t40 = load i32, ptr %v44, align 4
  %t41 = add nsw i32 %t40, %t39
  store i32 %t41, ptr %v44, align 4
  br label %L11
L11:
  %t42 = load ptr, ptr %m6, align 8
  %t43 = getelementptr inbounds i8, ptr %t42, i64 4
  store ptr %t43, ptr %m6, align 8
  br label %L9
L12:
  %t44 = load ptr, ptr @"?i@@3$$QEAU?$initializer_list@N@std@@EA", align 8
  %t45 = call ptr @"?begin@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %t44)
  store ptr %t45, ptr %m8, align 8
  %t46 = call ptr @"?end@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %t44)
  store ptr %t46, ptr %m9, align 8
  br label %L13
L13:
  %t47 = load ptr, ptr %m8, align 8
  %t48 = load ptr, ptr %m9, align 8
  %t49 = icmp ne ptr %t47, %t48
  br i1 %t49, label %L14, label %L16
L14:
  %t50 = load ptr, ptr %m8, align 8
  %t51 = load double, ptr %t50, align 8
  store double %t51, ptr %v48, align 8
  %t52 = load double, ptr %v48, align 8
  %t53 = sitofp i32 2 to double
  %t54 = fmul double %t52, %t53
  %t55 = fptosi double %t54 to i32
  %t56 = load i32, ptr %v44, align 4
  %t57 = add nsw i32 %t56, %t55
  store i32 %t57, ptr %v44, align 4
  br label %L15
L15:
  %t58 = load ptr, ptr %m8, align 8
  %t59 = getelementptr inbounds i8, ptr %t58, i64 8
  store ptr %t59, ptr %m8, align 8
  br label %L13
L16:
  %t60 = call i32 @"??$sum@H@@YAHH@Z"(i32 5)
  %t61 = load i32, ptr %v44, align 4
  %t62 = call i32 (ptr, ...) @"printf"(ptr @.str.1, i32 %t61, i32 %t60)
  %t63 = load atomic i32, ptr @"static.49.0.guard" unordered, align 4
  %t64 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t65 = load i32, ptr %t64, align 4
  %t66 = icmp sgt i32 %t63, %t65
  br i1 %t66, label %L17, label %L19, !prof !{!"branch_weights", i32 1, i32 2000}
L17:
  call void @_Init_thread_header(ptr @"static.49.0.guard")
  %t67 = load atomic i32, ptr @"static.49.0.guard" unordered, align 4
  %t68 = icmp eq i32 %t67, -1
  br i1 %t68, label %L18, label %L19
L18:
  %v49 = getelementptr inbounds i8, ptr @"static.49.0", i64 0
  %t69 = call ptr @"??0S@@QEAA@H@Z"(ptr @"static.49.0.rt2", i32 7)
  %t70 = call i32 @atexit(ptr @"static.end.1")
  store ptr @"static.49.0.rt2", ptr @"static.49.0.rt1", align 8
  %t71 = getelementptr inbounds i8, ptr @"static.49.0.rt1", i64 8
  store i64 1, ptr %t71, align 8
  store ptr @"static.49.0.rt1", ptr %v49, align 8
  call void @_Init_thread_footer(ptr @"static.49.0.guard")
  br label %L19
L19:
  %t72 = load ptr, ptr %v43, align 8
  store ptr %t72, ptr %m10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v50, ptr align 8 %m10, i64 8, i1 false)
  %t73 = call i32 @"lambda.0"(ptr %v50)
  %t74 = call i32 (ptr, ...) @"printf"(ptr @.str.2, i32 %t73)
  call void @"??1S@@QEAA@XZ"(ptr %t1)
  call void @"??1S@@QEAA@XZ"(ptr %m1)
  ret i32 0
}

define internal void @"static.end.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?$RT2@g@@3$$QEAU?$initializer_list@US@@@std@@EA", i64 4
  call void @"??1S@@QEAA@XZ"(ptr %t0)
  call void @"??1S@@QEAA@XZ"(ptr @"?$RT2@g@@3$$QEAU?$initializer_list@US@@@std@@EA")
  ret void
}

define internal void @"static.end.1"() {
L0:
  call void @"??1S@@QEAA@XZ"(ptr @"static.49.0.rt2")
  ret void
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v25, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0S@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@US@@@std@@QEBAPEBUS@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@H@std@@QEBAPEBHXZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@N@std@@QEBAPEBNXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = mul i64 %t4, 8
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  ret ptr %t6
}

$"?end@?$initializer_list@N@std@@QEBAPEBNXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sum@H@@YAHH@Z"(i32 %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [8 x i8], align 8
  %m6 = alloca [8 x i8], align 8
  %m7 = alloca [8 x i8], align 8
  %v34 = alloca i32, align 4
  %v37 = alloca i32, align 4
  %v38 = alloca ptr, align 8
  %v39 = alloca ptr, align 8
  %v40 = alloca ptr, align 8
  %v41 = alloca i32, align 4
  store i32 %a0, ptr %v34, align 4
  store i32 0, ptr %v37, align 4
  %t0 = load i32, ptr %v34, align 4
  store i32 %t0, ptr %m1, align 4
  %t1 = getelementptr inbounds i8, ptr %m1, i64 4
  %t2 = load i32, ptr %v34, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %m1, i64 8
  %t4 = load i32, ptr %v34, align 4
  store i32 %t4, ptr %t3, align 4
  store ptr %m1, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store i64 3, ptr %t5, align 8
  store ptr %m0, ptr %v38, align 8
  store i32 1, ptr %m3, align 4
  store ptr %m3, ptr %m2, align 8
  %t6 = getelementptr inbounds i8, ptr %m2, i64 8
  store i64 1, ptr %t6, align 8
  store ptr %m2, ptr %v39, align 8
  %t7 = load ptr, ptr %v38, align 8
  %t8 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t7)
  store ptr %t8, ptr %m4, align 8
  %t9 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t7)
  store ptr %t9, ptr %m5, align 8
  br label %L1
L1:
  %t10 = load ptr, ptr %m4, align 8
  %t11 = load ptr, ptr %m5, align 8
  %t12 = icmp ne ptr %t10, %t11
  br i1 %t12, label %L2, label %L4
L2:
  %t13 = load ptr, ptr %m4, align 8
  store ptr %t13, ptr %v40, align 8
  %t14 = load ptr, ptr %v40, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = load i32, ptr %v37, align 4
  %t17 = add nsw i32 %t16, %t15
  store i32 %t17, ptr %v37, align 4
  br label %L3
L3:
  %t18 = load ptr, ptr %m4, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 4
  store ptr %t19, ptr %m4, align 8
  br label %L1
L4:
  %t20 = load ptr, ptr %v39, align 8
  %t21 = call ptr @"?begin@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t20)
  store ptr %t21, ptr %m6, align 8
  %t22 = call ptr @"?end@?$initializer_list@H@std@@QEBAPEBHXZ"(ptr %t20)
  store ptr %t22, ptr %m7, align 8
  br label %L5
L5:
  %t23 = load ptr, ptr %m6, align 8
  %t24 = load ptr, ptr %m7, align 8
  %t25 = icmp ne ptr %t23, %t24
  br i1 %t25, label %L6, label %L8
L6:
  %t26 = load ptr, ptr %m6, align 8
  %t27 = load i32, ptr %t26, align 4
  store i32 %t27, ptr %v41, align 4
  %t28 = load i32, ptr %v41, align 4
  %t29 = load i32, ptr %v37, align 4
  %t30 = add nsw i32 %t29, %t28
  store i32 %t30, ptr %v37, align 4
  br label %L7
L7:
  %t31 = load ptr, ptr %m6, align 8
  %t32 = getelementptr inbounds i8, ptr %t31, i64 4
  store ptr %t32, ptr %m6, align 8
  br label %L5
L8:
  %t33 = load i32, ptr %v37, align 4
  ret i32 %t33
}

$"??$sum@H@@YAHH@Z" = comdat any

define linkonce_odr dso_local void @"??1S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = call i32 (ptr, ...) @"printf"(ptr @.str.3, i32 %t1)
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@@QEAA@XZ" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [4 x i8] c"in \00", align 1

@.str.1 = private unnamed_addr constant [7 x i8] c"%d %d \00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.3 = private unnamed_addr constant [5 x i8] c"~%d \00", align 1

@"?$RT2@g@@3$$QEAU?$initializer_list@US@@@std@@EA" = internal global [8 x i8] zeroinitializer, align 4

@"?$RT2@h@@3AEBU?$initializer_list@H@std@@EB" = internal global [12 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00", align 4

@"?$RT2@i@@3$$QEAU?$initializer_list@N@std@@EA" = internal global [8 x i8] c"\00\00\00\00\00\00\12@", align 8

@"static.49.0" = internal global ptr null, align 8

@"static.49.0.guard" = internal global i32 0, align 4

@"static.49.0.rt1" = internal global [16 x i8] zeroinitializer, align 8

@"static.49.0.rt2" = internal global [4 x i8] zeroinitializer, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare dso_local i32 @"printf"(ptr, ...)

