target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?$RT1@global@@3AEAY06$$CBDEA" = internal global [7 x i8] c"gl\00\00\00\00\00", align 1

@"?global@@3AEAY06$$CBDEA" = dso_local constant ptr @"?$RT1@global@@3AEAY06$$CBDEA", align 8

@"?same@@3AEAY02$$CBDEA" = dso_local constant ptr @.str.1, align 8

define dso_local i32 @"?text@@YAHAEAY05$$CBD@Z"(ptr %a0) {
L0:
  %v11 = alloca ptr, align 8
  store ptr %a0, ptr %v11, align 8
  %t0 = load ptr, ptr %v11, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = mul nsw i32 %t4, 7
  %t6 = load ptr, ptr %v11, align 8
  %t7 = sext i32 1 to i64
  %t8 = getelementptr inbounds i8, ptr %t6, i64 %t7
  %t9 = load i8, ptr %t8, align 1
  %t10 = sext i8 %t9 to i32
  %t11 = mul nsw i32 %t10, 5
  %t12 = add nsw i32 %t5, %t11
  %t13 = load ptr, ptr %v11, align 8
  %t14 = sext i32 2 to i64
  %t15 = getelementptr inbounds i8, ptr %t13, i64 %t14
  %t16 = load i8, ptr %t15, align 1
  %t17 = sext i8 %t16 to i32
  %t18 = add nsw i32 %t12, %t17
  %t19 = load ptr, ptr %v11, align 8
  %t20 = sext i32 4 to i64
  %t21 = getelementptr inbounds i8, ptr %t19, i64 %t20
  %t22 = load i8, ptr %t21, align 1
  %t23 = sext i8 %t22 to i32
  %t24 = add nsw i32 %t18, %t23
  %t25 = load ptr, ptr %v11, align 8
  %t26 = sext i32 5 to i64
  %t27 = getelementptr inbounds i8, ptr %t25, i64 %t26
  %t28 = load i8, ptr %t27, align 1
  %t29 = sext i8 %t28 to i32
  %t30 = mul nsw i32 %t29, 1000
  %t31 = add nsw i32 %t24, %t30
  ret i32 %t31
}

define dso_local i32 @"?wide@@YAHAEAY04$$CB_W@Z"(ptr %a0) {
L0:
  %v13 = alloca ptr, align 8
  store ptr %a0, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 2
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i16, ptr %t3, align 2
  %t5 = load ptr, ptr %v13, align 8
  %t6 = sext i32 3 to i64
  %t7 = mul i64 %t6, 2
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i16, ptr %t8, align 2
  %t10 = zext i16 %t9 to i32
  %t11 = mul nsw i32 %t10, 100
  %t12 = zext i16 %t4 to i32
  %t13 = add nsw i32 %t12, %t11
  %t14 = load ptr, ptr %v13, align 8
  %t15 = sext i32 4 to i64
  %t16 = mul i64 %t15, 2
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load i16, ptr %t17, align 2
  %t19 = zext i16 %t18 to i32
  %t20 = mul nsw i32 %t19, 1000
  %t21 = add nsw i32 %t13, %t20
  ret i32 %t21
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [6 x i8], align 1
  %m1 = alloca [6 x i8], align 1
  %m2 = alloca [6 x i8], align 1
  %m3 = alloca [6 x i8], align 1
  %m4 = alloca [6 x i8], align 1
  %m5 = alloca [6 x i8], align 1
  %m6 = alloca [10 x i8], align 2
  %m7 = alloca [1 x i8], align 1
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %v32 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  %v36 = alloca [16 x i8], align 8
  %v37 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 6, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 @.str.2, i64 3, i1 false)
  store ptr %m0, ptr %v30, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m1, i8 0, i64 6, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m1, ptr align 1 @.str.3, i64 4, i1 false)
  store ptr %m1, ptr %v31, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m2, i8 0, i64 6, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m2, ptr align 1 @.str.4, i64 3, i1 false)
  store ptr %m2, ptr %v32, align 8
  %t0 = load ptr, ptr %v32, align 8
  %t1 = sext i32 4 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = trunc i32 3 to i8
  store i8 %t3, ptr %t2, align 1
  %t4 = load atomic i32, ptr @"static.33.0.guard" unordered, align 4
  %t5 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp sgt i32 %t4, %t6
  br i1 %t7, label %L1, label %L3
