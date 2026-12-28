target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"g_r" = dso_local global [28 x i8] c"\01\00\00\00\02\00\00\00\00\00\00\00\04\00\00\00\07\00\00\00hi\00\00\00\00\00\00", align 4

@"g_arr" = dso_local global [24 x i8] c"\07\00\00\00\07\00\00\00\03\00\00\00\04\00\00\00\00\00\00\00\01\00\00\00", align 16

@"g_pts" = dso_local global [32 x i8] c"\00\00\00\00\00\00\00\00\08\00\00\00\09\00\00\00\08\00\00\00\01\00\00\00\08\00\00\00\09\00\00\00", align 16

@"g_u" = dso_local global [4 x i8] c"\00\00\C0?", align 4

@"g_a" = dso_local global [16 x i8] c"\00\00\00\00\03\00\00\00\00q\00\00\0B\00\00\00", align 4

@"g_bits" = dso_local global [8 x i8] c"\01\09\00\00\00\00\00\00", align 4

@"g_names" = dso_local global <{ [8 x i8], ptr, [8 x i8], ptr }> <{ [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @.str.1, [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @.str.2 }>, align 16

@"g_grid" = dso_local global [36 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\05\00\00\00\06\00\00\00\07\00\00\00\00\00\00\00", align 16

define dso_local i32 @"run"() {
L0:
  %m0 = alloca [28 x i8], align 4
  %m1 = alloca [28 x i8], align 4
  %v58 = alloca i32, align 4
  %v59 = alloca i32, align 4
  %v60 = alloca i32, align 4
  %v61 = alloca [28 x i8], align 4
  %v62 = alloca [4 x i32], align 4
  %v63 = alloca [3 x [8 x i8]], align 4
  %v64 = alloca i32, align 4
  %v65 = alloca [4 x i8], align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 @"g_r", i64 28, i1 false)
  %t0 = call i32 @"sum_r"(ptr %m0)
  store i32 %t0, ptr %v58, align 4
  %t1 = load i32, ptr %v58, align 4
  %t2 = mul nsw i32 %t1, 31
  %t3 = udiv i64 24, 4
  %t4 = trunc i64 %t3 to i32
  %t5 = call i32 @"mix"(ptr @"g_arr", i32 %t4)
  %t6 = add nsw i32 %t2, %t5
  %t7 = trunc i64 24 to i32
  %t8 = add nsw i32 %t6, %t7
  store i32 %t8, ptr %v58, align 4
  store i32 0, ptr %v59, align 4
  br label %L1
L1:
  %t9 = load i32, ptr %v59, align 4
  %t10 = icmp slt i32 %t9, 4
  br i1 %t10, label %L2, label %L4
L2:
  %t11 = load i32, ptr %v58, align 4
  %t12 = mul nsw i32 %t11, 7
  %t13 = load i32, ptr %v59, align 4
  %t14 = sext i32 %t13 to i64
  %t15 = mul i64 %t14, 8
  %t16 = getelementptr inbounds i8, ptr @"g_pts", i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 10
  %t19 = add nsw i32 %t12, %t18
  %t20 = load i32, ptr %v59, align 4
  %t21 = sext i32 %t20 to i64
  %t22 = mul i64 %t21, 8
  %t23 = getelementptr inbounds i8, ptr @"g_pts", i64 %t22
  %t24 = getelementptr inbounds i8, ptr %t23, i64 4
  %t25 = load i32, ptr %t24, align 4
  %t26 = add nsw i32 %t19, %t25
  store i32 %t26, ptr %v58, align 4
  br label %L3
L3:
  %t27 = load i32, ptr %v59, align 4
  %t28 = add nsw i32 %t27, 1
  store i32 %t28, ptr %v59, align 4
  br label %L1
L4:
  %t29 = load i32, ptr %v58, align 4
  %t30 = mul nsw i32 %t29, 31
  %t31 = load i32, ptr @"g_u", align 4
  %t32 = add nsw i32 %t30, %t31
  store i32 %t32, ptr %v58, align 4
  %t33 = load i32, ptr %v58, align 4
  %t34 = mul nsw i32 %t33, 31
  %t35 = load i32, ptr @"g_a", align 4
  %t36 = add nsw i32 %t34, %t35
  %t37 = getelementptr inbounds i8, ptr @"g_a", i64 4
  %t38 = load i16, ptr %t37, align 2
  %t39 = sext i16 %t38 to i32
  %t40 = add nsw i32 %t36, %t39
  %t41 = getelementptr inbounds i8, ptr @"g_a", i64 9
  %t42 = load i8, ptr %t41, align 1
  %t43 = sext i8 %t42 to i32
  %t44 = add nsw i32 %t40, %t43
  %t45 = getelementptr inbounds i8, ptr @"g_a", i64 12
  %t46 = load i32, ptr %t45, align 4
  %t47 = add nsw i32 %t44, %t46
  store i32 %t47, ptr %v58, align 4
  %t48 = load i32, ptr %v58, align 4
  %t49 = mul nsw i32 %t48, 31
  %t50 = load i8, ptr @"g_bits", align 1
  %t51 = trunc i8 %t50 to i3
  %t52 = sext i3 %t51 to i32
  %t53 = add nsw i32 %t49, %t52
  %t54 = getelementptr inbounds i8, ptr @"g_bits", i64 1
  %t55 = load i8, ptr %t54, align 1
  %t56 = trunc i8 %t55 to i4
  %t57 = sext i4 %t56 to i32
  %t58 = add nsw i32 %t53, %t57
  %t59 = getelementptr inbounds i8, ptr @"g_bits", i64 4
  %t60 = load i32, ptr %t59, align 4
  %t61 = add nsw i32 %t58, %t60
  store i32 %t61, ptr %v58, align 4
  %t62 = load i32, ptr %v58, align 4
  %t63 = mul nsw i32 %t62, 31
  %t64 = udiv i64 32, 8
  %t65 = trunc i64 %t64 to i32
  %t66 = add nsw i32 %t63, %t65
  %t67 = sext i32 0 to i64
  %t68 = mul i64 %t67, 8
  %t69 = getelementptr inbounds i8, ptr @"g_names", i64 %t68
  %t70 = load ptr, ptr %t69, align 8
  %t71 = icmp eq ptr %t70, null
  %t72 = zext i1 %t71 to i32
  %t73 = add nsw i32 %t66, %t72
  %t74 = sext i32 3 to i64
  %t75 = mul i64 %t74, 8
  %t76 = getelementptr inbounds i8, ptr @"g_names", i64 %t75
  %t77 = load ptr, ptr %t76, align 8
  %t78 = sext i32 1 to i64
  %t79 = getelementptr inbounds i8, ptr %t77, i64 %t78
  %t80 = load i8, ptr %t79, align 1
  %t81 = sext i8 %t80 to i32
  %t82 = add nsw i32 %t73, %t81
  store i32 %t82, ptr %v58, align 4
  store i32 0, ptr %v60, align 4
  br label %L5
L5:
  %t83 = load i32, ptr %v60, align 4
  %t84 = icmp slt i32 %t83, 9
  br i1 %t84, label %L6, label %L8
L6:
  %t85 = load i32, ptr %v58, align 4
  %t86 = mul nsw i32 %t85, 3
  %t87 = load i32, ptr %v60, align 4
  %t88 = sdiv i32 %t87, 3
  %t89 = sext i32 %t88 to i64
  %t90 = mul i64 %t89, 12
  %t91 = getelementptr inbounds i8, ptr @"g_grid", i64 %t90
  %t92 = load i32, ptr %v60, align 4
  %t93 = srem i32 %t92, 3
  %t94 = sext i32 %t93 to i64
  %t95 = mul i64 %t94, 4
  %t96 = getelementptr inbounds i8, ptr %t91, i64 %t95
  %t97 = load i32, ptr %t96, align 4
  %t98 = add nsw i32 %t86, %t97
  store i32 %t98, ptr %v58, align 4
  br label %L7
L7:
  %t99 = load i32, ptr %v60, align 4
  %t100 = add nsw i32 %t99, 1
  store i32 %t100, ptr %v60, align 4
  br label %L5
L8:
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 28, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v61, i8 0, i64 8, i1 false)
  store i32 zeroinitializer, ptr %v61, align 4
  %t101 = getelementptr inbounds i8, ptr %v61, i64 4
  store i32 10, ptr %t101, align 4
  %t102 = getelementptr inbounds i8, ptr %v61, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t102, i8 0, i64 8, i1 false)
  %t103 = getelementptr inbounds i8, ptr %v61, i64 16
  store i32 3, ptr %t103, align 4
  %t104 = getelementptr inbounds i8, ptr %v61, i64 20
  call void @llvm.memset.p0.i64(ptr align 1 %t104, i8 0, i64 8, i1 false)
  store i8 0, ptr %t104, align 1
  %t105 = getelementptr inbounds i8, ptr %t104, i64 1
  %t106 = trunc i32 113 to i8
  store i8 %t106, ptr %t105, align 1
  %t107 = load i32, ptr %v58, align 4
  %t108 = mul nsw i32 %t107, 31
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v61, i64 28, i1 false)
  %t109 = call i32 @"sum_r"(ptr %m1)
  %t110 = add nsw i32 %t108, %t109
  store i32 %t110, ptr %v58, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v62, i8 0, i64 16, i1 false)
  store i32 0, ptr %v62, align 4
  %t111 = getelementptr inbounds i8, ptr %v62, i64 4
  store i32 5, ptr %t111, align 4
  %t112 = getelementptr inbounds i8, ptr %v62, i64 8
  store i32 5, ptr %t112, align 4
  %t113 = getelementptr inbounds i8, ptr %v62, i64 12
  store i32 2, ptr %t113, align 4
  %t114 = load i32, ptr %v58, align 4
  %t115 = mul nsw i32 %t114, 31
  %t116 = udiv i64 16, 4
  %t117 = trunc i64 %t116 to i32
  %t118 = call i32 @"mix"(ptr %v62, i32 %t117)
  %t119 = add nsw i32 %t115, %t118
  store i32 %t119, ptr %v58, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v63, i8 0, i64 8, i1 false)
  store i32 1, ptr %v63, align 4
  %t120 = getelementptr inbounds i8, ptr %v63, i64 4
  store i32 2, ptr %t120, align 4
  %t121 = getelementptr inbounds i8, ptr %v63, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t121, i8 0, i64 8, i1 false)
  %t122 = getelementptr inbounds i8, ptr %v63, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t122, i8 0, i64 8, i1 false)
  store i32 zeroinitializer, ptr %t122, align 4
  %t123 = getelementptr inbounds i8, ptr %t122, i64 4
  store i32 4, ptr %t123, align 4
  store i32 0, ptr %v64, align 4
  br label %L9
