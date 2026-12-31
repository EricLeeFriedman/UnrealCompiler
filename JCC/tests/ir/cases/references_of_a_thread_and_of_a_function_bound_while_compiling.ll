target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3PAHA" = dso_local global [4 x i32] [i32 1, i32 2, i32 3, i32 4], align 16

@"?d@@3UD@@A" = dso_local global [8 x i8] zeroinitializer, align 4

@"?a@@3AEAHEA" = dso_local thread_local constant ptr getelementptr (i8, ptr @"?g@@3PAHA", i64 4), align 8

@"?b@@3AEAHEA" = dso_local thread_local constant ptr getelementptr inbounds (i8, ptr @"?g@@3PAHA", i64 8), align 8

@"?c@@3AEAUC@@EA" = dso_local thread_local constant ptr getelementptr (i8, ptr @"?d@@3UD@@A", i64 4), align 8

@"?s@@3AEAHEA" = internal thread_local constant ptr getelementptr inbounds (i8, ptr @"?g@@3PAHA", i64 12), align 8

$"?in@@3AEAHEA" = comdat any

@"?in@@3AEAHEA" = linkonce_odr dso_local thread_local constant ptr getelementptr inbounds (i8, ptr @"?g@@3PAHA", i64 8), comdat, align 8

@"?own@@3HA" = dso_local thread_local global i32 6, align 4

define dso_local i32 @"?f@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.44.2.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.44.2.guard")
  %t4 = load atomic i32, ptr @"static.44.2.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v44 = getelementptr inbounds i8, ptr @"static.44.2", i64 0
  %t6 = call ptr @"?at_run_time@@YAAEAHH@Z"(i32 2)
  store ptr %t6, ptr %v44, align 8
  call void @_Init_thread_footer(ptr @"static.44.2.guard")
  br label %L3
L3:
  %t7 = call ptr @llvm.threadlocal.address.p0(ptr @"static.45.3")
  %t8 = call ptr @llvm.threadlocal.address.p0(ptr @"static.46.4")
  %t9 = call ptr @llvm.threadlocal.address.p0(ptr @"static.47.5")
  %t10 = call ptr @llvm.threadlocal.address.p0(ptr @"static.47.5.thread")
  %t11 = load i32, ptr %t10, align 4
  %t12 = and i32 %t11, 1
  %t13 = icmp eq i32 %t12, 0
  br i1 %t13, label %L4, label %L5
L4:
  %t14 = or i32 %t11, 1
  store i32 %t14, ptr %t10, align 4
  %v47 = getelementptr inbounds i8, ptr %t9, i64 0
  %t15 = call ptr @"?at_run_time@@YAAEAHH@Z"(i32 1)
  store ptr %t15, ptr %v47, align 8
  br label %L5
L5:
  %t16 = call ptr @llvm.threadlocal.address.p0(ptr @"static.48.6")
  %t17 = call ptr @llvm.threadlocal.address.p0(ptr @"static.47.5.thread")
  %t18 = load i32, ptr %t17, align 4
  %t19 = and i32 %t18, 2
  %t20 = icmp eq i32 %t19, 0
  br i1 %t20, label %L6, label %L7
L6:
  %t21 = or i32 %t18, 2
  store i32 %t21, ptr %t17, align 4
  %v48 = getelementptr inbounds i8, ptr %t16, i64 0
  store ptr @"?own@@3HA", ptr %v48, align 8
  br label %L7
L7:
  %t22 = call ptr @llvm.threadlocal.address.p0(ptr @"static.46.4")
  %t23 = load ptr, ptr %t22, align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = add nsw i32 %t24, 1
  store i32 %t25, ptr %t23, align 4
  %t26 = call ptr @llvm.threadlocal.address.p0(ptr @"static.45.3")
  %t27 = load ptr, ptr %t26, align 8
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t28, 1
  store i32 %t29, ptr %t27, align 4
  %t30 = call ptr @llvm.threadlocal.address.p0(ptr @"static.48.6")
  %t31 = load ptr, ptr %t30, align 8
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t32, 1
  store i32 %t33, ptr %t31, align 4
  %t34 = load ptr, ptr @"static.43.1", align 8
  %t35 = load i32, ptr %t34, align 4
  %t36 = add nsw i32 %t35, 1
  store i32 %t36, ptr %t34, align 4
  %t37 = load ptr, ptr @"static.42.0", align 8
  %t38 = load i32, ptr %t37, align 4
  %t39 = mul nsw i32 %t38, 10000
  %t40 = load ptr, ptr @"static.44.2", align 8
  %t41 = load i32, ptr %t40, align 4
  %t42 = mul nsw i32 %t41, 1000
  %t43 = add nsw i32 %t39, %t42
  %t44 = call ptr @llvm.threadlocal.address.p0(ptr @"static.45.3")
  %t45 = load ptr, ptr %t44, align 8
  %t46 = load i32, ptr %t45, align 4
  %t47 = mul nsw i32 %t46, 100
  %t48 = add nsw i32 %t43, %t47
  %t49 = call ptr @llvm.threadlocal.address.p0(ptr @"static.47.5")
  %t50 = load ptr, ptr %t49, align 8
  %t51 = load i32, ptr %t50, align 4
  %t52 = add nsw i32 %t48, %t51
  ret i32 %t52
}