L1:
  call void @_Init_thread_header(ptr @"static.33.0.guard")
  %t8 = load atomic i32, ptr @"static.33.0.guard" unordered, align 4
  %t9 = icmp eq i32 %t8, -1
  br i1 %t9, label %L2, label %L3
L2:
  %v33 = getelementptr inbounds i8, ptr @"static.33.0", i64 0
  call void @llvm.memset.p0.i64(ptr align 1 @"static.33.0.rt1", i8 0, i64 9, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 @"static.33.0.rt1", ptr align 1 @.str.5, i64 7, i1 false)
  store ptr @"static.33.0.rt1", ptr %v33, align 8
  call void @_Init_thread_footer(ptr @"static.33.0.guard")
  br label %L3
L3:
  store ptr @.str.6, ptr %v34, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %m3, i8 0, i64 6, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m3, ptr align 1 @.str.7, i64 3, i1 false)
  store ptr %m3, ptr %v35, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v36, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %m4, i8 0, i64 6, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m4, ptr align 1 @.str.8, i64 5, i1 false)
  store ptr %m4, ptr %v36, align 8
  %t10 = getelementptr inbounds i8, ptr %v36, i64 8
  store i32 5, ptr %t10, align 4
  %t11 = load ptr, ptr %v30, align 8
  %t12 = sext i32 1 to i64
  %t13 = getelementptr inbounds i8, ptr %t11, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = load ptr, ptr %v30, align 8
  %t16 = sext i32 3 to i64
  %t17 = getelementptr inbounds i8, ptr %t15, i64 %t16
  %t18 = load i8, ptr %t17, align 1
  %t19 = sext i8 %t14 to i32
  %t20 = sext i8 %t18 to i32
  %t21 = add nsw i32 %t19, %t20
  %t22 = load ptr, ptr %v30, align 8
  %t23 = sext i32 5 to i64
  %t24 = getelementptr inbounds i8, ptr %t22, i64 %t23
  %t25 = load i8, ptr %t24, align 1
  %t26 = sext i8 %t25 to i32
  %t27 = mul nsw i32 %t26, 1000
  %t28 = add nsw i32 %t21, %t27
  %t29 = load ptr, ptr %v31, align 8
  %t30 = sext i32 2 to i64
  %t31 = getelementptr inbounds i8, ptr %t29, i64 %t30
  %t32 = load i8, ptr %t31, align 1
  %t33 = sext i8 %t32 to i32
  %t34 = add nsw i32 %t28, %t33
  %t35 = load ptr, ptr %v31, align 8
  %t36 = sext i32 5 to i64
  %t37 = getelementptr inbounds i8, ptr %t35, i64 %t36
  %t38 = load i8, ptr %t37, align 1
  %t39 = sext i8 %t38 to i32
  %t40 = mul nsw i32 %t39, 100
  %t41 = add nsw i32 %t34, %t40
  %t42 = load ptr, ptr %v32, align 8
  %t43 = sext i32 1 to i64
  %t44 = getelementptr inbounds i8, ptr %t42, i64 %t43
  %t45 = load i8, ptr %t44, align 1
  %t46 = sext i8 %t45 to i32
  %t47 = add nsw i32 %t41, %t46
  %t48 = load ptr, ptr %v32, align 8
  %t49 = sext i32 4 to i64
  %t50 = getelementptr inbounds i8, ptr %t48, i64 %t49
  %t51 = load i8, ptr %t50, align 1
  %t52 = sext i8 %t51 to i32
  %t53 = add nsw i32 %t47, %t52
  %t54 = load ptr, ptr %v32, align 8
  %t55 = sext i32 5 to i64
  %t56 = getelementptr inbounds i8, ptr %t54, i64 %t55
  %t57 = load i8, ptr %t56, align 1
  %t58 = sext i8 %t57 to i32
  %t59 = mul nsw i32 %t58, 1000
  %t60 = add nsw i32 %t53, %t59
  store i32 %t60, ptr %v37, align 4
  %t61 = load i32, ptr %v37, align 4
  %t62 = mul nsw i32 %t61, 3
  call void @llvm.memset.p0.i64(ptr align 1 %m5, i8 0, i64 6, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m5, ptr align 1 @.str.9, i64 3, i1 false)
  %t63 = call i32 @"?text@@YAHAEAY05$$CBD@Z"(ptr %m5)
  %t64 = add nsw i32 %t62, %t63
  call void @llvm.memset.p0.i64(ptr align 2 %m6, i8 0, i64 10, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 2 %m6, ptr align 2 @.str.10, i64 4, i1 false)
  %t65 = call i32 @"?wide@@YAHAEAY04$$CB_W@Z"(ptr %m6)
  %t66 = add nsw i32 %t64, %t65
  store i32 %t66, ptr %v37, align 4
  %t67 = load i32, ptr %v37, align 4
  %t68 = mul nsw i32 %t67, 3
  %t69 = load ptr, ptr %v36, align 8
  %t70 = sext i32 3 to i64
  %t71 = getelementptr inbounds i8, ptr %t69, i64 %t70
  %t72 = load i8, ptr %t71, align 1
  %t73 = sext i8 %t72 to i32
  %t74 = add nsw i32 %t68, %t73
  %t75 = load ptr, ptr %v36, align 8
  %t76 = sext i32 5 to i64
  %t77 = getelementptr inbounds i8, ptr %t75, i64 %t76
  %t78 = load i8, ptr %t77, align 1
  %t79 = sext i8 %t78 to i32
  %t80 = mul nsw i32 %t79, 1000
  %t81 = add nsw i32 %t74, %t80
  %t82 = load ptr, ptr @"static.33.0", align 8
  %t83 = sext i32 5 to i64
  %t84 = getelementptr inbounds i8, ptr %t82, i64 %t83
  %t85 = load i8, ptr %t84, align 1
  %t86 = sext i8 %t85 to i32
  %t87 = add nsw i32 %t81, %t86
  %t88 = load ptr, ptr @"static.33.0", align 8
  %t89 = sext i32 7 to i64
  %t90 = getelementptr inbounds i8, ptr %t88, i64 %t89
  %t91 = load i8, ptr %t90, align 1
  %t92 = sext i8 %t91 to i32
  %t93 = mul nsw i32 %t92, 100
  %t94 = add nsw i32 %t87, %t93
  %t95 = load ptr, ptr @"static.33.0", align 8
  %t96 = sext i32 8 to i64
  %t97 = getelementptr inbounds i8, ptr %t95, i64 %t96
  %t98 = load i8, ptr %t97, align 1
  %t99 = sext i8 %t98 to i32
  %t100 = mul nsw i32 %t99, 10
  %t101 = add nsw i32 %t94, %t100
  %t102 = load ptr, ptr %v34, align 8
  %t103 = sext i32 3 to i64
  %t104 = getelementptr inbounds i8, ptr %t102, i64 %t103
  %t105 = load i8, ptr %t104, align 1
  %t106 = sext i8 %t105 to i32
  %t107 = add nsw i32 %t101, %t106
  %t108 = load ptr, ptr %v35, align 8
  %t109 = sext i32 1 to i64
  %t110 = getelementptr inbounds i8, ptr %t108, i64 %t109
  %t111 = load i8, ptr %t110, align 1
  %t112 = sext i8 %t111 to i32
  %t113 = add nsw i32 %t107, %t112
  %t114 = load ptr, ptr %v35, align 8
  %t115 = sext i32 4 to i64
  %t116 = getelementptr inbounds i8, ptr %t114, i64 %t115
  %t117 = load i8, ptr %t116, align 1
  %t118 = sext i8 %t117 to i32
  %t119 = mul nsw i32 %t118, 100
  %t120 = add nsw i32 %t113, %t119
  store i32 %t120, ptr %v37, align 4
  %t121 = load i32, ptr %v37, align 4
  %t122 = mul nsw i32 %t121, 3
  %t123 = load i8, ptr %m7, align 1
  %t124 = call i32 @"??$generic@UEight@@@@YAHUEight@@@Z"(i8 %t123)
  %t125 = add nsw i32 %t122, %t124
  %t126 = load ptr, ptr @"?global@@3AEAY06$$CBDEA", align 8
  %t127 = sext i32 1 to i64
  %t128 = getelementptr inbounds i8, ptr %t126, i64 %t127
  %t129 = load i8, ptr %t128, align 1
  %t130 = sext i8 %t129 to i32
  %t131 = add nsw i32 %t125, %t130
  %t132 = load ptr, ptr @"?global@@3AEAY06$$CBDEA", align 8
  %t133 = sext i32 3 to i64
  %t134 = getelementptr inbounds i8, ptr %t132, i64 %t133
  %t135 = load i8, ptr %t134, align 1
  %t136 = sext i8 %t135 to i32
  %t137 = mul nsw i32 %t136, 100
  %t138 = add nsw i32 %t131, %t137
  %t139 = load ptr, ptr @"?global@@3AEAY06$$CBDEA", align 8
  %t140 = sext i32 6 to i64
  %t141 = getelementptr inbounds i8, ptr %t139, i64 %t140
  %t142 = load i8, ptr %t141, align 1
  %t143 = sext i8 %t142 to i32
  %t144 = mul nsw i32 %t143, 1000
  %t145 = add nsw i32 %t138, %t144
  %t146 = load ptr, ptr @"?same@@3AEAY02$$CBDEA", align 8
  %t147 = sext i32 1 to i64
  %t148 = getelementptr inbounds i8, ptr %t146, i64 %t147
  %t149 = load i8, ptr %t148, align 1
  %t150 = sext i8 %t149 to i32
  %t151 = add nsw i32 %t145, %t150
  store i32 %t151, ptr %v37, align 4
  %t152 = load i32, ptr %v37, align 4
  ret i32 %t152
}

