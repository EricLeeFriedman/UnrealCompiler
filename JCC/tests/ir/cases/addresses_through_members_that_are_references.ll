target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3HA" = dso_local global i32 5, align 4

@"?ga@@3PAHA" = dso_local global [3 x i32] [i32 1, i32 2, i32 3], align 4

@"?gp@@3UP@@A" = dso_local global [20 x i8] c"\0B\00\00\00\0C\00\00\00\0D\00\00\00\0E\00\00\00\0F\00\00\00", align 4

@"?gd@@3UD@@A" = dso_local global [24 x i8] c"\01\00\00\00\02\00\00\00\03\00\00\00\04\00\00\00\05\00\00\00\06\00\00\00", align 4

@"?gq@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr @"?g@@3HA" }>, align 8

@"?s1@@3UR@@A" = dso_local global <{ ptr, [8 x i8] }> <{ ptr @"?g@@3HA", [8 x i8] c"\01\00\00\00\00\00\00\00" }>, align 8

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?s2@@3UA@@A", i8 0, i64 40, i1 false)
  store ptr @"?ga@@3PAHA", ptr @"?s2@@3UA@@A", align 8
  %t0 = getelementptr inbounds i8, ptr @"?s2@@3UA@@A", i64 8
  store ptr @"?gp@@3UP@@A", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr @"?s2@@3UA@@A", i64 16
  store ptr @"?fn@@YAHXZ", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr @"?s2@@3UA@@A", i64 24
  store ptr @"?gq@@3PEAHEA", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr @"?s2@@3UA@@A", i64 32
  store ptr @"?gd@@3UD@@A", ptr %t3, align 8
  ret void
}

@"?s2@@3UA@@A" = dso_local global [40 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?s3@@3UA@@B", i8 0, i64 40, i1 false)
  store ptr @"?ga@@3PAHA", ptr @"?s3@@3UA@@B", align 8
  %t0 = getelementptr inbounds i8, ptr @"?s3@@3UA@@B", i64 8
  store ptr @"?gp@@3UP@@A", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr @"?s3@@3UA@@B", i64 16
  store ptr @"?fn@@YAHXZ", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr @"?s3@@3UA@@B", i64 24
  store ptr @"?gq@@3PEAHEA", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr @"?s3@@3UA@@B", i64 32
  store ptr @"?gd@@3UD@@A", ptr %t3, align 8
  ret void
}

@"?s3@@3UA@@B" = internal global [40 x i8] zeroinitializer, align 8

define internal void @"global.init.2"() {
L0:
  %t0 = load ptr, ptr @"?s1@@3UR@@A", align 8
  store ptr %t0, ptr @"?p1@@3PEAHEA", align 8
  ret void
}

@"?p1@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?p2@@3PEAHEA" = dso_local global <{ ptr }> <{ ptr getelementptr (i8, ptr @"?s1@@3UR@@A", i64 8) }>, align 8

define internal void @"global.init.3"() {
L0:
  %t0 = load ptr, ptr @"?s2@@3UA@@A", align 8
  store ptr %t0, ptr @"?p3@@3PEAHEA", align 8
  ret void
}

@"?p3@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.4"() {
L0:
  %t0 = load ptr, ptr @"?s2@@3UA@@A", align 8
  %t1 = sext i32 1 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store ptr %t3, ptr @"?p4@@3PEAHEA", align 8
  ret void
}

@"?p4@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.5"() {
L0:
  %t0 = load ptr, ptr @"?s2@@3UA@@A", align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store ptr %t3, ptr @"?p5@@3PEAHEA", align 8
  ret void
}

@"?p5@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.6"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?s2@@3UA@@A", i64 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = sext i32 2 to i64
  %t4 = mul i64 %t3, 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 %t4
  store ptr %t5, ptr @"?p6@@3PEAHEA", align 8
  ret void
}

@"?p6@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.7"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?s2@@3UA@@A", i64 16
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr @"?p7@@3P6AHXZEA", align 8
  ret void
}

@"?p7@@3P6AHXZEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.8"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?s2@@3UA@@A", i64 24
  %t1 = load ptr, ptr %t0, align 8
  store ptr %t1, ptr @"?p8@@3PEAPEAHEA", align 8
  ret void
}

