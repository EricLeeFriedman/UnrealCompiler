target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?object@@3US@@A" = dso_local global <{ ptr, [8 x i8] }> <{ ptr @"??_7S@@6B@", [8 x i8] c"\00\00\00\00\00\00\00\00" }>, align 8

@"?a@@3USet@@B" = internal constant <{ [8 x i8], ptr, [8 x i8], ptr }> <{ [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @"?last@T@@QEBAHXZ", [8 x i8] c"\00\00\00\00\FF\FF\FF\FF", ptr @"?last@T@@QEBAHXZ" }>, align 8

@"?b@@3UMade@@B" = internal constant <{ [8 x i8], ptr }> <{ [8 x i8] c"\0C\00\00\00\00\00\00\00", ptr @"?two@S@@QEBAHXZ" }>, align 8

@"?c@@3UMade@@B" = internal constant <{ [8 x i8], ptr }> <{ [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"?two@S@@QEBAHXZ" }>, align 8

@"?none@@3UMade@@B" = internal constant [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

@"?bound@@3UBound@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @"?object@@3US@@A", [8 x i8] c"\0C\00\00\00\00\00\00\00" }>, align 8

@"?derived@@3UOfDerived@@B" = internal constant [8 x i8] c"\04\00\00\00\08\00\00\00", align 4

@"?several@@3PAUSet@@A" = dso_local global <{ [24 x i8], ptr, [32 x i8] }> <{ [24 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\FF\FF\FF\FF", ptr @"?last@T@@QEBAHXZ", [32 x i8] c"\04\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\FF\FF\FF\FF\00\00\00\00\00\00\00\00\00\00\00\00" }>, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v71 = alloca [8 x i8], align 4
  %v72 = alloca [16 x i8], align 8
  %v73 = alloca [12 x i8], align 4
  %v74 = alloca [32 x i8], align 8
  %v75 = alloca [16 x i8], align 8
  %v76 = alloca [16 x i8], align 8
  %v77 = alloca i32, align 4
  %v78 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v71, i8 0, i64 8, i1 false)
  store i32 5, ptr %v71, align 4
  %t0 = getelementptr inbounds i8, ptr %v71, i64 4
  store i32 6, ptr %t0, align 4
  store ptr @"??_7S@@6B@", ptr %v72, align 8
  %t1 = getelementptr inbounds i8, ptr %v72, i64 8
  store i32 11, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v72, i64 12
  store i32 12, ptr %t2, align 4
  store i32 1, ptr %v73, align 4
  %t3 = getelementptr inbounds i8, ptr %v73, i64 4
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v73, i64 8
  store i32 3, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr @"?object@@3US@@A", i64 12
  store i32 77, ptr %t5, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v74, ptr align 8 @.const.0, i64 32, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v75, ptr align 8 @.const.1, i64 16, i1 false)
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v76, ptr align 8 @.const.2, i64 16, i1 false)
  store i32 41343, ptr %v77, align 4
  %t6 = load i32, ptr %v74, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds i8, ptr %v71, i64 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %v74, i64 8
  %t11 = load ptr, ptr %t10, align 8
  %t12 = call i32 %t11(ptr %v71)
  %t13 = mul nsw i32 %t12, 2
  %t14 = add nsw i32 %t9, %t13
  %t15 = getelementptr inbounds i8, ptr %v74, i64 16
  %t16 = sext i32 1 to i64
  %t17 = mul i64 %t16, 4
  %t18 = getelementptr inbounds i8, ptr %t15, i64 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = icmp eq i32 %t19, -1
  %t21 = zext i1 %t20 to i32
  %t22 = mul nsw i32 %t21, 3
  %t23 = add nsw i32 %t14, %t22
  %t24 = getelementptr inbounds i8, ptr %v74, i64 16
  %t25 = sext i32 0 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = sext i32 %t28 to i64
  %t30 = getelementptr inbounds i8, ptr %v71, i64 %t29
  %t31 = load i32, ptr %t30, align 4
  %t32 = mul nsw i32 %t31, 5
  %t33 = add nsw i32 %t23, %t32
  %t34 = getelementptr inbounds i8, ptr %v74, i64 24
  %t35 = load ptr, ptr %t34, align 8
  %t36 = call i32 %t35(ptr %v71)
  %t37 = mul nsw i32 %t36, 7
  %t38 = add nsw i32 %t33, %t37
  store i32 %t38, ptr %v78, align 4
  %t39 = load i32, ptr %v78, align 4
  %t40 = mul nsw i32 %t39, 3
  %t41 = load i32, ptr %v75, align 4
  %t42 = sext i32 %t41 to i64
  %t43 = getelementptr inbounds i8, ptr %v72, i64 %t42
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t40, %t44
  %t46 = getelementptr inbounds i8, ptr %v75, i64 8
  %t47 = load ptr, ptr %t46, align 8
  %t48 = call i32 %t47(ptr %v72)
  %t49 = mul nsw i32 %t48, 2
  %t50 = add nsw i32 %t45, %t49
  %t51 = load i32, ptr %v76, align 4
  %t52 = icmp eq i32 %t51, 0
  %t53 = zext i1 %t52 to i32
  %t54 = mul nsw i32 %t53, 3
  %t55 = add nsw i32 %t50, %t54
  %t56 = getelementptr inbounds i8, ptr %v76, i64 8
  %t57 = load ptr, ptr %t56, align 8
  %t58 = icmp eq ptr %t57, null
  %t59 = zext i1 %t58 to i32
  %t60 = mul nsw i32 %t59, 5
  %t61 = add nsw i32 %t55, %t60
  %t62 = load i32, ptr %v77, align 4
  %t63 = add nsw i32 %t61, %t62
  %t64 = call i32 @"?steps@@YAHXZ"()
  %t65 = add nsw i32 %t63, %t64
  store i32 %t65, ptr %v78, align 4
  %t66 = load i32, ptr %v78, align 4
  %t67 = mul nsw i32 %t66, 3
  %t68 = load i32, ptr @"?a@@3USet@@B", align 4
  %t69 = sext i32 %t68 to i64
  %t70 = getelementptr inbounds i8, ptr %v71, i64 %t69
  %t71 = load i32, ptr %t70, align 4
  %t72 = add nsw i32 %t67, %t71
  %t73 = getelementptr inbounds i8, ptr @"?a@@3USet@@B", i64 8
  %t74 = load ptr, ptr %t73, align 8
  %t75 = call i32 %t74(ptr %v71)
  %t76 = mul nsw i32 %t75, 2
  %t77 = add nsw i32 %t72, %t76
  %t78 = load i32, ptr @"?b@@3UMade@@B", align 4
  %t79 = sext i32 %t78 to i64
  %t80 = getelementptr inbounds i8, ptr %v72, i64 %t79
  %t81 = load i32, ptr %t80, align 4
  %t82 = add nsw i32 %t77, %t81
  %t83 = load i32, ptr @"?c@@3UMade@@B", align 4
  %t84 = icmp eq i32 %t83, 0
  %t85 = zext i1 %t84 to i32
  %t86 = mul nsw i32 %t85, 3
  %t87 = add nsw i32 %t82, %t86
  %t88 = getelementptr inbounds i8, ptr @"?c@@3UMade@@B", i64 8
  %t89 = load ptr, ptr %t88, align 8
  %t90 = call i32 %t89(ptr %v72)
  %t91 = add nsw i32 %t87, %t90
  %t92 = getelementptr inbounds i8, ptr @"?none@@3UMade@@B", i64 8
  %t93 = load ptr, ptr %t92, align 8
  %t94 = icmp eq ptr %t93, null
  %t95 = zext i1 %t94 to i32
  %t96 = mul nsw i32 %t95, 5
  %t97 = add nsw i32 %t91, %t96
  store i32 %t97, ptr %v78, align 4
  %t98 = load i32, ptr %v78, align 4
  %t99 = mul nsw i32 %t98, 3
  %t100 = load ptr, ptr @"?bound@@3UBound@@B", align 8
  %t101 = getelementptr inbounds i8, ptr @"?bound@@3UBound@@B", i64 8
  %t102 = load i32, ptr %t101, align 4
  %t103 = sext i32 %t102 to i64
  %t104 = getelementptr inbounds i8, ptr %t100, i64 %t103
  %t105 = load i32, ptr %t104, align 4
  %t106 = add nsw i32 %t99, %t105
  %t107 = sext i32 4 to i64
  %t108 = getelementptr inbounds i8, ptr %v73, i64 %t107
  %t109 = load i32, ptr %t108, align 4
  %t110 = add nsw i32 %t106, %t109
  %t111 = load i32, ptr @"?derived@@3UOfDerived@@B", align 4
  %t112 = sext i32 %t111 to i64
  %t113 = getelementptr inbounds i8, ptr %v73, i64 %t112
  %t114 = load i32, ptr %t113, align 4
  %t115 = add nsw i32 %t110, %t114
  %t116 = getelementptr inbounds i8, ptr @"?derived@@3UOfDerived@@B", i64 4
  %t117 = load i32, ptr %t116, align 4
  %t118 = sext i32 %t117 to i64
  %t119 = getelementptr inbounds i8, ptr %v73, i64 %t118
  %t120 = load i32, ptr %t119, align 4
  %t121 = add nsw i32 %t115, %t120
  store i32 %t121, ptr %v78, align 4
  %t122 = load i32, ptr %v78, align 4
  %t123 = mul nsw i32 %t122, 3
  %t124 = sext i32 0 to i64
  %t125 = mul i64 %t124, 32
  %t126 = getelementptr inbounds i8, ptr @"?several@@3PAUSet@@A", i64 %t125
  %t127 = load i32, ptr %t126, align 4
  %t128 = sext i32 %t127 to i64
  %t129 = getelementptr inbounds i8, ptr %v71, i64 %t128
  %t130 = load i32, ptr %t129, align 4
  %t131 = add nsw i32 %t123, %t130
  %t132 = sext i32 0 to i64
  %t133 = mul i64 %t132, 32
  %t134 = getelementptr inbounds i8, ptr @"?several@@3PAUSet@@A", i64 %t133
  %t135 = getelementptr inbounds i8, ptr %t134, i64 8
  %t136 = load ptr, ptr %t135, align 8
  %t137 = icmp eq ptr %t136, null
  %t138 = zext i1 %t137 to i32
  %t139 = mul nsw i32 %t138, 2
  %t140 = add nsw i32 %t131, %t139
  %t141 = sext i32 0 to i64
  %t142 = mul i64 %t141, 32
  %t143 = getelementptr inbounds i8, ptr @"?several@@3PAUSet@@A", i64 %t142
  %t144 = getelementptr inbounds i8, ptr %t143, i64 24
  %t145 = load ptr, ptr %t144, align 8
  %t146 = call i32 %t145(ptr %v71)
  %t147 = add nsw i32 %t140, %t146
  %t148 = sext i32 1 to i64
  %t149 = mul i64 %t148, 32
  %t150 = getelementptr inbounds i8, ptr @"?several@@3PAUSet@@A", i64 %t149
  %t151 = getelementptr inbounds i8, ptr %t150, i64 24
  %t152 = load ptr, ptr %t151, align 8
  %t153 = icmp eq ptr %t152, null
  %t154 = zext i1 %t153 to i32
  %t155 = mul nsw i32 %t154, 3
  %t156 = add nsw i32 %t147, %t155
  %t157 = srem i32 %t156, 1000003
  ret i32 %t157
}

define linkonce_odr dso_local i32 @"?last@T@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?last@T@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?two@S@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 12
  %t2 = load i32, ptr %t1, align 4
  %t3 = mul nsw i32 %t2, 2
  ret i32 %t3
}

