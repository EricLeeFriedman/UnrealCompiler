target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?Cube@@3QBGB" = dso_local constant [36 x i16] [i16 1, i16 2, i16 3, i16 4, i16 5, i16 6, i16 7, i16 8, i16 9, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0, i16 0], align 16

@"?Zeros@@3PAEA" = dso_local global [16 x i8] zeroinitializer, align 16

@"?Few@@3PAEA" = dso_local global [15 x i8] zeroinitializer, align 1

$"?Shared@@3QBEB" = comdat any

@"?Shared@@3QBEB" = linkonce_odr dso_local constant [20 x i8] [i8 1, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0], comdat, align 16

@"?Names@@3PAPEBDA" = dso_local global <{ ptr, ptr, ptr }> <{ ptr @.str.0, ptr @.str.1, ptr @.str.2 }>, align 16

@"?Object@@3UHolds@@A" = dso_local global [80 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 2

@"?Objects@@3PAUHolds@@A" = dso_local global [160 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\02\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 16

define internal void @"global.init.0"() {
L0:
  %t0 = call ptr @"??0Makes@@QEAA@XZ"(ptr @"?Made@@3PAUMakes@@A")
  %t1 = getelementptr inbounds i8, ptr @"?Made@@3PAUMakes@@A", i64 6
  %t2 = call ptr @"??0Makes@@QEAA@XZ"(ptr %t1)
  %t3 = getelementptr inbounds i8, ptr @"?Made@@3PAUMakes@@A", i64 12
  %t4 = call ptr @"??0Makes@@QEAA@XZ"(ptr %t3)
  %t5 = getelementptr inbounds i8, ptr @"?Made@@3PAUMakes@@A", i64 18
  %t6 = call ptr @"??0Makes@@QEAA@XZ"(ptr %t5)
  %t7 = getelementptr inbounds i8, ptr @"?Made@@3PAUMakes@@A", i64 24
  %t8 = call ptr @"??0Makes@@QEAA@XZ"(ptr %t7)
  %t9 = getelementptr inbounds i8, ptr @"?Made@@3PAUMakes@@A", i64 30
  %t10 = call ptr @"??0Makes@@QEAA@XZ"(ptr %t9)
  ret void
}

@"?Made@@3PAUMakes@@A" = dso_local global [36 x i8] zeroinitializer, align 16

@"?Out@Members@@2QBEB" = dso_local constant [17 x i8] [i8 4, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0, i8 0], align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  store i32 0, ptr %v47, align 4
  store i32 0, ptr %v48, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v48, align 4
  %t1 = icmp slt i32 %t0, 9
  br i1 %t1, label %L2, label %L4
L2:
  %t2 = load i32, ptr %v48, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 2
  %t5 = getelementptr inbounds i8, ptr @"?Cube@@3QBGB", i64 %t4
  %t6 = load i16, ptr %t5, align 2
  %t7 = load i32, ptr %v48, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr @"?Zeros@@3PAEA", i64 %t8
  %t10 = load i8, ptr %t9, align 1
  %t11 = zext i16 %t6 to i32
  %t12 = zext i8 %t10 to i32
  %t13 = add nsw i32 %t11, %t12
  %t14 = load i32, ptr %v48, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr @"?Few@@3PAEA", i64 %t15
  %t17 = load i8, ptr %t16, align 1
  %t18 = zext i8 %t17 to i32
  %t19 = add nsw i32 %t13, %t18
  %t20 = load i32, ptr %v48, align 4
  %t21 = sext i32 %t20 to i64
  %t22 = getelementptr inbounds i8, ptr @"?Shared@@3QBEB", i64 %t21
  %t23 = load i8, ptr %t22, align 1
  %t24 = zext i8 %t23 to i32
  %t25 = add nsw i32 %t19, %t24
  %t26 = load i32, ptr %v48, align 4
  %t27 = sext i32 %t26 to i64
  %t28 = getelementptr inbounds i8, ptr @"?Out@Members@@2QBEB", i64 %t27
  %t29 = load i8, ptr %t28, align 1
  %t30 = zext i8 %t29 to i32
  %t31 = add nsw i32 %t25, %t30
  %t32 = load i32, ptr %v48, align 4
  %t33 = sext i32 %t32 to i64
  %t34 = getelementptr inbounds i8, ptr @"?In@Members@@2PAEA", i64 %t33
  %t35 = load i8, ptr %t34, align 1
  %t36 = zext i8 %t35 to i32
  %t37 = add nsw i32 %t31, %t36
  %t38 = load i32, ptr %v48, align 4
  %t39 = sext i32 %t38 to i64
  %t40 = getelementptr inbounds i8, ptr @"?V@?$Of@E@@2QBEB", i64 %t39
  %t41 = load i8, ptr %t40, align 1
  %t42 = zext i8 %t41 to i32
  %t43 = add nsw i32 %t37, %t42
  %t44 = load i32, ptr %v48, align 4
  %t45 = sext i32 %t44 to i64
  %t46 = getelementptr inbounds i8, ptr @"??$Each@D@@3PADA", i64 %t45
  %t47 = load i8, ptr %t46, align 1
  %t48 = sext i8 %t47 to i32
  %t49 = add nsw i32 %t43, %t48
  %t50 = load i32, ptr %v47, align 4
  %t51 = add nsw i32 %t50, %t49
  store i32 %t51, ptr %v47, align 4
  br label %L3
L3:
  %t52 = load i32, ptr %v48, align 4
  %t53 = add nsw i32 %t52, 1
  store i32 %t53, ptr %v48, align 4
  br label %L1
L4:
  %t54 = load i32, ptr %v47, align 4
  %t55 = call i32 @"?in_function@@YAHH@Z"(i32 1)
  %t56 = add nsw i32 %t54, %t55
  %t57 = sext i32 0 to i64
  %t58 = mul i64 %t57, 2
  %t59 = getelementptr inbounds i8, ptr @"?Object@@3UHolds@@A", i64 %t58
  %t60 = load i16, ptr %t59, align 2
  %t61 = zext i16 %t60 to i32
  %t62 = add nsw i32 %t56, %t61
  %t63 = sext i32 1 to i64
  %t64 = mul i64 %t63, 80
  %t65 = getelementptr inbounds i8, ptr @"?Objects@@3PAUHolds@@A", i64 %t64
  %t66 = sext i32 0 to i64
  %t67 = mul i64 %t66, 2
  %t68 = getelementptr inbounds i8, ptr %t65, i64 %t67
  %t69 = load i16, ptr %t68, align 2
  %t70 = zext i16 %t69 to i32
  %t71 = add nsw i32 %t62, %t70
  %t72 = sext i32 5 to i64
  %t73 = mul i64 %t72, 6
  %t74 = getelementptr inbounds i8, ptr @"?Made@@3PAUMakes@@A", i64 %t73
  %t75 = sext i32 0 to i64
  %t76 = mul i64 %t75, 2
  %t77 = getelementptr inbounds i8, ptr %t74, i64 %t76
  %t78 = load i16, ptr %t77, align 2
  %t79 = sext i16 %t78 to i32
  %t80 = add nsw i32 %t71, %t79
  %t81 = sext i32 2 to i64
  %t82 = mul i64 %t81, 8
  %t83 = getelementptr inbounds i8, ptr @"?Names@@3PAPEBDA", i64 %t82
  %t84 = load ptr, ptr %t83, align 8
  %t85 = sext i32 0 to i64
  %t86 = getelementptr inbounds i8, ptr %t84, i64 %t85
  %t87 = load i8, ptr %t86, align 1
  %t88 = sext i8 %t87 to i32
  %t89 = add nsw i32 %t80, %t88
  ret i32 %t89
}

define linkonce_odr dso_local ptr @"??0Makes@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 2 %t1, i8 0, i64 6, i1 false)
  %t2 = trunc i32 1 to i16
  store i16 %t2, ptr %t1, align 2
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Makes@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?in_function@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v42 = alloca i32, align 4
  store i32 %a0, ptr %v42, align 4
  %t0 = load i32, ptr %v42, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = mul i64 %t1, 2
  %t3 = getelementptr inbounds i8, ptr @"?Table@?1??in_function@@YAHH@Z@4QBGB", i64 %t2
  %t4 = load i16, ptr %t3, align 2
  %t5 = load i32, ptr %v42, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr @"?Counts@?1??in_function@@YAHH@Z@4PAEA", i64 %t6
  %t8 = load i8, ptr %t7, align 1
  %t9 = add i8 %t8, 1
  store i8 %t9, ptr %t7, align 1
  %t10 = load i8, ptr %t7, align 1
  %t11 = zext i16 %t4 to i32
  %t12 = zext i8 %t10 to i32
  %t13 = add nsw i32 %t11, %t12
  ret i32 %t13
}

