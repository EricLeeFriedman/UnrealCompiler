target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3PAHA" = dso_local global [24 x i8] c"\07\00\00\00\07\00\00\00\03\00\00\00\04\00\00\00\00\00\00\00\01\00\00\00", align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v25 = alloca [8 x i32], align 4
  %v26 = alloca [28 x i8], align 4
  %v27 = alloca [4 x [8 x i8]], align 4
  %v28 = alloca i32, align 4
  %v29 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v25, i8 0, i64 32, i1 false)
  store i32 5, ptr %v25, align 4
  %t0 = getelementptr inbounds i8, ptr %v25, i64 4
  store i32 5, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v25, i64 8
  store i32 5, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v25, i64 12
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v25, i64 16
  store i32 5, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v25, i64 20
  store i32 5, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %v25, i64 24
  store i32 5, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %v25, i64 28
  store i32 5, ptr %t6, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 28, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v26, i8 0, i64 24, i1 false)
  store i32 0, ptr %v26, align 4
  %t7 = getelementptr inbounds i8, ptr %v26, i64 4
  store i32 4, ptr %t7, align 4
  %t8 = getelementptr inbounds i8, ptr %v26, i64 8
  store i32 4, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v26, i64 24
  store i32 6, ptr %t9, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 32, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v27, i8 0, i64 8, i1 false)
  store i32 1, ptr %v27, align 4
  %t10 = getelementptr inbounds i8, ptr %v27, i64 4
  store i32 2, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %v27, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t11, i8 0, i64 8, i1 false)
  store i32 1, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  store i32 2, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %v27, i64 16
  call void @llvm.memset.p0.i64(ptr align 4 %t13, i8 0, i64 8, i1 false)
  store i32 1, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr %t13, i64 4
  store i32 2, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %v27, i64 24
  call void @llvm.memset.p0.i64(ptr align 4 %t15, i8 0, i64 8, i1 false)
  store i32 3, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %t15, i64 4
  store i32 4, ptr %t16, align 4
  store i32 0, ptr %v28, align 4
  store ptr %v25, ptr %m0, align 8
  %t17 = getelementptr inbounds i8, ptr %v25, i64 32
  store ptr %t17, ptr %m1, align 8
  br label %L1
L1:
  %t18 = load ptr, ptr %m0, align 8
  %t19 = load ptr, ptr %m1, align 8
  %t20 = icmp ne ptr %t18, %t19
  br i1 %t20, label %L2, label %L4
L2:
  %t21 = load ptr, ptr %m0, align 8
  %t22 = load i32, ptr %t21, align 4
  store i32 %t22, ptr %v29, align 4
  %t23 = load i32, ptr %v29, align 4
  %t24 = load i32, ptr %v28, align 4
  %t25 = add nsw i32 %t24, %t23
  store i32 %t25, ptr %v28, align 4
  br label %L3
L3:
  %t26 = load ptr, ptr %m0, align 8
  %t27 = getelementptr inbounds i8, ptr %t26, i64 4
  store ptr %t27, ptr %m0, align 8
  br label %L1
L4:
  %t28 = sext i32 6 to i64
  %t29 = mul i64 %t28, 4
  %t30 = icmp eq i64 24, %t29
  br i1 %t30, label %L5, label %L6
L5:
  %t31 = sext i32 0 to i64
  %t32 = mul i64 %t31, 4
  %t33 = getelementptr inbounds i8, ptr @"?g@@3PAHA", i64 %t32
  %t34 = load i32, ptr %t33, align 4
  %t35 = icmp eq i32 %t34, 7
  br label %L6
L6:
  %t36 = phi i1 [ false, %L4 ], [ %t35, %L5 ]
  br i1 %t36, label %L7, label %L8
L7:
  %t37 = sext i32 1 to i64
  %t38 = mul i64 %t37, 4
  %t39 = getelementptr inbounds i8, ptr @"?g@@3PAHA", i64 %t38
  %t40 = load i32, ptr %t39, align 4
  %t41 = icmp eq i32 %t40, 7
  br label %L8
L8:
  %t42 = phi i1 [ false, %L6 ], [ %t41, %L7 ]
  br i1 %t42, label %L9, label %L10
L9:
  %t43 = sext i32 2 to i64
  %t44 = mul i64 %t43, 4
  %t45 = getelementptr inbounds i8, ptr @"?g@@3PAHA", i64 %t44
  %t46 = load i32, ptr %t45, align 4
  %t47 = icmp eq i32 %t46, 3
  br label %L10
L10:
  %t48 = phi i1 [ false, %L8 ], [ %t47, %L9 ]
  br i1 %t48, label %L11, label %L12
L11:
  %t49 = sext i32 3 to i64
  %t50 = mul i64 %t49, 4
  %t51 = getelementptr inbounds i8, ptr @"?g@@3PAHA", i64 %t50
  %t52 = load i32, ptr %t51, align 4
  %t53 = icmp eq i32 %t52, 4
  br label %L12
L12:
  %t54 = phi i1 [ false, %L10 ], [ %t53, %L11 ]
  br i1 %t54, label %L13, label %L14
L13:
  %t55 = sext i32 4 to i64
  %t56 = mul i64 %t55, 4
  %t57 = getelementptr inbounds i8, ptr @"?g@@3PAHA", i64 %t56
  %t58 = load i32, ptr %t57, align 4
  %t59 = icmp eq i32 %t58, 0
  br label %L14
L14:
  %t60 = phi i1 [ false, %L12 ], [ %t59, %L13 ]
  br i1 %t60, label %L15, label %L16
L15:
  %t61 = sext i32 5 to i64
  %t62 = mul i64 %t61, 4
  %t63 = getelementptr inbounds i8, ptr @"?g@@3PAHA", i64 %t62
  %t64 = load i32, ptr %t63, align 4
  %t65 = icmp eq i32 %t64, 1
  br label %L16
