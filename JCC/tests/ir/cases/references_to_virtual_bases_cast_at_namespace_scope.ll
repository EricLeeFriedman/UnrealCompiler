target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr @"?d@@3UD@@A", i32 1)
  ret void
}

@"?d@@3UD@@A" = dso_local global [40 x i8] zeroinitializer, align 8

define internal void @"global.init.1"() {
L0:
  %t0 = call ptr @"??0D@@QEAA@XZ"(ptr @"?ds@@3PAUD@@A", i32 1)
  %t1 = getelementptr inbounds i8, ptr @"?ds@@3PAUD@@A", i64 40
  %t2 = call ptr @"??0D@@QEAA@XZ"(ptr %t1, i32 1)
  ret void
}

@"?ds@@3PAUD@@A" = dso_local global [80 x i8] zeroinitializer, align 16

define internal void @"global.init.2"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr %t5, ptr @"?r1@@3AEAUB@@EA", align 8
  ret void
}

@"?r1@@3AEAUB@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.3"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr %t5, ptr @"?r2@@3AEAUB@@EA", align 8
  ret void
}

@"?r2@@3AEAUB@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.4"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store ptr null, ptr %m0, align 8
  %t0 = icmp eq ptr @"?d@@3UD@@A", null
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  store ptr %t6, ptr %m0, align 8
  br label %L2
L2:
  %t7 = load ptr, ptr %m0, align 8
  store ptr %t7, ptr @"?r3@@3AEAUB@@EA", align 8
  ret void
}

@"?r3@@3AEAUB@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.5"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %t0, i64 %t4
  store ptr %t5, ptr @"?r4@@3AEAUB@@EA", align 8
  ret void
}

@"?r4@@3AEAUB@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

@"?r5@@3AEAUA@@EA" = dso_local constant ptr @"?d@@3UD@@A", align 8

define internal void @"global.init.6"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store ptr null, ptr %m0, align 8
  %t0 = icmp eq ptr @"?d@@3UD@@A", null
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  store ptr %t6, ptr %m0, align 8
  br label %L2
L2:
  %t7 = load ptr, ptr %m0, align 8
  store ptr %t7, ptr @"?p1@@3PEAUB@@EA", align 8
  ret void
}

@"?p1@@3PEAUB@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.7"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 40
  %t2 = getelementptr inbounds i8, ptr @"?ds@@3PAUD@@A", i64 %t1
  store ptr null, ptr %m0, align 8
  %t3 = icmp eq ptr %t2, null
  br i1 %t3, label %L2, label %L1
L1:
  %t4 = getelementptr inbounds i8, ptr %t2, i64 8
  %t5 = load ptr, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %t4, i64 %t8
  store ptr %t9, ptr %m0, align 8
  br label %L2
L2:
  %t10 = load ptr, ptr %m0, align 8
  store ptr %t10, ptr @"?p2@@3PEAUB@@EA", align 8
  ret void
}

@"?p2@@3PEAUB@@EA" = dso_local global [8 x i8] zeroinitializer, align 8

define internal void @"global.init.8"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 @"?h@@3UH@@A", i8 0, i64 24, i1 false)
  store ptr null, ptr %m0, align 8
  %t0 = icmp eq ptr @"?d@@3UD@@A", null
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  store ptr %t6, ptr %m0, align 8
  br label %L2
L2:
  %t7 = load ptr, ptr %m0, align 8
  store ptr %t7, ptr @"?h@@3UH@@A", align 8
  %t8 = getelementptr inbounds i8, ptr @"?h@@3UH@@A", i64 8
  %t9 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 8
  %t10 = load ptr, ptr %t9, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  %t12 = load i32, ptr %t11, align 4
  %t13 = sext i32 %t12 to i64
  %t14 = getelementptr inbounds i8, ptr %t9, i64 %t13
  store ptr %t14, ptr %t8, align 8
  %t15 = getelementptr inbounds i8, ptr @"?h@@3UH@@A", i64 16
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 40
  %t18 = getelementptr inbounds i8, ptr @"?ds@@3PAUD@@A", i64 %t17
  store ptr null, ptr %m1, align 8
  %t19 = icmp eq ptr %t18, null
  br i1 %t19, label %L4, label %L3
L3:
  %t20 = getelementptr inbounds i8, ptr %t18, i64 8
  %t21 = load ptr, ptr %t20, align 8
  %t22 = getelementptr inbounds i8, ptr %t21, i64 4
  %t23 = load i32, ptr %t22, align 4
  %t24 = sext i32 %t23 to i64
  %t25 = getelementptr inbounds i8, ptr %t20, i64 %t24
  store ptr %t25, ptr %m1, align 8
  br label %L4
L4:
  %t26 = load ptr, ptr %m1, align 8
  store ptr %t26, ptr %t15, align 8
  ret void
}

@"?h@@3UH@@A" = dso_local global [24 x i8] zeroinitializer, align 8