$"?in_function@@YAHH@Z" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [2 x i8] c"a\00", align 1

@.str.1 = private unnamed_addr constant [2 x i8] c"b\00", align 1

@.str.2 = private unnamed_addr constant [2 x i8] c"c\00", align 1

$"?V@?$Of@E@@2QBEB" = comdat any

@"?V@?$Of@E@@2QBEB" = linkonce_odr dso_local constant [30 x i8] c"\03\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", comdat, align 16

$"??$Each@D@@3PADA" = comdat any

@"??$Each@D@@3PADA" = linkonce_odr dso_local global [50 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", comdat, align 16

$"?Table@?1??in_function@@YAHH@Z@4QBGB" = comdat any

@"?Table@?1??in_function@@YAHH@Z@4QBGB" = linkonce_odr dso_local constant [40 x i8] c"\05\00\06\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", comdat, align 16

$"?Counts@?1??in_function@@YAHH@Z@4PAEA" = comdat any

@"?Counts@?1??in_function@@YAHH@Z@4PAEA" = linkonce_odr dso_local global [90 x i8] zeroinitializer, comdat, align 16

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

$"?In@Members@@2PAEA" = comdat any

@"?In@Members@@2PAEA" = linkonce_odr dso_local global [33 x i8] zeroinitializer, comdat, align 16