L9:
  %t124 = load i32, ptr %v64, align 4
  %t125 = icmp slt i32 %t124, 3
  br i1 %t125, label %L10, label %L12
L10:
  %t126 = load i32, ptr %v58, align 4
  %t127 = mul nsw i32 %t126, 7
  %t128 = load i32, ptr %v64, align 4
  %t129 = sext i32 %t128 to i64
  %t130 = mul i64 %t129, 8
  %t131 = getelementptr inbounds i8, ptr %v63, i64 %t130
  %t132 = load i32, ptr %t131, align 4
  %t133 = mul nsw i32 %t132, 10
  %t134 = add nsw i32 %t127, %t133
  %t135 = load i32, ptr %v64, align 4
  %t136 = sext i32 %t135 to i64
  %t137 = mul i64 %t136, 8
  %t138 = getelementptr inbounds i8, ptr %v63, i64 %t137
  %t139 = getelementptr inbounds i8, ptr %t138, i64 4
  %t140 = load i32, ptr %t139, align 4
  %t141 = add nsw i32 %t134, %t140
  store i32 %t141, ptr %v58, align 4
  br label %L11
L11:
  %t142 = load i32, ptr %v64, align 4
  %t143 = add nsw i32 %t142, 1
  store i32 %t143, ptr %v64, align 4
  br label %L9