define linkonce_odr dso_local i32 @"??$generic@UEight@@@@YAHUEight@@@Z"(i8 %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 1
  %v20 = alloca [1 x i8], align 1
  %v23 = alloca ptr, align 8
  store i8 %a0, ptr %v20, align 1
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 8, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %m0, ptr align 1 @.str.11, i64 2, i1 false)
  store ptr %m0, ptr %v23, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = sext i32 0 to i64
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = load ptr, ptr %v23, align 8
  %t5 = sext i32 1 to i64
  %t6 = getelementptr inbounds i8, ptr %t4, i64 %t5
  %t7 = load i8, ptr %t6, align 1
  %t8 = sext i8 %t3 to i32
  %t9 = sext i8 %t7 to i32
  %t10 = add nsw i32 %t8, %t9
  %t11 = load ptr, ptr %v23, align 8
  %t12 = sext i32 7 to i64
  %t13 = getelementptr inbounds i8, ptr %t11, i64 %t12
  %t14 = load i8, ptr %t13, align 1
  %t15 = sext i8 %t14 to i32
  %t16 = mul nsw i32 %t15, 100
  %t17 = add nsw i32 %t10, %t16
  ret i32 %t17
}

$"??$generic@UEight@@@@YAHUEight@@@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@.str.0 = private unnamed_addr constant [3 x i8] c"gl\00", align 1

@.str.1 = private unnamed_addr constant [3 x i8] c"gl\00", align 1

@.str.2 = private unnamed_addr constant [3 x i8] c"xy\00", align 1

@.str.3 = private unnamed_addr constant [4 x i8] c"xyz\00", align 1

@.str.4 = private unnamed_addr constant [3 x i8] c"xy\00", align 1

@.str.5 = private unnamed_addr constant [7 x i8] c"static\00", align 1

@.str.6 = private unnamed_addr constant [5 x i8] c"open\00", align 1

@.str.7 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.8 = private unnamed_addr constant [5 x i8] c"hold\00", align 1

@.str.9 = private unnamed_addr constant [3 x i8] c"mn\00", align 1

@.str.10 = private unnamed_addr constant [2 x i16] [i16 107, i16 0], align 2

@.str.11 = private unnamed_addr constant [2 x i8] c"q\00", align 1

@"static.33.0" = internal global ptr null, align 8

@"static.33.0.guard" = internal global i32 0, align 4

@"static.33.0.rt1" = internal global [9 x i8] zeroinitializer, align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