L16:
  %t66 = phi i1 [ false, %L14 ], [ %t65, %L15 ]
  br i1 %t66, label %L17, label %L18
L17:
  %t67 = load i32, ptr %v28, align 4
  %t68 = icmp eq i32 %t67, 36
  br label %L18
L18:
  %t69 = phi i1 [ false, %L16 ], [ %t68, %L17 ]
  br i1 %t69, label %L19, label %L20
L19:
  %t70 = sext i32 0 to i64
  %t71 = mul i64 %t70, 4
  %t72 = getelementptr inbounds i8, ptr %v26, i64 %t71
  %t73 = load i32, ptr %t72, align 4
  %t74 = icmp eq i32 %t73, 0
  br label %L20
L20:
  %t75 = phi i1 [ false, %L18 ], [ %t74, %L19 ]
  br i1 %t75, label %L21, label %L22
L21:
  %t76 = sext i32 1 to i64
  %t77 = mul i64 %t76, 4
  %t78 = getelementptr inbounds i8, ptr %v26, i64 %t77
  %t79 = load i32, ptr %t78, align 4
  %t80 = icmp eq i32 %t79, 4
  br label %L22
L22:
  %t81 = phi i1 [ false, %L20 ], [ %t80, %L21 ]
  br i1 %t81, label %L23, label %L24
L23:
  %t82 = sext i32 2 to i64
  %t83 = mul i64 %t82, 4
  %t84 = getelementptr inbounds i8, ptr %v26, i64 %t83
  %t85 = load i32, ptr %t84, align 4
  %t86 = icmp eq i32 %t85, 4
  br label %L24
L24:
  %t87 = phi i1 [ false, %L22 ], [ %t86, %L23 ]
  br i1 %t87, label %L25, label %L26
L25:
  %t88 = getelementptr inbounds i8, ptr %v26, i64 24
  %t89 = load i32, ptr %t88, align 4
  %t90 = icmp eq i32 %t89, 6
  br label %L26
L26:
  %t91 = phi i1 [ false, %L24 ], [ %t90, %L25 ]
  br i1 %t91, label %L27, label %L28
L27:
  %t92 = sext i32 2 to i64
  %t93 = mul i64 %t92, 8
  %t94 = getelementptr inbounds i8, ptr %v27, i64 %t93
  %t95 = getelementptr inbounds i8, ptr %t94, i64 4
  %t96 = load i32, ptr %t95, align 4
  %t97 = icmp eq i32 %t96, 2
  br label %L28
L28:
  %t98 = phi i1 [ false, %L26 ], [ %t97, %L27 ]
  br i1 %t98, label %L29, label %L30
L29:
  %t99 = sext i32 3 to i64
  %t100 = mul i64 %t99, 8
  %t101 = getelementptr inbounds i8, ptr %v27, i64 %t100
  %t102 = load i32, ptr %t101, align 4
  %t103 = icmp eq i32 %t102, 3
  br label %L30
L30:
  %t104 = phi i1 [ false, %L28 ], [ %t103, %L29 ]
  br i1 %t104, label %L31, label %L32
L31:
  %t105 = call i32 @"??$sum@H@@YAHXZ"()
  %t106 = icmp eq i32 %t105, 92220
  br label %L32
L32:
  %t107 = phi i1 [ false, %L30 ], [ %t106, %L31 ]
  br i1 %t107, label %L33, label %L34
L33:
  %t108 = call i32 @"??$sum@J@@YAHXZ"()
  %t109 = icmp eq i32 %t108, 92220
  br label %L34
L34:
  %t110 = phi i1 [ false, %L32 ], [ %t109, %L33 ]
  br i1 %t110, label %L35, label %L36
L35:
  br label %L37
L36:
  br label %L37
L37:
  %t111 = phi i32 [ 0, %L35 ], [ 1, %L36 ]
  ret i32 %t111
}

define linkonce_odr dso_local i32 @"??$sum@H@@YAHXZ"() comdat {
L0:
  %v23 = alloca [5 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 20, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v23, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v23, i64 8
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v23, i64 12
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v23, i64 16
  store i32 9, ptr %t3, align 4
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v23, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v23, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t7, %t12
  %t14 = sext i32 2 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %v23, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t13, %t18
  %t20 = sext i32 3 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %v23, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 1000
  %t25 = add nsw i32 %t19, %t24
  %t26 = sext i32 4 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %v23, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 %t29, 10000
  %t31 = add nsw i32 %t25, %t30
  ret i32 %t31
}

$"??$sum@H@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$sum@J@@YAHXZ"() comdat {
L0:
  %v23 = alloca [5 x i32], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v23, i8 0, i64 20, i1 false)
  %t0 = getelementptr inbounds i8, ptr %v23, i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v23, i64 8
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v23, i64 12
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v23, i64 16
  store i32 9, ptr %t3, align 4
  %t4 = sext i32 0 to i64
  %t5 = mul i64 %t4, 4
  %t6 = getelementptr inbounds i8, ptr %v23, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 1 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr %v23, i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = add nsw i32 %t7, %t12
  %t14 = sext i32 2 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %v23, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 100
  %t19 = add nsw i32 %t13, %t18
  %t20 = sext i32 3 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %v23, i64 %t21
  %t23 = load i32, ptr %t22, align 4
  %t24 = mul nsw i32 %t23, 1000
  %t25 = add nsw i32 %t19, %t24
  %t26 = sext i32 4 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %v23, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 %t29, 10000
  %t31 = add nsw i32 %t25, %t30
  ret i32 %t31
}

$"??$sum@J@@YAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

