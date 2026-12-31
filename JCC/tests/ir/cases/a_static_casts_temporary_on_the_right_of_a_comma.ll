target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?x@@3HA" = dso_local global i32 7, align 4

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = load i32, ptr @"?x@@3HA", align 4
  %t1 = sitofp i32 %t0 to float
  store float %t1, ptr %m0, align 4
  %t2 = load float, ptr %m0, align 4
  store float %t2, ptr @"?$RT1@gf@@3AEBMEB", align 4
  store ptr @"?$RT1@gf@@3AEBMEB", ptr @"?gf@@3AEBMEB", align 8
  ret void
}

@"?$RT1@gf@@3AEBMEB" = internal global [4 x i8] zeroinitializer, align 4

@"?gf@@3AEBMEB" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = load i32, ptr @"?x@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?x@@3HA", align 4
  %t2 = load i32, ptr @"?x@@3HA", align 4
  %t3 = sext i32 %t2 to i64
  store i64 %t3, ptr %m0, align 8
  %t4 = load i64, ptr %m0, align 8
  store i64 %t4, ptr @"?$RT1@gm@@3$$QEA_JEA", align 8
  store ptr @"?$RT1@gm@@3$$QEA_JEA", ptr @"?gm@@3$$QEA_JEA", align 8
  ret void
}

@"?$RT1@gm@@3$$QEA_JEA" = internal global [8 x i8] zeroinitializer, align 8

@"?gm@@3$$QEA_JEA" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local i32 @"?local@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.15.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.15.0.guard")
  %t4 = load atomic i32, ptr @"static.15.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v15 = getelementptr inbounds i8, ptr @"static.15.0", i64 0
  %t6 = load i32, ptr @"?x@@3HA", align 4
  %t7 = sitofp i32 %t6 to float
  store float %t7, ptr @"static.15.0.rt1", align 4
  store ptr @"static.15.0.rt1", ptr %v15, align 8
  call void @_Init_thread_footer(ptr @"static.15.0.guard")
  br label %L3
L3:
  %t8 = load ptr, ptr @"static.15.0", align 8
  %t9 = load float, ptr %t8, align 4
  %t10 = fptosi float %t9 to i32
  ret i32 %t10
}

define dso_local i32 @"?clobber@@YAHH@Z"(i32 %a0) {
L0:
  %v16 = alloca i32, align 4
  %v18 = alloca [64 x i32], align 4
  %v19 = alloca i32, align 4
  store i32 %a0, ptr %v16, align 4
  store i32 0, ptr %v19, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v19, align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v16, align 4
  %t3 = load i32, ptr %v19, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v18, i64 %t5
  store atomic volatile i32 %t2, ptr %t6 release, align 4
  br label %L3
L3:
  %t7 = load i32, ptr %v19, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v19, align 4
  br label %L1
L4:
  %t9 = sext i32 3 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v18, i64 %t10
  %t12 = load atomic volatile i32, ptr %t11 acquire, align 4
  ret i32 %t12
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [8 x i8], align 8
  %v21 = alloca i32, align 4
  %v22 = alloca ptr, align 8
  %v23 = alloca ptr, align 8
  store i32 5, ptr %v21, align 4
  %t0 = load i32, ptr %v21, align 4
  %t1 = sitofp i32 %t0 to float
  store float %t1, ptr %m0, align 4
  store ptr %m0, ptr %v22, align 8
  %t2 = load i32, ptr %v21, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v21, align 4
  %t4 = load i32, ptr %v21, align 4
  %t5 = sext i32 %t4 to i64
  store i64 %t5, ptr %m1, align 8
  store ptr %m1, ptr %v23, align 8
  %t6 = call i32 @"?local@@YAHXZ"()
  store i32 100, ptr @"?x@@3HA", align 4
  %t7 = call i32 @"?clobber@@YAHH@Z"(i32 9)
  %t8 = load ptr, ptr %v22, align 8
  %t9 = load float, ptr %t8, align 4
  %t10 = sitofp i32 1000 to float
  %t11 = fmul float %t9, %t10
  %t12 = load ptr, ptr %v23, align 8
  %t13 = load i64, ptr %t12, align 8
  %t14 = sext i32 100 to i64
  %t15 = mul nsw i64 %t13, %t14
  %t16 = sitofp i64 %t15 to float
  %t17 = fadd float %t11, %t16
  %t18 = load ptr, ptr @"?gf@@3AEBMEB", align 8
  %t19 = load float, ptr %t18, align 4
  %t20 = fadd float %t17, %t19
  %t21 = load ptr, ptr @"?gm@@3$$QEA_JEA", align 8
  %t22 = load i64, ptr %t21, align 8
  %t23 = sext i32 10 to i64
  %t24 = mul nsw i64 %t22, %t23
  %t25 = sitofp i64 %t24 to float
  %t26 = fadd float %t20, %t25
  %t27 = call i32 @"?local@@YAHXZ"()
  %t28 = sitofp i32 %t27 to float
  %t29 = fadd float %t26, %t28
  %t30 = fptosi float %t29 to i32
  ret i32 %t30
}

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.15.0" = internal global ptr null, align 8

@"static.15.0.guard" = internal global i32 0, align 4

@"static.15.0.rt1" = internal global [4 x i8] zeroinitializer, align 4