@"?p8@@3PEAPEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.9"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?s2@@3UA@@A", i64 32
  %t1 = load ptr, ptr %t0, align 8
  %t2 = icmp eq ptr %t1, null
  %t3 = getelementptr inbounds i8, ptr %t1, i64 20
  %t4 = select i1 %t2, ptr null, ptr %t3
  store ptr %t4, ptr @"?p9@@3PEAUZ@@EA", align 8
  ret void
}

@"?p9@@3PEAUZ@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.10"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?s3@@3UA@@B", i64 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store ptr %t2, ptr @"?p10@@3PEAHEA", align 8
  ret void
}

@"?p10@@3PEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.11"() {
L0:
  %t0 = load ptr, ptr @"?s1@@3UR@@A", align 8
  store ptr %t0, ptr @"?r1@@3AEAHEA", align 8
  ret void
}

@"?r1@@3AEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.12"() {
L0:
  %t0 = load ptr, ptr @"?s3@@3UA@@B", align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  store ptr %t3, ptr @"?r2@@3AEAHEA", align 8
  ret void
}

@"?r2@@3AEAHEA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.13"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?s2@@3UA@@A", i64 32
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 20
  store ptr %t2, ptr @"?r3@@3AEAUZ@@EA", align 8
  ret void
}

@"?r3@@3AEAUZ@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.14"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 8 @"?table@@3PAUT@@A", i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 @"?table@@3PAUT@@A", i8 0, i64 16, i1 false)
  %t0 = load ptr, ptr @"?s2@@3UA@@A", align 8
  store ptr %t0, ptr @"?table@@3PAUT@@A", align 8
  %t1 = getelementptr inbounds i8, ptr @"?table@@3PAUT@@A", i64 8
  %t2 = load ptr, ptr @"?s1@@3UR@@A", align 8
  store ptr %t2, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr @"?table@@3PAUT@@A", i64 16
  call void @llvm.memset.p0.i64(ptr align 8 %t3, i8 0, i64 16, i1 false)
  %t4 = getelementptr inbounds i8, ptr @"?s3@@3UA@@B", i64 8
  %t5 = load ptr, ptr %t4, align 8
  store ptr %t5, ptr %t3, align 8
  %t6 = getelementptr inbounds i8, ptr %t3, i64 8
  %t7 = getelementptr inbounds i8, ptr @"?s3@@3UA@@B", i64 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 8
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 4
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t11
  store ptr %t12, ptr %t6, align 8
  ret void
}

@"?table@@3PAUT@@A" = dso_local global [32 x i8] zeroinitializer, align 16

define dso_local i32 @"?fn@@YAHXZ"() {
L0:
  ret i32 21
}

