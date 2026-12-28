target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?g@@3QBUD@@B" = internal constant <{ ptr, [8 x i8], ptr, [24 x i8], ptr, [8 x i8], ptr, [24 x i8] }> <{ ptr @"??_7D@@6BA@@@", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??_7D@@6BC@@@", [24 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00", ptr @"??_7D@@6BA@@@", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??_7D@@6BC@@@", [24 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00" }>, align 16

@"?gg@@3QAY01$$CBUD@@A" = internal global <{ ptr, [8 x i8], ptr, [24 x i8], ptr, [8 x i8], ptr, [24 x i8], ptr, [8 x i8], ptr, [24 x i8], ptr, [8 x i8], ptr, [24 x i8] }> <{ ptr @"??_7D@@6BA@@@", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??_7D@@6BC@@@", [24 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00", ptr @"??_7D@@6BA@@@", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??_7D@@6BC@@@", [24 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00", ptr @"??_7D@@6BA@@@", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??_7D@@6BC@@@", [24 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00", ptr @"??_7D@@6BA@@@", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??_7D@@6BC@@@", [24 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00" }>, align 16

@"?hs@@3QBUH@@B" = internal constant <{ [8 x i8], ptr, [8 x i8], ptr, [24 x i8], ptr, [8 x i8], ptr, [24 x i8], ptr, [8 x i8], ptr, [32 x i8], ptr, [8 x i8], ptr, [24 x i8], ptr, [8 x i8], ptr, [24 x i8], ptr, [8 x i8], ptr, [24 x i8] }> <{ [8 x i8] c"\00\00\00\00\00\00\00\00", ptr @"??_7D@@6BA@@@", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??_7D@@6BC@@@", [24 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00", ptr @"??_7D@@6BA@@@", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??_7D@@6BC@@@", [24 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00", ptr @"??_7D@@6BA@@@", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??_7D@@6BC@@@", [32 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00", ptr @"??_7D@@6BA@@@", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??_7D@@6BC@@@", [24 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00", ptr @"??_7D@@6BA@@@", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??_7D@@6BC@@@", [24 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00", ptr @"??_7D@@6BA@@@", [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"??_7D@@6BC@@@", [24 x i8] c"\02\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\04\00\00\00\00\00\00\00" }>, align 16

@"?reference@@3AEBUB@@EB" = internal constant ptr getelementptr (i8, ptr @"?g@@3QBUD@@B", i64 64), align 8

@"?held@@3QBUP@@B" = internal constant <{ ptr, ptr, ptr, ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?g@@3QBUD@@B", i64 16), ptr getelementptr inbounds (i8, ptr @"?g@@3QBUD@@B", i64 64), ptr getelementptr inbounds (i8, ptr @"?g@@3QBUD@@B", i64 64), ptr getelementptr inbounds (i8, ptr @"?g@@3QBUD@@B", i64 16) }>, align 16

@"?list@@3QBQEBUB@@B" = internal constant <{ ptr, ptr, ptr }> <{ ptr getelementptr (i8, ptr @"?g@@3QBUD@@B", i64 16), ptr getelementptr inbounds (i8, ptr @"?g@@3QBUD@@B", i64 16), ptr getelementptr (i8, ptr @"?g@@3QBUD@@B", i64 64) }>, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %v62 = alloca i32, align 4
  %v63 = alloca [15 x ptr], align 8
  %v64 = alloca ptr, align 8
  store i32 0, ptr %v62, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v63, i8 0, i64 120, i1 false)
  store ptr getelementptr inbounds (i8, ptr @"?g@@3QBUD@@B", i64 64), ptr %v63, align 8
  %t0 = getelementptr inbounds i8, ptr %v63, i64 8
  store ptr getelementptr inbounds (i8, ptr @"?g@@3QBUD@@B", i64 16), ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %v63, i64 16
  store ptr getelementptr inbounds (i8, ptr @"?g@@3QBUD@@B", i64 64), ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v63, i64 24
  store ptr getelementptr inbounds (i8, ptr @"?g@@3QBUD@@B", i64 16), ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %v63, i64 32
  store ptr getelementptr inbounds (i8, ptr @"?g@@3QBUD@@B", i64 48), ptr %t3, align 8
  %t4 = getelementptr inbounds i8, ptr %v63, i64 40
  %t5 = load ptr, ptr @"?reference@@3AEBUB@@EB", align 8
  store ptr %t5, ptr %t4, align 8
  %t6 = getelementptr inbounds i8, ptr %v63, i64 48
  store ptr getelementptr inbounds (i8, ptr @"?g@@3QBUD@@B", i64 64), ptr %t6, align 8
  %t7 = getelementptr inbounds i8, ptr %v63, i64 56
  store ptr getelementptr inbounds (i8, ptr @"?g@@3QBUD@@B", i64 72), ptr %t7, align 8
  %t8 = getelementptr inbounds i8, ptr %v63, i64 64
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 16
  %t11 = getelementptr inbounds i8, ptr @"?held@@3QBUP@@B", i64 %t10
  %t12 = load ptr, ptr %t11, align 8
  store ptr %t12, ptr %t8, align 8
  %t13 = getelementptr inbounds i8, ptr %v63, i64 72
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 16
  %t16 = getelementptr inbounds i8, ptr @"?held@@3QBUP@@B", i64 %t15
  %t17 = getelementptr inbounds i8, ptr %t16, i64 8
  %t18 = load ptr, ptr %t17, align 8
  store ptr %t18, ptr %t13, align 8
  %t19 = getelementptr inbounds i8, ptr %v63, i64 80
  %t20 = sext i32 1 to i64
  %t21 = mul i64 %t20, 16
  %t22 = getelementptr inbounds i8, ptr @"?held@@3QBUP@@B", i64 %t21
  %t23 = load ptr, ptr %t22, align 8
  store ptr %t23, ptr %t19, align 8
  %t24 = getelementptr inbounds i8, ptr %v63, i64 88
  %t25 = sext i32 1 to i64
  %t26 = mul i64 %t25, 16
  %t27 = getelementptr inbounds i8, ptr @"?held@@3QBUP@@B", i64 %t26
  %t28 = getelementptr inbounds i8, ptr %t27, i64 8
  %t29 = load ptr, ptr %t28, align 8
  store ptr %t29, ptr %t24, align 8
  %t30 = getelementptr inbounds i8, ptr %v63, i64 96
  %t31 = sext i32 0 to i64
  %t32 = mul i64 %t31, 8
  %t33 = getelementptr inbounds i8, ptr @"?list@@3QBQEBUB@@B", i64 %t32
  %t34 = load ptr, ptr %t33, align 8
  store ptr %t34, ptr %t30, align 8
  %t35 = getelementptr inbounds i8, ptr %v63, i64 104
  %t36 = sext i32 1 to i64
  %t37 = mul i64 %t36, 8
  %t38 = getelementptr inbounds i8, ptr @"?list@@3QBQEBUB@@B", i64 %t37
  %t39 = load ptr, ptr %t38, align 8
  store ptr %t39, ptr %t35, align 8
  %t40 = getelementptr inbounds i8, ptr %v63, i64 112
  %t41 = sext i32 2 to i64
  %t42 = mul i64 %t41, 8
  %t43 = getelementptr inbounds i8, ptr @"?list@@3QBQEBUB@@B", i64 %t42
  %t44 = load ptr, ptr %t43, align 8
  store ptr %t44, ptr %t40, align 8
  store ptr %v63, ptr %m0, align 8
  %t45 = getelementptr inbounds i8, ptr %v63, i64 120
  store ptr %t45, ptr %m1, align 8
  br label %L1
L1:
  %t46 = load ptr, ptr %m0, align 8
  %t47 = load ptr, ptr %m1, align 8
  %t48 = icmp ne ptr %t46, %t47
  br i1 %t48, label %L2, label %L4
L2:
  %t49 = load ptr, ptr %m0, align 8
  %t50 = load ptr, ptr %t49, align 8
  store ptr %t50, ptr %v64, align 8
  %t51 = load i32, ptr %v62, align 4
  %t52 = mul i32 %t51, 7
  %t53 = load ptr, ptr %v64, align 8
  %t54 = call i32 @"?far@@YAHPEBX0@Z"(ptr %t53, ptr @"?g@@3QBUD@@B")
  %t55 = add i32 %t52, %t54
  store i32 %t55, ptr %v62, align 4
  br label %L3
L3:
  %t56 = load ptr, ptr %m0, align 8
  %t57 = getelementptr inbounds i8, ptr %t56, i64 8
  store ptr %t57, ptr %m0, align 8
  br label %L1
L4:
  %t58 = load i32, ptr %v62, align 4
  %t59 = mul i32 %t58, 7
  %t60 = call i32 @"?far@@YAHPEBX0@Z"(ptr getelementptr inbounds (i8, ptr @"?gg@@3QAY01$$CBUD@@A", i64 112), ptr @"?gg@@3QAY01$$CBUD@@A")
  %t61 = add i32 %t59, %t60
  store i32 %t61, ptr %v62, align 4
  %t62 = load i32, ptr %v62, align 4
  %t63 = mul i32 %t62, 7
  %t64 = call i32 @"?far@@YAHPEBX0@Z"(ptr getelementptr inbounds (i8, ptr @"?gg@@3QAY01$$CBUD@@A", i64 112), ptr @"?gg@@3QAY01$$CBUD@@A")
  %t65 = add i32 %t63, %t64
  store i32 %t65, ptr %v62, align 4
  %t66 = load i32, ptr %v62, align 4
  %t67 = mul i32 %t66, 7
  %t68 = call i32 @"?far@@YAHPEBX0@Z"(ptr getelementptr inbounds (i8, ptr @"?hs@@3QBUH@@B", i64 272), ptr @"?hs@@3QBUH@@B")
  %t69 = add i32 %t67, %t68
  store i32 %t69, ptr %v62, align 4
  %t70 = load i32, ptr %v62, align 4
  %t71 = mul i32 %t70, 7
  %t72 = sext i32 1 to i64
  %t73 = mul i64 %t72, 152
  %t74 = getelementptr inbounds i8, ptr @"?hs@@3QBUH@@B", i64 %t73
  %t75 = getelementptr inbounds i8, ptr %t74, i64 8
  %t76 = sext i32 1 to i64
  %t77 = mul i64 %t76, 48
  %t78 = getelementptr inbounds i8, ptr %t75, i64 %t77
  %t79 = icmp eq ptr %t78, null
  %t80 = getelementptr inbounds i8, ptr %t78, i64 16
  %t81 = select i1 %t79, ptr null, ptr %t80
  %t82 = call i32 @"?far@@YAHPEBX0@Z"(ptr %t81, ptr @"?hs@@3QBUH@@B")
  %t83 = add i32 %t71, %t82
  store i32 %t83, ptr %v62, align 4
  %t84 = load i32, ptr %v62, align 4
  %t85 = and i32 %t84, 16777215
  %t86 = load ptr, ptr getelementptr inbounds (i8, ptr @"?g@@3QBUD@@B", i64 64), align 8
  %t87 = getelementptr inbounds ptr, ptr %t86, i64 0
  %t88 = load ptr, ptr %t87, align 8
  %t89 = call i32 %t88(ptr getelementptr inbounds (i8, ptr @"?g@@3QBUD@@B", i64 64))
  %t90 = add nsw i32 %t85, %t89
  %t91 = load ptr, ptr getelementptr inbounds (i8, ptr @"?g@@3QBUD@@B", i64 16), align 8
  %t92 = getelementptr inbounds ptr, ptr %t91, i64 0
  %t93 = load ptr, ptr %t92, align 8
  %t94 = call i32 %t93(ptr getelementptr inbounds (i8, ptr @"?g@@3QBUD@@B", i64 16))
  %t95 = add nsw i32 %t90, %t94
  %t96 = load ptr, ptr getelementptr inbounds (i8, ptr @"?gg@@3QAY01$$CBUD@@A", i64 112), align 8
  %t97 = getelementptr inbounds ptr, ptr %t96, i64 0
  %t98 = load ptr, ptr %t97, align 8
  %t99 = call i32 %t98(ptr getelementptr inbounds (i8, ptr @"?gg@@3QAY01$$CBUD@@A", i64 112))
  %t100 = add nsw i32 %t95, %t99
  %t101 = load ptr, ptr getelementptr inbounds (i8, ptr @"?gg@@3QAY01$$CBUD@@A", i64 112), align 8
  %t102 = getelementptr inbounds ptr, ptr %t101, i64 0
  %t103 = load ptr, ptr %t102, align 8
  %t104 = call i32 %t103(ptr getelementptr inbounds (i8, ptr @"?gg@@3QAY01$$CBUD@@A", i64 112))
  %t105 = add nsw i32 %t100, %t104
  %t106 = load ptr, ptr getelementptr inbounds (i8, ptr @"?hs@@3QBUH@@B", i64 272), align 8
  %t107 = getelementptr inbounds ptr, ptr %t106, i64 0
  %t108 = load ptr, ptr %t107, align 8
  %t109 = call i32 %t108(ptr getelementptr inbounds (i8, ptr @"?hs@@3QBUH@@B", i64 272))
  %t110 = add nsw i32 %t105, %t109
  %t111 = load ptr, ptr @"?reference@@3AEBUB@@EB", align 8
  %t112 = load ptr, ptr %t111, align 8
  %t113 = getelementptr inbounds ptr, ptr %t112, i64 0
  %t114 = load ptr, ptr %t113, align 8
  %t115 = call i32 %t114(ptr %t111)
  %t116 = add nsw i32 %t110, %t115
  %t117 = sext i32 1 to i64
  %t118 = mul i64 %t117, 8
  %t119 = getelementptr inbounds i8, ptr @"?list@@3QBQEBUB@@B", i64 %t118
  %t120 = load ptr, ptr %t119, align 8
  %t121 = load ptr, ptr %t120, align 8
  %t122 = getelementptr inbounds ptr, ptr %t121, i64 0
  %t123 = load ptr, ptr %t122, align 8
  %t124 = call i32 %t123(ptr %t120)
  %t125 = add nsw i32 %t116, %t124
  ret i32 %t125
}

define internal i32 @"?far@@YAHPEBX0@Z"(ptr %a0, ptr %a1) {
L0:
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store ptr %a0, ptr %v58, align 8
  store ptr %a1, ptr %v59, align 8
  %t0 = load ptr, ptr %v58, align 8
  %t1 = load ptr, ptr %v59, align 8
  %t2 = ptrtoint ptr %t0 to i64
  %t3 = ptrtoint ptr %t1 to i64
  %t4 = sub i64 %t2, %t3
  %t5 = trunc i64 %t4 to i32
  ret i32 %t5
}

@"??_7D@@6BA@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?va@D@@UEBAHXZ"], comdat, align 8

$"??_7D@@6BA@@@" = comdat any

@"??_7D@@6BC@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?vb@D@@UEBAHXZ"], comdat, align 8

$"??_7D@@6BC@@@" = comdat any

define linkonce_odr dso_local i32 @"?va@D@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 10
}

$"?va@D@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?vb@D@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  ret i32 20
}

$"?vb@D@@UEBAHXZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