L12:
  call void @llvm.memset.p0.i64(ptr align 4 %v65, i8 0, i64 4, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v65, i8 0, i64 4, i1 false)
  %t144 = trunc i32 1 to i8
  store i8 %t144, ptr %v65, align 1
  %t145 = getelementptr inbounds i8, ptr %v65, i64 1
  %t146 = trunc i32 2 to i8
  store i8 %t146, ptr %t145, align 1
  %t147 = load i32, ptr %v58, align 4
  %t148 = mul nsw i32 %t147, 31
  %t149 = load i32, ptr %v65, align 4
  %t150 = add nsw i32 %t148, %t149
  store i32 %t150, ptr %v58, align 4
  %t151 = load i32, ptr %v58, align 4
  ret i32 %t151
}

define internal i32 @"sum_r"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v42, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 2, %t4
  %t6 = add nsw i32 %t1, %t5
  %t7 = load ptr, ptr %v42, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = mul nsw i32 3, %t9
  %t11 = add nsw i32 %t6, %t10
  %t12 = load ptr, ptr %v42, align 8
  %t13 = getelementptr inbounds i8, ptr %t12, i64 8
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  %t15 = load i32, ptr %t14, align 4
  %t16 = mul nsw i32 5, %t15
  %t17 = add nsw i32 %t11, %t16
  %t18 = load ptr, ptr %v42, align 8
  %t19 = getelementptr inbounds i8, ptr %t18, i64 16
  %t20 = load i32, ptr %t19, align 4
  %t21 = mul nsw i32 7, %t20
  %t22 = add nsw i32 %t17, %t21
  %t23 = load ptr, ptr %v42, align 8
  %t24 = getelementptr inbounds i8, ptr %t23, i64 20
  %t25 = sext i32 0 to i64
  %t26 = getelementptr inbounds i8, ptr %t24, i64 %t25
  %t27 = load i8, ptr %t26, align 1
  %t28 = sext i8 %t27 to i32
  %t29 = add nsw i32 %t22, %t28
  %t30 = load ptr, ptr %v42, align 8
  %t31 = getelementptr inbounds i8, ptr %t30, i64 20
  %t32 = sext i32 1 to i64
  %t33 = getelementptr inbounds i8, ptr %t31, i64 %t32
  %t34 = load i8, ptr %t33, align 1
  %t35 = sext i8 %t34 to i32
  %t36 = add nsw i32 %t29, %t35
  ret i32 %t36
}

