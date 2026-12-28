target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?room@@3PADA" = internal global [8192 x i8] zeroinitializer, align 64

@"?same@@3HC" = internal global i32 0, align 4

@"?h@@3IA" = internal global i32 7, align 4

define dso_local ptr @"??_U@YAPEAX_KPEAX@Z"(i64 %a0, ptr %a1) {
L0:
  %v12 = alloca i64, align 8
  %v13 = alloca ptr, align 8
  store i64 %a0, ptr %v12, align 8
  store ptr %a1, ptr %v13, align 8
  %t0 = load ptr, ptr %v13, align 8
  ret ptr %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v45 = alloca i32, align 4
  %v46 = alloca ptr, align 8
  %v47 = alloca i32, align 4
  %v48 = alloca ptr, align 8
  %v49 = alloca i32, align 4
  %v50 = alloca ptr, align 8
  %v51 = alloca i32, align 4
  %v52 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca [2 x [12 x i8]], align 4
  store i32 7, ptr @"?h@@3IA", align 4
  %t0 = load atomic volatile i32, ptr @"?same@@3HC" acquire, align 4
  %t1 = add nsw i32 %t0, 5
  store i32 %t1, ptr %v45, align 4
  %t2 = load i32, ptr %v45, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = mul i64 %t3, 20
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PADA", i8 0, i64 60, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PADA", i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PADA", i8 0, i64 8, i1 false)
  %t5 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 8
  store i32 0, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 12
  %t7 = trunc i32 8 to i8
  store i8 %t7, ptr %t6, align 1
  %t8 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 16
  store i32 2, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 20
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t9, i8 0, i64 8, i1 false)
  store i32 3, ptr %t9, align 4
  %t10 = getelementptr inbounds i8, ptr %t9, i64 8
  store i32 0, ptr %t10, align 4
  %t11 = getelementptr inbounds i8, ptr %t9, i64 12
  %t12 = trunc i32 8 to i8
  store i8 %t12, ptr %t11, align 1
  %t13 = getelementptr inbounds i8, ptr %t9, i64 16
  store i32 2, ptr %t13, align 4
  %t14 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 40
  call void @llvm.memset.p0.i64(ptr align 4 %t14, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t14, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t14, i8 0, i64 8, i1 false)
  store i32 3, ptr %t14, align 4
  %t15 = getelementptr inbounds i8, ptr %t14, i64 4
  store i32 4, ptr %t15, align 4
  %t16 = getelementptr inbounds i8, ptr %t14, i64 8
  store i32 0, ptr %t16, align 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 12
  %t18 = trunc i32 8 to i8
  store i8 %t18, ptr %t17, align 1
  %t19 = getelementptr inbounds i8, ptr %t14, i64 16
  store i32 2, ptr %t19, align 4
  store i64 3, ptr %m0, align 8
  br label %L1
L1:
  %t20 = load i64, ptr %m0, align 8
  %t21 = icmp ult i64 %t20, %t3
  br i1 %t21, label %L2, label %L3
L2:
  %t22 = getelementptr inbounds [20 x i8], ptr @"?room@@3PADA", i64 %t20
  call void @llvm.memset.p0.i64(ptr align 1 %t22, i8 0, i64 20, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t22, i8 0, i64 8, i1 false)
  %t23 = getelementptr inbounds i8, ptr %t22, i64 8
  store i32 0, ptr %t23, align 4
  %t24 = getelementptr inbounds i8, ptr %t22, i64 12
  %t25 = trunc i32 8 to i8
  store i8 %t25, ptr %t24, align 1
  %t26 = getelementptr inbounds i8, ptr %t22, i64 16
  store i32 2, ptr %t26, align 4
  %t27 = add i64 %t20, 1
  store i64 %t27, ptr %m0, align 8
  br label %L1
L3:
  store ptr @"?room@@3PADA", ptr %v46, align 8
  store i32 0, ptr %v47, align 4
  br label %L4
L4:
  %t28 = load i32, ptr %v47, align 4
  %t29 = load i32, ptr %v45, align 4
  %t30 = icmp slt i32 %t28, %t29
  br i1 %t30, label %L5, label %L7
L5:
  %t31 = load ptr, ptr %v46, align 8
  %t32 = load i32, ptr %v47, align 4
  %t33 = sext i32 %t32 to i64
  %t34 = mul i64 %t33, 20
  %t35 = getelementptr inbounds i8, ptr %t31, i64 %t34
  call void @"?take@@YAXAEBUT2@@@Z"(ptr %t35)
  br label %L6
L6:
  %t36 = load i32, ptr %v47, align 4
  %t37 = add nsw i32 %t36, 1
  store i32 %t37, ptr %v47, align 4
  br label %L4