define internal void @"global.init.9"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 @"?arr@@3PAPEAUB@@A", i8 0, i64 24, i1 false)
  store ptr null, ptr %m0, align 8
  %t0 = icmp eq ptr @"?d@@3UD@@A", null
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  store ptr %t6, ptr %m0, align 8
  br label %L2
L2:
  %t7 = load ptr, ptr %m0, align 8
  store ptr %t7, ptr @"?arr@@3PAPEAUB@@A", align 8
  %t8 = getelementptr inbounds i8, ptr @"?arr@@3PAPEAUB@@A", i64 8
  %t9 = sext i32 1 to i64
  %t10 = mul i64 %t9, 40
  %t11 = getelementptr inbounds i8, ptr @"?ds@@3PAUD@@A", i64 %t10
  store ptr null, ptr %m1, align 8
  %t12 = icmp eq ptr %t11, null
  br i1 %t12, label %L4, label %L3
L3:
  %t13 = getelementptr inbounds i8, ptr %t11, i64 8
  %t14 = load ptr, ptr %t13, align 8
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  %t16 = load i32, ptr %t15, align 4
  %t17 = sext i32 %t16 to i64
  %t18 = getelementptr inbounds i8, ptr %t13, i64 %t17
  store ptr %t18, ptr %m1, align 8
  br label %L4
L4:
  %t19 = load ptr, ptr %m1, align 8
  store ptr %t19, ptr %t8, align 8
  %t20 = getelementptr inbounds i8, ptr @"?arr@@3PAPEAUB@@A", i64 16
  store ptr null, ptr %m2, align 8
  %t21 = icmp eq ptr @"?ds@@3PAUD@@A", null
  br i1 %t21, label %L6, label %L5
L5:
  %t22 = getelementptr inbounds i8, ptr @"?ds@@3PAUD@@A", i64 8
  %t23 = load ptr, ptr %t22, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = sext i32 %t25 to i64
  %t27 = getelementptr inbounds i8, ptr %t22, i64 %t26
  store ptr %t27, ptr %m2, align 8
  br label %L6
L6:
  %t28 = load ptr, ptr %m2, align 8
  store ptr %t28, ptr %t20, align 8
  ret void
}