define internal i32 @"mix"(ptr %a0, i32 %a1) {
L0:
  %v44 = alloca ptr, align 8
  %v45 = alloca i32, align 4
  %v47 = alloca i32, align 4
  %v48 = alloca i32, align 4
  store ptr %a0, ptr %v44, align 8
  store i32 %a1, ptr %v45, align 4
  store i32 0, ptr %v47, align 4
  store i32 0, ptr %v48, align 4
  br label %L1
L1:
  %t0 = load i32, ptr %v48, align 4
  %t1 = load i32, ptr %v45, align 4
  %t2 = icmp slt i32 %t0, %t1
  br i1 %t2, label %L2, label %L4
L2:
  %t3 = load i32, ptr %v47, align 4
  %t4 = mul nsw i32 %t3, 3
  %t5 = load ptr, ptr %v44, align 8
  %t6 = load i32, ptr %v48, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t5, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t4, %t10
  store i32 %t11, ptr %v47, align 4
  br label %L3
L3:
  %t12 = load i32, ptr %v48, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %v48, align 4
  br label %L1
L4:
  %t14 = load i32, ptr %v47, align 4
  ret i32 %t14
}

@.str.0 = private unnamed_addr constant [3 x i8] c"hi\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"one\00", align 1

@.str.2 = private unnamed_addr constant [6 x i8] c"three\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