define dso_local i32 @"?local@@YAHXZ"() {
L0:
  %t0 = load atomic i32, ptr @"static.60.0.guard" unordered, align 4
  %t1 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t2 = load i32, ptr %t1, align 4
  %t3 = icmp sgt i32 %t0, %t2
  br i1 %t3, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.60.0.guard")
  %t4 = load atomic i32, ptr @"static.60.0.guard" unordered, align 4
  %t5 = icmp eq i32 %t4, -1
  br i1 %t5, label %L2, label %L3
L2:
  %v60 = getelementptr inbounds i8, ptr @"static.60.0", i64 0
  %t6 = load ptr, ptr @"?s1@@3UR@@A", align 8
  store ptr %t6, ptr %v60, align 8
  call void @_Init_thread_footer(ptr @"static.60.0.guard")
  br label %L3
L3:
  %t7 = load atomic i32, ptr @"static.61.1.guard" unordered, align 4
  %t8 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp sgt i32 %t7, %t9
  br i1 %t10, label %L4, label %L6
L4:
  call void @_Init_thread_header(ptr @"static.61.1.guard")
  %t11 = load atomic i32, ptr @"static.61.1.guard" unordered, align 4
  %t12 = icmp eq i32 %t11, -1
  br i1 %t12, label %L5, label %L6
L5:
  %v61 = getelementptr inbounds i8, ptr @"static.61.1", i64 0
  %t13 = getelementptr inbounds i8, ptr @"?s2@@3UA@@A", i64 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  store ptr %t15, ptr %v61, align 8
  call void @_Init_thread_footer(ptr @"static.61.1.guard")
  br label %L6
L6:
  %t16 = load ptr, ptr @"static.60.0", align 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 1000
  %t19 = load ptr, ptr @"static.61.1", align 8
  %t20 = load i32, ptr %t19, align 4
  %t21 = add nsw i32 %t18, %t20
  ret i32 %t21
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v63 = alloca i32, align 4
  %v64 = alloca [18 x i32], align 4
  %v65 = alloca i32, align 4
  store i32 50, ptr @"?g@@3HA", align 4
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 4
  %t2 = getelementptr inbounds i8, ptr @"?ga@@3PAHA", i64 %t1
  store i32 20, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr @"?gd@@3UD@@A", i64 20
  store i32 60, ptr %t3, align 4
  store i32 0, ptr %v63, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v64, i8 0, i64 72, i1 false)
  %t4 = load ptr, ptr @"?p1@@3PEAHEA", align 8
  %t5 = load i32, ptr %t4, align 4
  store i32 %t5, ptr %v64, align 4
  %t6 = getelementptr inbounds i8, ptr %v64, i64 4
  %t7 = load ptr, ptr @"?p2@@3PEAHEA", align 8
  %t8 = load i32, ptr %t7, align 4
  store i32 %t8, ptr %t6, align 4
  %t9 = getelementptr inbounds i8, ptr %v64, i64 8
  %t10 = load ptr, ptr @"?p3@@3PEAHEA", align 8
  %t11 = load i32, ptr %t10, align 4
  store i32 %t11, ptr %t9, align 4
  %t12 = getelementptr inbounds i8, ptr %v64, i64 12
  %t13 = load ptr, ptr @"?p4@@3PEAHEA", align 8
  %t14 = load i32, ptr %t13, align 4
  store i32 %t14, ptr %t12, align 4
  %t15 = getelementptr inbounds i8, ptr %v64, i64 16
  %t16 = load ptr, ptr @"?p5@@3PEAHEA", align 8
  %t17 = load i32, ptr %t16, align 4
  store i32 %t17, ptr %t15, align 4
  %t18 = getelementptr inbounds i8, ptr %v64, i64 20
  %t19 = load ptr, ptr @"?p6@@3PEAHEA", align 8
  %t20 = load i32, ptr %t19, align 4
  store i32 %t20, ptr %t18, align 4
  %t21 = getelementptr inbounds i8, ptr %v64, i64 24
  %t22 = load ptr, ptr @"?p7@@3P6AHXZEA", align 8
  %t23 = call i32 %t22()
  store i32 %t23, ptr %t21, align 4
  %t24 = getelementptr inbounds i8, ptr %v64, i64 28
  %t25 = load ptr, ptr @"?p8@@3PEAPEAHEA", align 8
  %t26 = load ptr, ptr %t25, align 8
  %t27 = load i32, ptr %t26, align 4
  store i32 %t27, ptr %t24, align 4
  %t28 = getelementptr inbounds i8, ptr %v64, i64 32
  %t29 = load ptr, ptr @"?p9@@3PEAUZ@@EA", align 8
  %t30 = load i32, ptr %t29, align 4
  store i32 %t30, ptr %t28, align 4
  %t31 = getelementptr inbounds i8, ptr %v64, i64 36
  %t32 = load ptr, ptr @"?p10@@3PEAHEA", align 8
  %t33 = load i32, ptr %t32, align 4
  store i32 %t33, ptr %t31, align 4
  %t34 = getelementptr inbounds i8, ptr %v64, i64 40
  %t35 = load ptr, ptr @"?r1@@3AEAHEA", align 8
  %t36 = load i32, ptr %t35, align 4
  store i32 %t36, ptr %t34, align 4
  %t37 = getelementptr inbounds i8, ptr %v64, i64 44
  %t38 = load ptr, ptr @"?r2@@3AEAHEA", align 8
  %t39 = load i32, ptr %t38, align 4
  store i32 %t39, ptr %t37, align 4
  %t40 = getelementptr inbounds i8, ptr %v64, i64 48
  %t41 = load ptr, ptr @"?r3@@3AEAUZ@@EA", align 8
  %t42 = load i32, ptr %t41, align 4
  store i32 %t42, ptr %t40, align 4
  %t43 = getelementptr inbounds i8, ptr %v64, i64 52
  %t44 = sext i32 0 to i64
  %t45 = mul i64 %t44, 16
  %t46 = getelementptr inbounds i8, ptr @"?table@@3PAUT@@A", i64 %t45
  %t47 = load ptr, ptr %t46, align 8
  %t48 = load i32, ptr %t47, align 4
  store i32 %t48, ptr %t43, align 4
  %t49 = getelementptr inbounds i8, ptr %v64, i64 56
  %t50 = sext i32 0 to i64
  %t51 = mul i64 %t50, 16
  %t52 = getelementptr inbounds i8, ptr @"?table@@3PAUT@@A", i64 %t51
  %t53 = getelementptr inbounds i8, ptr %t52, i64 8
  %t54 = load ptr, ptr %t53, align 8
  %t55 = load i32, ptr %t54, align 4
  store i32 %t55, ptr %t49, align 4
  %t56 = getelementptr inbounds i8, ptr %v64, i64 60
  %t57 = sext i32 1 to i64
  %t58 = mul i64 %t57, 16
  %t59 = getelementptr inbounds i8, ptr @"?table@@3PAUT@@A", i64 %t58
  %t60 = load ptr, ptr %t59, align 8
  %t61 = load i32, ptr %t60, align 4
  store i32 %t61, ptr %t56, align 4
  %t62 = getelementptr inbounds i8, ptr %v64, i64 64
  %t63 = sext i32 1 to i64
  %t64 = mul i64 %t63, 16
  %t65 = getelementptr inbounds i8, ptr @"?table@@3PAUT@@A", i64 %t64
  %t66 = getelementptr inbounds i8, ptr %t65, i64 8
  %t67 = load ptr, ptr %t66, align 8
  %t68 = load i32, ptr %t67, align 4
  store i32 %t68, ptr %t62, align 4
  %t69 = getelementptr inbounds i8, ptr %v64, i64 68
  %t70 = call i32 @"?local@@YAHXZ"()
  store i32 %t70, ptr %t69, align 4
  store ptr %v64, ptr %m0, align 8
  %t71 = getelementptr inbounds i8, ptr %v64, i64 72
  store ptr %t71, ptr %m1, align 8
  br label %L1