@"?arr@@3PAPEAUB@@A" = dso_local global [24 x i8] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?r1@@3AEAUB@@EA", align 8
  %t1 = load ptr, ptr %t0, align 8
  %t2 = getelementptr inbounds ptr, ptr %t1, i64 0
  %t3 = load ptr, ptr %t2, align 8
  %t4 = call i32 %t3(ptr %t0)
  %t5 = load ptr, ptr @"?r2@@3AEAUB@@EA", align 8
  %t6 = load ptr, ptr %t5, align 8
  %t7 = getelementptr inbounds ptr, ptr %t6, i64 0
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i32 %t8(ptr %t5)
  %t10 = mul nsw i32 %t9, 2
  %t11 = add nsw i32 %t4, %t10
  %t12 = load ptr, ptr @"?r3@@3AEAUB@@EA", align 8
  %t13 = load ptr, ptr %t12, align 8
  %t14 = getelementptr inbounds ptr, ptr %t13, i64 0
  %t15 = load ptr, ptr %t14, align 8
  %t16 = call i32 %t15(ptr %t12)
  %t17 = mul nsw i32 %t16, 4
  %t18 = add nsw i32 %t11, %t17
  %t19 = load ptr, ptr @"?r4@@3AEAUB@@EA", align 8
  %t20 = load ptr, ptr %t19, align 8
  %t21 = getelementptr inbounds ptr, ptr %t20, i64 0
  %t22 = load ptr, ptr %t21, align 8
  %t23 = call i32 %t22(ptr %t19)
  %t24 = mul nsw i32 %t23, 8
  %t25 = add nsw i32 %t18, %t24
  %t26 = load ptr, ptr @"?r5@@3AEAUA@@EA", align 8
  %t27 = load i32, ptr %t26, align 4
  %t28 = add nsw i32 %t25, %t27
  %t29 = load ptr, ptr @"?p1@@3PEAUB@@EA", align 8
  %t30 = load ptr, ptr %t29, align 8
  %t31 = getelementptr inbounds ptr, ptr %t30, i64 0
  %t32 = load ptr, ptr %t31, align 8
  %t33 = call i32 %t32(ptr %t29)
  %t34 = mul nsw i32 %t33, 16
  %t35 = add nsw i32 %t28, %t34
  %t36 = load ptr, ptr @"?p2@@3PEAUB@@EA", align 8
  %t37 = load ptr, ptr %t36, align 8
  %t38 = getelementptr inbounds ptr, ptr %t37, i64 0
  %t39 = load ptr, ptr %t38, align 8
  %t40 = call i32 %t39(ptr %t36)
  %t41 = add nsw i32 %t35, %t40
  %t42 = load ptr, ptr @"?h@@3UH@@A", align 8
  %t43 = load ptr, ptr %t42, align 8
  %t44 = getelementptr inbounds ptr, ptr %t43, i64 0
  %t45 = load ptr, ptr %t44, align 8
  %t46 = call i32 %t45(ptr %t42)
  %t47 = add nsw i32 %t41, %t46
  %t48 = getelementptr inbounds i8, ptr @"?h@@3UH@@A", i64 8
  %t49 = load ptr, ptr %t48, align 8
  %t50 = load ptr, ptr %t49, align 8
  %t51 = getelementptr inbounds ptr, ptr %t50, i64 0
  %t52 = load ptr, ptr %t51, align 8
  %t53 = call i32 %t52(ptr %t49)
  %t54 = add nsw i32 %t47, %t53
  %t55 = getelementptr inbounds i8, ptr @"?h@@3UH@@A", i64 16
  %t56 = load ptr, ptr %t55, align 8
  %t57 = load ptr, ptr %t56, align 8
  %t58 = getelementptr inbounds ptr, ptr %t57, i64 0
  %t59 = load ptr, ptr %t58, align 8
  %t60 = call i32 %t59(ptr %t56)
  %t61 = add nsw i32 %t54, %t60
  %t62 = sext i32 0 to i64
  %t63 = mul i64 %t62, 8
  %t64 = getelementptr inbounds i8, ptr @"?arr@@3PAPEAUB@@A", i64 %t63
  %t65 = load ptr, ptr %t64, align 8
  %t66 = load ptr, ptr %t65, align 8
  %t67 = getelementptr inbounds ptr, ptr %t66, i64 0
  %t68 = load ptr, ptr %t67, align 8
  %t69 = call i32 %t68(ptr %t65)
  %t70 = add nsw i32 %t61, %t69
  %t71 = sext i32 1 to i64
  %t72 = mul i64 %t71, 8
  %t73 = getelementptr inbounds i8, ptr @"?arr@@3PAPEAUB@@A", i64 %t72
  %t74 = load ptr, ptr %t73, align 8
  %t75 = load ptr, ptr %t74, align 8
  %t76 = getelementptr inbounds ptr, ptr %t75, i64 0
  %t77 = load ptr, ptr %t76, align 8
  %t78 = call i32 %t77(ptr %t74)
  %t79 = add nsw i32 %t70, %t78
  %t80 = sext i32 2 to i64
  %t81 = mul i64 %t80, 8
  %t82 = getelementptr inbounds i8, ptr @"?arr@@3PAPEAUB@@A", i64 %t81
  %t83 = load ptr, ptr %t82, align 8
  %t84 = load ptr, ptr %t83, align 8
  %t85 = getelementptr inbounds ptr, ptr %t84, i64 0
  %t86 = load ptr, ptr %t85, align 8
  %t87 = call i32 %t86(ptr %t83)
  %t88 = mul nsw i32 %t87, 100
  %t89 = add nsw i32 %t79, %t88
  %t90 = load ptr, ptr @"?cv@@3QEAXEA", align 8
  %t91 = load ptr, ptr %t90, align 8
  %t92 = getelementptr inbounds ptr, ptr %t91, i64 0
  %t93 = load ptr, ptr %t92, align 8
  %t94 = call i32 %t93(ptr %t90)
  %t95 = mul nsw i32 %t94, 1000
  %t96 = add nsw i32 %t89, %t95
  ret i32 %t96
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  %t0 = getelementptr inbounds i8, ptr %this, i64 8
  store ptr @"??_8D@@7B@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 24
  store ptr @"??_7B@@6B@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 2, ptr %t2, align 4
  br label %L2
L2:
  store i32 1, ptr %this, align 4
  %t3 = getelementptr inbounds i8, ptr %this, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %t3, i64 %t7
  store ptr @"??_7D@@6B@", ptr %t8, align 8
  %t9 = getelementptr inbounds i8, ptr %this, i64 16
  store i32 3, ptr %t9, align 4
  ret ptr %this
}

$"??0D@@QEAA@XZ" = comdat any

@"??_7B@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@B@@UEAAHXZ"], comdat, align 8

$"??_7B@@6B@" = comdat any

@"??_7D@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@B@@UEAAHXZ"], comdat, align 8

$"??_7D@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?g@B@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?g@B@@UEAAHXZ" = comdat any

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
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

define internal void @"global.init.10"() {
L0:
  %m0 = alloca [8 x i8], align 8
  store ptr null, ptr %m0, align 8
  %t0 = icmp eq ptr @"?d@@3UD@@A", null
  br i1 %t0, label %L2, label %L1
L1:
  %t1 = getelementptr inbounds i8, ptr @"?d@@3UD@@A", i64 8
  %t2 = load ptr, ptr %t1, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t1, i64 %t5
  store ptr %t6, ptr %m0, align 8
  br label %L2
L2:
  %t7 = load ptr, ptr %m0, align 8
  store ptr %t7, ptr @"?cv@@3QEAXEA", align 8
  ret void
}

@"?cv@@3QEAXEA" = internal global [8 x i8] zeroinitializer, align 8

$"??_8D@@7B@" = comdat any

@"??_8D@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -8, i32 16], comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