$"?two@S@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?steps@@YAHXZ"() comdat {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %v57 = alloca [32 x i8], align 8
  %v58 = alloca [8 x i8], align 4
  %v59 = alloca i32, align 4
  %v60 = alloca [32 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v57, i8 0, i64 32, i1 false)
  store i32 -1, ptr %v57, align 4
  %t0 = getelementptr inbounds i8, ptr %v57, i64 16
  store i32 -1, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %v57, i64 20
  store i32 -1, ptr %t1, align 4
  %t2 = call i32 @"?choose@@YAPEQT@@HH@Z"(i32 1)
  store i32 %t2, ptr %v57, align 4
  %t3 = getelementptr inbounds i8, ptr %v57, i64 8
  store ptr @"?last@T@@QEBAHXZ", ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %v57, i64 24
  store ptr @"?last@T@@QEBAHXZ", ptr %t4, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %v58, i8 0, i64 8, i1 false)
  store i32 3, ptr %v58, align 4
  %t5 = getelementptr inbounds i8, ptr %v58, i64 4
  store i32 4, ptr %t5, align 4
  %t6 = load i32, ptr %v57, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v58, i64 8, i1 false)
  %t7 = load i64, ptr %m0, align 4
  %t8 = call i32 @"?read@@YAHUT@@PEQ1@H@Z"(i64 %t7, i32 %t6)
  store i32 %t8, ptr %v59, align 4
  %t9 = load i32, ptr %v59, align 4
  %t10 = mul nsw i32 %t9, 10
  %t11 = getelementptr inbounds i8, ptr %v57, i64 16
  %t12 = sext i32 0 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr %t11, i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = icmp eq i32 %t15, -1
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t10, %t17
  store i32 %t18, ptr %v59, align 4
  %t19 = getelementptr inbounds i8, ptr %v57, i64 16
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 4
  %t22 = getelementptr inbounds i8, ptr %t19, i64 %t21
  store i32 0, ptr %t22, align 4
  %t23 = load i32, ptr %v59, align 4
  %t24 = mul nsw i32 %t23, 10
  %t25 = getelementptr inbounds i8, ptr %v57, i64 16
  %t26 = sext i32 1 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = sext i32 %t29 to i64
  %t31 = getelementptr inbounds i8, ptr %v58, i64 %t30
  %t32 = load i32, ptr %t31, align 4
  %t33 = add nsw i32 %t24, %t32
  store i32 %t33, ptr %v59, align 4
  %t34 = load i32, ptr %v59, align 4
  %t35 = mul nsw i32 %t34, 10
  %t36 = getelementptr inbounds i8, ptr %v57, i64 8
  %t37 = load ptr, ptr %t36, align 8
  %t38 = call i32 %t37(ptr %v58)
  %t39 = add nsw i32 %t35, %t38
  store i32 %t39, ptr %v59, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v60, ptr align 8 %v57, i64 32, i1 false)
  store i32 -1, ptr %v60, align 4
  %t40 = getelementptr inbounds i8, ptr %v57, i64 8
  store ptr null, ptr %t40, align 8
  %t41 = load i32, ptr %v59, align 4
  %t42 = mul nsw i32 %t41, 10
  %t43 = load i32, ptr %v60, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v58, i64 8, i1 false)
  %t44 = load i64, ptr %m1, align 4
  %t45 = call i32 @"?read@@YAHUT@@PEQ1@H@Z"(i64 %t44, i32 %t43)
  %t46 = add nsw i32 %t42, %t45
  %t47 = load i32, ptr %v60, align 4
  %t48 = icmp eq i32 %t47, -1
  %t49 = zext i1 %t48 to i32
  %t50 = add nsw i32 %t46, %t49
  %t51 = getelementptr inbounds i8, ptr %v57, i64 24
  %t52 = load ptr, ptr %t51, align 8
  %t53 = icmp eq ptr %t52, @"?last@T@@QEBAHXZ"
  %t54 = zext i1 %t53 to i32
  %t55 = add nsw i32 %t50, %t54
  %t56 = getelementptr inbounds i8, ptr %v57, i64 8
  %t57 = load ptr, ptr %t56, align 8
  %t58 = icmp ne ptr %t57, null
  %t59 = xor i1 %t58, true
  %t60 = zext i1 %t59 to i32
  %t61 = add nsw i32 %t55, %t60
  %t62 = getelementptr inbounds i8, ptr %v57, i64 16
  %t63 = sext i32 1 to i64
  %t64 = mul i64 %t63, 4
  %t65 = getelementptr inbounds i8, ptr %t62, i64 %t64
  %t66 = load i32, ptr %t65, align 4
  %t67 = icmp eq i32 %t66, 0
  %t68 = zext i1 %t67 to i32
  %t69 = add nsw i32 %t61, %t68
  ret i32 %t69
}