L1:
  %t72 = load ptr, ptr %m0, align 8
  %t73 = load ptr, ptr %m1, align 8
  %t74 = icmp ne ptr %t72, %t73
  br i1 %t74, label %L2, label %L4
L2:
  %t75 = load ptr, ptr %m0, align 8
  %t76 = load i32, ptr %t75, align 4
  store i32 %t76, ptr %v65, align 4
  %t77 = load i32, ptr %v63, align 4
  %t78 = mul nsw i32 %t77, 31
  %t79 = load i32, ptr %v65, align 4
  %t80 = add nsw i32 %t78, %t79
  %t81 = srem i32 %t80, 1000003
  store i32 %t81, ptr %v63, align 4
  br label %L3
L3:
  %t82 = load ptr, ptr %m0, align 8
  %t83 = getelementptr inbounds i8, ptr %t82, i64 4
  store ptr %t83, ptr %m0, align 8
  br label %L1
L4:
  %t84 = load i32, ptr %v63, align 4
  ret i32 %t84
}

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  call void @"global.init.5"()
  call void @"global.init.6"()
  call void @"global.init.7"()
  call void @"global.init.8"()
  call void @"global.init.9"()
  call void @"global.init.10"()
  call void @"global.init.11"()
  call void @"global.init.12"()
  call void @"global.init.13"()
  call void @"global.init.14"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.60.0" = internal global ptr null, align 8

@"static.60.0.guard" = internal global i32 0, align 4

@"static.61.1" = internal global ptr null, align 8

@"static.61.1.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

