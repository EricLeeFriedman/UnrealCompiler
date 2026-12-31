target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?x@lasting@@3HA" = dso_local global i32 7, align 4

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?ga@lasting@@3UA@1@A", i8 0, i64 16, i1 false)
  %t0 = load i32, ptr @"?x@lasting@@3HA", align 4
  %t1 = sext i32 %t0 to i64
  store i64 %t1, ptr @"?$RT1@ga@lasting@@3UA@1@A", align 8
  store ptr @"?$RT1@ga@lasting@@3UA@1@A", ptr @"?ga@lasting@@3UA@1@A", align 8
  %t2 = getelementptr inbounds i8, ptr @"?ga@lasting@@3UA@1@A", i64 8
  store i32 1, ptr %t2, align 4
  ret void
}

@"?ga@lasting@@3UA@1@A" = dso_local global [16 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = load i32, ptr @"?x@lasting@@3HA", align 4
  %t1 = sext i32 %t0 to i64
  store i64 %t1, ptr %m0, align 8
  %t2 = load i64, ptr %m0, align 8
  store i64 %t2, ptr @"?$RT1@gm@lasting@@3$$QEA_JEA", align 8
  store ptr @"?$RT1@gm@lasting@@3$$QEA_JEA", ptr @"?gm@lasting@@3$$QEA_JEA", align 8
  ret void
}

@"?$RT1@gm@lasting@@3$$QEA_JEA" = internal global [8 x i8] zeroinitializer, align 8

@"?gm@lasting@@3$$QEA_JEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %t0 = load i32, ptr @"?x@lasting@@3HA", align 4
  %t1 = sitofp i32 %t0 to float
  store float %t1, ptr %m0, align 4
  %t2 = load float, ptr %m0, align 4
  store float %t2, ptr @"?$RT1@gf@lasting@@3AEBMEB", align 4
  store ptr @"?$RT1@gf@lasting@@3AEBMEB", ptr @"?gf@lasting@@3AEBMEB", align 8
  ret void
}

@"?$RT1@gf@lasting@@3AEBMEB" = internal global [4 x i8] zeroinitializer, align 4

@"?gf@lasting@@3AEBMEB" = dso_local global [8 x i8] zeroinitializer, align 8

define dso_local void @"?take@@YAXAEBIPEAI@Z"(ptr %a0, ptr %a1) {
L0:
  %v11 = alloca ptr, align 8
  %v12 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  store ptr %a1, ptr %v12, align 8
  %t0 = load ptr, ptr %v11, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v12, align 8
  store i32 %t1, ptr %t2, align 4
  ret void
}

define dso_local i32 @"?local@lasting@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.24.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.24.0.guard")
  %t4 = load atomic i32, ptr @"static.24.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v24 = getelementptr inbounds i8, ptr @"static.24.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 8 %v24, i8 0, i64 16, i1 false)
  %t6 = load i32, ptr @"?x@lasting@@3HA", align 4
  %t7 = sext i32 %t6 to i64
  store i64 %t7, ptr @"static.24.0.rt1", align 8
  store ptr @"static.24.0.rt1", ptr %v24, align 8
  %t8 = getelementptr inbounds i8, ptr %v24, i64 8
  store i32 2, ptr %t8, align 4
  call void @_Init_thread_footer(ptr @"static.24.0.guard")
  br label %L3
L3:
  %t9 = load ptr, ptr @"static.24.0", align 8
  %t10 = load i64, ptr %t9, align 8
  %t11 = getelementptr inbounds i8, ptr @"static.24.0", i64 8
  %t12 = load i32, ptr %t11, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = add nsw i64 %t10, %t13
  %t15 = trunc i64 %t14 to i32
  ret i32 %t15
}