L7:
  %t38 = load i32, ptr %v45, align 4
  %t39 = sext i32 %t38 to i64
  %t40 = mul i64 %t39, 12
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PADA", i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PADA", i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PADA", i8 0, i64 8, i1 false)
  store i32 1, ptr @"?room@@3PADA", align 4
  %t41 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 4
  store i32 2, ptr %t41, align 4
  %t42 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 8
  store i32 3, ptr %t42, align 4
  %t43 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t43, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t43, i8 0, i64 8, i1 false)
  store i32 4, ptr %t43, align 4
  %t44 = sub i64 %t40, 24
  %t45 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 24
  call void @llvm.memset.p0.i64(ptr align 1 %t45, i8 0, i64 %t44, i1 false)
  store ptr @"?room@@3PADA", ptr %v48, align 8
  store i32 0, ptr %v49, align 4
  br label %L8
L8:
  %t46 = load i32, ptr %v49, align 4
  %t47 = load i32, ptr %v45, align 4
  %t48 = icmp slt i32 %t46, %t47
  br i1 %t48, label %L9, label %L11
L9:
  %t49 = load ptr, ptr %v48, align 8
  %t50 = load i32, ptr %v49, align 4
  %t51 = sext i32 %t50 to i64
  %t52 = mul i64 %t51, 12
  %t53 = getelementptr inbounds i8, ptr %t49, i64 %t52
  call void @"?take@@YAXAEBUQ@@@Z"(ptr %t53)
  br label %L10
L10:
  %t54 = load i32, ptr %v49, align 4
  %t55 = add nsw i32 %t54, 1
  store i32 %t55, ptr %v49, align 4
  br label %L8
L11:
  %t56 = load i32, ptr %v45, align 4
  %t57 = sext i32 %t56 to i64
  %t58 = mul i64 %t57, 12
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PADA", i8 0, i64 36, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PADA", i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PADA", i8 0, i64 8, i1 false)
  store i32 1, ptr @"?room@@3PADA", align 4
  %t59 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 4
  store i32 2, ptr %t59, align 4
  %t60 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 8
  store i32 3, ptr %t60, align 4
  %t61 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t61, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t61, i8 0, i64 8, i1 false)
  store i32 4, ptr %t61, align 4
  %t62 = getelementptr inbounds i8, ptr %t61, i64 4
  store i32 5, ptr %t62, align 4
  %t63 = getelementptr inbounds i8, ptr %t61, i64 8
  store i32 6, ptr %t63, align 4
  %t64 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 24
  call void @llvm.memset.p0.i64(ptr align 4 %t64, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t64, i8 0, i64 8, i1 false)
  store i32 7, ptr %t64, align 4
  %t65 = sub i64 %t58, 36
  %t66 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 36
  call void @llvm.memset.p0.i64(ptr align 1 %t66, i8 0, i64 %t65, i1 false)
  store ptr @"?room@@3PADA", ptr %v50, align 8
  store i32 0, ptr %v51, align 4
  br label %L12
L12:
  %t67 = load i32, ptr %v51, align 4
  %t68 = load i32, ptr %v45, align 4
  %t69 = icmp slt i32 %t67, %t68
  br i1 %t69, label %L13, label %L15
L13:
  %t70 = load ptr, ptr %v50, align 8
  %t71 = load i32, ptr %v51, align 4
  %t72 = sext i32 %t71 to i64
  %t73 = mul i64 %t72, 12
  %t74 = getelementptr inbounds i8, ptr %t70, i64 %t73
  call void @"?take@@YAXAEBUQ@@@Z"(ptr %t74)
  br label %L14
L14:
  %t75 = load i32, ptr %v51, align 4
  %t76 = add nsw i32 %t75, 1
  store i32 %t76, ptr %v51, align 4
  br label %L12
L15:
  %t77 = load i32, ptr %v45, align 4
  %t78 = sext i32 %t77 to i64
  %t79 = mul i64 %t78, 28
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PADA", i8 0, i64 56, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PADA", i8 0, i64 28, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PADA", i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?room@@3PADA", i8 0, i64 8, i1 false)
  store i32 1, ptr @"?room@@3PADA", align 4
  %t80 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 4
  store i32 2, ptr %t80, align 4
  %t81 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 8
  store i32 3, ptr %t81, align 4
  %t82 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t82, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t82, i8 0, i64 8, i1 false)
  store i32 4, ptr %t82, align 4
  %t83 = getelementptr inbounds i8, ptr %t82, i64 4
  store i32 5, ptr %t83, align 4
  %t84 = getelementptr inbounds i8, ptr %t82, i64 8
  store i32 6, ptr %t84, align 4
  %t85 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 24
  store i32 7, ptr %t85, align 4
  %t86 = getelementptr inbounds i8, ptr @"?room@@3PADA", i64 28
  call void @llvm.memset.p0.i64(ptr align 4 %t86, i8 0, i64 28, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t86, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t86, i8 0, i64 8, i1 false)
  store i32 8, ptr %t86, align 4
  %t87 = getelementptr inbounds i8, ptr %t86, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t87, i8 0, i64 8, i1 false)
  %t88 = getelementptr inbounds i8, ptr %t87, i64 8
  store i32 0, ptr %t88, align 4
  store i64 2, ptr %m1, align 8
  br label %L16
L16:
  %t89 = load i64, ptr %m1, align 8
  %t90 = icmp ult i64 %t89, %t78
  br i1 %t90, label %L17, label %L18