$"?steps@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?choose@@YAPEQT@@HH@Z"(i32 %a0) comdat {
L0:
  %v51 = alloca i32, align 4
  store i32 %a0, ptr %v51, align 4
  %t0 = call zeroext i1 @"?compiling@@YA_NXZ"()
  br i1 %t0, label %L1, label %L2
L1:
  %t1 = load i32, ptr %v51, align 4
  %t2 = icmp ne i32 %t1, 0
  br i1 %t2, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t3 = phi i32 [ 4, %L4 ], [ 0, %L5 ]
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi i32 [ %t3, %L6 ], [ -1, %L2 ]
  ret i32 %t4
}

$"?choose@@YAPEQT@@HH@Z" = comdat any

define linkonce_odr dso_local i32 @"?read@@YAHUT@@PEQ1@H@Z"(i64 %a0, i32 %a1) comdat {
L0:
  %v53 = alloca [8 x i8], align 4
  %v54 = alloca i32, align 4
  store i64 %a0, ptr %v53, align 4
  store i32 %a1, ptr %v54, align 4
  %t0 = load i32, ptr %v54, align 4
  %t1 = icmp ne i32 %t0, -1
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v54, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %v53, i64 %t3
  %t5 = load i32, ptr %t4, align 4
  br label %L3
L2:
  %t6 = sub nsw i32 0, 1
  br label %L3
L3:
  %t7 = phi i32 [ %t5, %L1 ], [ %t6, %L2 ]
  ret i32 %t7
}

$"?read@@YAHUT@@PEQ1@H@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"?compiling@@YA_NXZ"() comdat {
L0:
  ret i1 false
}

$"?compiling@@YA_NXZ" = comdat any

@"??_7S@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?three@S@@UEBAHXZ"], comdat, align 8

$"??_7S@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?three@S@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"?three@S@@UEBAHXZ" = comdat any

@.const.0 = private unnamed_addr constant <{ [8 x i8], ptr, [8 x i8], ptr }> <{ [8 x i8] c"\04\00\00\00\00\00\00\00", ptr @"?last@T@@QEBAHXZ", [8 x i8] c"\00\00\00\00\FF\FF\FF\FF", ptr @"?last@T@@QEBAHXZ" }>, align 8

@.const.1 = private unnamed_addr constant <{ [8 x i8], ptr }> <{ [8 x i8] c"\0C\00\00\00\00\00\00\00", ptr @"?two@S@@QEBAHXZ" }>, align 8

@.const.2 = private unnamed_addr constant [16 x i8] c"\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", align 8

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