define dso_local i32 @"?agg@lasting@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v26 = alloca [16 x i8], align 8
  %v27 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v26, i8 0, i64 16, i1 false)
  %t0 = load i32, ptr @"?x@lasting@@3HA", align 4
  %t1 = sext i32 %t0 to i64
  store i64 %t1, ptr %m0, align 8
  store ptr %m0, ptr %v26, align 8
  %t2 = getelementptr inbounds i8, ptr %v26, i64 8
  store i32 3, ptr %t2, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v27, i8 0, i64 16, i1 false)
  %t3 = load i32, ptr @"?x@lasting@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  %t5 = sext i32 %t4 to i64
  store i64 %t5, ptr %m1, align 8
  store ptr %m1, ptr %v27, align 8
  %t6 = getelementptr inbounds i8, ptr %v27, i64 8
  store i32 3, ptr %t6, align 4
  %t7 = load ptr, ptr %v26, align 8
  %t8 = load i64, ptr %t7, align 8
  %t9 = sext i32 100 to i64
  %t10 = mul nsw i64 %t8, %t9
  %t11 = load ptr, ptr %v27, align 8
  %t12 = load i64, ptr %t11, align 8
  %t13 = add nsw i64 %t10, %t12
  %t14 = trunc i64 %t13 to i32
  ret i32 %t14
}

define dso_local i32 @"?cond@lasting@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %v28 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v28, align 1
  %t1 = load atomic i32, ptr @"static.30.1.guard" unordered, align 4
  %t2 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp sgt i32 %t1, %t3
  br i1 %t4, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.30.1.guard")
  %t5 = load atomic i32, ptr @"static.30.1.guard" unordered, align 4
  %t6 = icmp eq i32 %t5, -1
  br i1 %t6, label %L2, label %L3
L2:
  %v30 = getelementptr inbounds i8, ptr @"static.30.1", i64 0
  %t7 = load i8, ptr %v28, align 1
  %t8 = trunc i8 %t7 to i1
  br i1 %t8, label %L4, label %L5
L4:
  %t9 = load i32, ptr @"?x@lasting@@3HA", align 4
  %t10 = sext i32 %t9 to i64
  store i64 %t10, ptr @"static.30.1.rt1", align 8
  br label %L6
L5:
  %t11 = load i32, ptr @"?x@lasting@@3HA", align 4
  %t12 = sext i32 %t11 to i64
  store i64 %t12, ptr @"static.30.1.rt2", align 8
  br label %L6
L6:
  %t13 = phi ptr [ @"static.30.1.rt1", %L4 ], [ @"static.30.1.rt2", %L5 ]
  store ptr %t13, ptr %v30, align 8
  call void @_Init_thread_footer(ptr @"static.30.1.guard")
  br label %L3
L3:
  %t14 = load ptr, ptr @"static.30.1", align 8
  %t15 = load i64, ptr %t14, align 8
  %t16 = trunc i64 %t15 to i32
  ret i32 %t16
}

define dso_local i32 @"?clobber@lasting@@YAHH@Z"(i32 %a0) {
L0:
  %v31 = alloca i32, align 4
  %v33 = alloca [64 x i32], align 4
  %v34 = alloca i32, align 4
  store i32 %a0, ptr %v31, align 4
  store i32 0, ptr %v34, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v34, align 4
  %t1 = icmp slt i32 %t0, 64
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v31, align 4
  %t3 = load i32, ptr %v34, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v33, i64 %t5
  store atomic volatile i32 %t2, ptr %t6 release, align 4
  br label %L3
L3:
  %t7 = load i32, ptr %v34, align 4
  %t8 = add nsw i32 %t7, 1
  store i32 %t8, ptr %v34, align 4
  br label %L1
L4:
  %t9 = sext i32 3 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %v33, i64 %t10
  %t12 = load atomic volatile i32, ptr %t11 acquire, align 4
  ret i32 %t12
}