define dso_local ptr @"?at_run_time@@YAAEAHH@Z"(i32 %a0) {
L0:
  %v49 = alloca i32, align 4
  store i32 %a0, ptr %v49, align 4
  %t0 = load i32, ptr %v49, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr @"?g@@3PAHA", i64 %t2
  ret ptr %t3
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v52 = alloca i32, align 4
  %v53 = alloca i32, align 4
  %t0 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 4
  store i32 9, ptr %t0, align 4
  %t1 = load ptr, ptr @"?a@@3AEAHEA", align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = load ptr, ptr @"?b@@3AEAHEA", align 8
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 2
  %t6 = add nsw i32 %t2, %t5
  %t7 = load ptr, ptr @"?c@@3AEAUC@@EA", align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = mul nsw i32 %t8, 3
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr @"?s@@3AEAHEA", align 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = mul nsw i32 %t12, 7
  %t14 = add nsw i32 %t10, %t13
  %t15 = load ptr, ptr @"?r@?$X@H@@2AEAHEA", align 8
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 11
  %t18 = add nsw i32 %t14, %t17
  %t19 = load ptr, ptr @"?in@@3AEAHEA", align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 %t20, 13
  %t22 = add nsw i32 %t18, %t21
  %t23 = load ptr, ptr @"?q@Y@@2AEBHEB", align 8
  %t24 = load i32, ptr %t23, align 4
  %t25 = mul nsw i32 %t24, 17
  %t26 = add nsw i32 %t22, %t25
  store i32 %t26, ptr %v52, align 4
  %t27 = call i32 @"?f@@YAHXZ"()
  store i32 %t27, ptr %v53, align 4
  %t28 = call i32 @"?f@@YAHXZ"()
  store i32 %t28, ptr %v53, align 4
  %t29 = load i32, ptr %v52, align 4
  %t30 = mul nsw i32 %t29, 100000
  %t31 = load i32, ptr %v53, align 4
  %t32 = add nsw i32 %t30, %t31
  %t33 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 4
  %t34 = load i32, ptr %t33, align 4
  %t35 = mul nsw i32 %t34, 7
  %t36 = add nsw i32 %t32, %t35
  %t37 = load i32, ptr @"?own@@3HA", align 4
  %t38 = add nsw i32 %t36, %t37
  ret i32 %t38
}

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.42.0" = internal constant ptr getelementptr inbounds (i8, ptr @"?g@@3PAHA", i64 4), align 8

@"static.43.1" = internal constant ptr getelementptr inbounds (i8, ptr @"?d@@3UD@@A", i64 4), align 8

@"static.44.2" = internal global ptr null, align 8

@"static.44.2.guard" = internal global i32 0, align 4

@"static.45.3" = internal thread_local constant ptr getelementptr inbounds (i8, ptr @"?g@@3PAHA", i64 8), align 8

@"static.46.4" = internal thread_local constant ptr getelementptr inbounds (i8, ptr @"?d@@3UD@@A", i64 4), align 8

@"static.47.5" = internal thread_local global ptr null, align 8

@"static.47.5.thread" = internal thread_local global i32 0, align 4

@"static.48.6" = internal thread_local global ptr null, align 8

$"?r@?$X@H@@2AEAHEA" = comdat any

@"?r@?$X@H@@2AEAHEA" = linkonce_odr dso_local thread_local constant ptr getelementptr inbounds (i8, ptr @"?g@@3PAHA", i64 4), comdat, align 8

$"?q@Y@@2AEBHEB" = comdat any

@"?q@Y@@2AEBHEB" = linkonce_odr dso_local thread_local constant ptr getelementptr inbounds (i8, ptr @"?g@@3PAHA", i64 12), comdat, align 8