L17:
  %t91 = getelementptr inbounds [28 x i8], ptr @"?room@@3PADA", i64 %t89
  call void @llvm.memset.p0.i64(ptr align 1 %t91, i8 0, i64 28, i1 false)
  %t92 = getelementptr inbounds i8, ptr %t91, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t92, i8 0, i64 8, i1 false)
  %t93 = getelementptr inbounds i8, ptr %t92, i64 8
  store i32 0, ptr %t93, align 4
  %t94 = add i64 %t89, 1
  store i64 %t94, ptr %m1, align 8
  br label %L16
L18:
  store ptr @"?room@@3PADA", ptr %v52, align 8
  store i32 0, ptr %v53, align 4
  br label %L19
L19:
  %t95 = load i32, ptr %v53, align 4
  %t96 = load i32, ptr %v45, align 4
  %t97 = icmp slt i32 %t95, %t96
  br i1 %t97, label %L20, label %L22
L20:
  %t98 = load ptr, ptr %v52, align 8
  %t99 = load i32, ptr %v53, align 4
  %t100 = sext i32 %t99 to i64
  %t101 = mul i64 %t100, 28
  %t102 = getelementptr inbounds i8, ptr %t98, i64 %t101
  call void @"?take@@YAXAEBUQ@@@Z"(ptr %t102)
  %t103 = load ptr, ptr %v52, align 8
  %t104 = load i32, ptr %v53, align 4
  %t105 = sext i32 %t104 to i64
  %t106 = mul i64 %t105, 28
  %t107 = getelementptr inbounds i8, ptr %t103, i64 %t106
  %t108 = getelementptr inbounds i8, ptr %t107, i64 12
  call void @"?take@@YAXAEBUT1@@@Z"(ptr %t108)
  %t109 = load ptr, ptr %v52, align 8
  %t110 = load i32, ptr %v53, align 4
  %t111 = sext i32 %t110 to i64
  %t112 = mul i64 %t111, 28
  %t113 = getelementptr inbounds i8, ptr %t109, i64 %t112
  %t114 = getelementptr inbounds i8, ptr %t113, i64 24
  %t115 = load i32, ptr %t114, align 4
  call void @"?note@@YAXH@Z"(i32 %t115)
  br label %L21
L21:
  %t116 = load i32, ptr %v53, align 4
  %t117 = add nsw i32 %t116, 1
  store i32 %t117, ptr %v53, align 4
  br label %L19
L22:
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v54, i8 0, i64 8, i1 false)
  store i32 1, ptr %v54, align 4
  %t118 = getelementptr inbounds i8, ptr %v54, i64 4
  store i32 2, ptr %t118, align 4
  %t119 = getelementptr inbounds i8, ptr %v54, i64 8
  store i32 3, ptr %t119, align 4
  %t120 = getelementptr inbounds i8, ptr %v54, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t120, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t120, i8 0, i64 8, i1 false)
  store i32 4, ptr %t120, align 4
  %t121 = udiv i64 24, 12
  %t122 = trunc i64 %t121 to i32
  call void @"?note@@YAXH@Z"(i32 %t122)
  %t123 = load i32, ptr @"?h@@3IA", align 4
  %t124 = urem i32 %t123, 100000007
  ret i32 %t124
}

define internal void @"?take@@YAXAEBUT2@@@Z"(ptr %a0) {
L0:
  %v40 = alloca ptr, align 8
  store ptr %a0, ptr %v40, align 8
  %t0 = load ptr, ptr %v40, align 8
  call void @"?take@@YAXAEBUT1@@@Z"(ptr %t0)
  %t1 = load ptr, ptr %v40, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 12
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  call void @"?note@@YAXH@Z"(i32 %t4)
  %t5 = load ptr, ptr %v40, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 16
  %t7 = load i32, ptr %t6, align 4
  call void @"?note@@YAXH@Z"(i32 %t7)
  ret void
}

define internal void @"?take@@YAXAEBUQ@@@Z"(ptr %a0) {
L0:
  %v42 = alloca ptr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %v42, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"?note@@YAXH@Z"(i32 %t1)
  %t2 = load ptr, ptr %v42, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  call void @"?note@@YAXH@Z"(i32 %t4)
  %t5 = load ptr, ptr %v42, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  call void @"?note@@YAXH@Z"(i32 %t7)
  ret void
}

define internal void @"?take@@YAXAEBUT1@@@Z"(ptr %a0) {
L0:
  %v38 = alloca ptr, align 8
  store ptr %a0, ptr %v38, align 8
  %t0 = load ptr, ptr %v38, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  call void @"?note@@YAXH@Z"(i32 %t4)
  %t5 = load ptr, ptr %v38, align 8
  %t6 = sext i32 1 to i64
  %t7 = mul i64 %t6, 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  call void @"?note@@YAXH@Z"(i32 %t9)
  %t10 = load ptr, ptr %v38, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load i32, ptr %t11, align 4
  call void @"?note@@YAXH@Z"(i32 %t12)
  ret void
}

define internal void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v36 = alloca i32, align 4
  store i32 %a0, ptr %v36, align 4
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v36, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?h@@3IA", align 4
  ret void
}

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