define dso_local i32 @"?sum@lasting@@YAHXZ"() {
L0:
  %t0 = call i32 @"?local@lasting@@YAHXZ"()
  %t1 = call i32 @"?cond@lasting@@YAH_N@Z"(i1 zeroext true)
  store i32 50, ptr @"?x@lasting@@3HA", align 4
  %t2 = call i32 @"?clobber@lasting@@YAHH@Z"(i32 9)
  %t3 = load ptr, ptr @"?ga@lasting@@3UA@1@A", align 8
  %t4 = load i64, ptr %t3, align 8
  %t5 = load ptr, ptr @"?gm@lasting@@3$$QEA_JEA", align 8
  %t6 = load i64, ptr %t5, align 8
  %t7 = add nsw i64 %t4, %t6
  %t8 = load ptr, ptr @"?gf@lasting@@3AEBMEB", align 8
  %t9 = load float, ptr %t8, align 4
  %t10 = sitofp i32 3 to float
  %t11 = fmul float %t9, %t10
  %t12 = sitofp i64 %t7 to float
  %t13 = fadd float %t12, %t11
  %t14 = call i32 @"?local@lasting@@YAHXZ"()
  %t15 = sitofp i32 %t14 to float
  %t16 = fadd float %t13, %t15
  %t17 = call i32 @"?agg@lasting@@YAHXZ"()
  %t18 = sitofp i32 %t17 to float
  %t19 = fadd float %t16, %t18
  %t20 = call i32 @"?cond@lasting@@YAH_N@Z"(i1 zeroext true)
  %t21 = sitofp i32 %t20 to float
  %t22 = fadd float %t19, %t21
  %t23 = fptosi float %t22 to i32
  ret i32 %t23
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [8 x i8], align 8
  %m5 = alloca [4 x i8], align 4
  %v37 = alloca i32, align 4
  %v38 = alloca i32, align 4
  %v39 = alloca ptr, align 8
  %v40 = alloca i32, align 4
  %v41 = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  %v43 = alloca i32, align 4
  store i32 7, ptr %v37, align 4
  store i32 0, ptr %v38, align 4
  %t0 = load i32, ptr %v37, align 4
  store i32 %t0, ptr %m0, align 4
  %t1 = load i32, ptr %v37, align 4
  store i32 %t1, ptr %m1, align 4
  call void @"?take@@YAXAEBIPEAI@Z"(ptr %m1, ptr %v38)
  %t2 = load i32, ptr %v37, align 4
  %t3 = sitofp i32 %t2 to float
  store float %t3, ptr %m2, align 4
  store ptr %m2, ptr %v39, align 8
  %t4 = load i32, ptr %v37, align 4
  store i32 %t4, ptr %m3, align 4
  %t5 = load i32, ptr %m3, align 4
  %t6 = add i32 %t5, 1
  store i32 %t6, ptr %v40, align 4
  %t7 = load i32, ptr %v37, align 4
  %t8 = sext i32 %t7 to i64
  store i64 %t8, ptr %m4, align 8
  store ptr %m4, ptr %v41, align 8
  %t9 = load i32, ptr %v37, align 4
  %t10 = add nsw i32 %t9, 2
  store i32 %t10, ptr %m5, align 4
  store ptr %m5, ptr %v42, align 8
  store i32 100, ptr %v37, align 4
  %t11 = call i32 @"?sum@lasting@@YAHXZ"()
  store i32 %t11, ptr %v43, align 4
  %t12 = load i32, ptr %v43, align 4
  %t13 = load i32, ptr %v38, align 4
  %t14 = mul i32 %t13, 10000
  %t15 = add i32 %t12, %t14
  %t16 = load ptr, ptr %v39, align 8
  %t17 = load float, ptr %t16, align 4
  %t18 = fptosi float %t17 to i32
  %t19 = mul nsw i32 %t18, 1000
  %t20 = add i32 %t15, %t19
  %t21 = load i32, ptr %v40, align 4
  %t22 = mul i32 %t21, 10
  %t23 = add i32 %t20, %t22
  %t24 = load ptr, ptr %v41, align 8
  %t25 = load i64, ptr %t24, align 8
  %t26 = trunc i64 %t25 to i32
  %t27 = add i32 %t23, %t26
  %t28 = load ptr, ptr %v42, align 8
  %t29 = load i32, ptr %t28, align 4
  %t30 = add i32 %t27, %t29
  ret i32 %t30
}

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

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"?$RT1@ga@lasting@@3UA@1@A" = internal global [8 x i8] zeroinitializer, align 8

@"static.24.0" = internal global [16 x i8] zeroinitializer, align 8

@"static.24.0.guard" = internal global i32 0, align 4

@"static.24.0.rt1" = internal global [8 x i8] zeroinitializer, align 8

@"static.30.1" = internal global ptr null, align 8

@"static.30.1.guard" = internal global i32 0, align 4

@"static.30.1.rt1" = internal global [8 x i8] zeroinitializer, align 8

@"static.30.1.rt2" = internal global [8 x i8] zeroinitializer, align 8

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

