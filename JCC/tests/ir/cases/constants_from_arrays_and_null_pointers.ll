target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?S@@3QBDB" = internal constant [3 x i8] c"ab\00", align 1

@"?kk@@3QBHB" = internal constant [3 x i32] [i32 1, i32 2, i32 3], align 4

@"?v1@@3UV1@@B" = internal constant [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@"?v2@@3UV2@@B" = internal constant [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@"?v3@@3UV3@@B" = internal constant [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@"?v4@@3UV4@@B" = internal constant [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@"?v5@@3UV5@@B" = internal constant [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@"?v6@@3UV6@@B" = internal constant [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@"?u1@@3UU@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @"?S@@3QBDB", [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

@"?u2@@3UU@@B" = internal constant [16 x i8] c"\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00", align 8

@"?u3@@3UU@@B" = internal constant [16 x i8] c"\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00", align 8

@"?u4@@3UU@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr @"?S@@3QBDB", [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

@"?u5@@3UU@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @"?S@@3QBDB", i64 1), [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

@"?u6@@3UU@@B" = internal constant <{ ptr, [8 x i8] }> <{ ptr getelementptr inbounds (i8, ptr @"?S@@3QBDB", i64 1), [8 x i8] c"\03\00\00\00\00\00\00\00" }>, align 8

@"?u7@@3UU@@B" = internal constant [16 x i8] c"\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00", align 8

@"?u8@@3UU@@B" = internal constant [16 x i8] c"\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00", align 8

@"?k1@@3UK@@B" = internal constant <{ ptr }> <{ ptr @"?kk@@3QBHB" }>, align 8

@"?k2@@3UK@@B" = internal constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?kk@@3QBHB", i64 4) }>, align 8

@"?k3@@3UK@@B" = internal constant <{ ptr }> <{ ptr getelementptr inbounds (i8, ptr @"?kk@@3QBHB", i64 4) }>, align 8

@"?k4@@3UK@@B" = internal constant <{ ptr }> <{ ptr @"?one@@3HB" }>, align 8

@"?k5@@3UK@@B" = internal constant <{ ptr }> <{ ptr @"?one@@3HB" }>, align 8

@"?a1@@3UAgg@@B" = internal constant [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@"?a2@@3UAgg@@B" = internal constant [8 x i8] c"\00\00\00\00\00\00\00\00", align 8

@"?u9@@3UU@@B" = internal constant [16 x i8] c"\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00", align 8

@"?aa@@3QBUU@@B" = internal constant <{ ptr, [8 x i8], ptr, [24 x i8], ptr, [24 x i8] }> <{ ptr @"?S@@3QBDB", [8 x i8] c"\03\00\00\00\00\00\00\00", ptr getelementptr inbounds (i8, ptr @"?S@@3QBDB", i64 1), [24 x i8] c"\03\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00", ptr @.str.1, [24 x i8] c"\03\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00" }>, align 16

define internal void @"global.init.0"() {
L0:
  %t0 = call i32 @"?peek@@YAHXZ"()
  store i32 %t0, ptr @"?early@@3HA", align 4
  ret void
}

@"?early@@3HA" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?peek@@YAHXZ"() {
L0:
  %t0 = load ptr, ptr @"?v1@@3UV1@@B", align 8
  %t1 = icmp eq ptr %t0, null
  %t2 = load ptr, ptr @"?v2@@3UV2@@B", align 8
  %t3 = icmp eq ptr %t2, null
  %t4 = zext i1 %t1 to i32
  %t5 = zext i1 %t3 to i32
  %t6 = add nsw i32 %t4, %t5
  %t7 = load ptr, ptr @"?v3@@3UV3@@B", align 8
  %t8 = icmp eq ptr %t7, null
  %t9 = zext i1 %t8 to i32
  %t10 = add nsw i32 %t6, %t9
  %t11 = load ptr, ptr @"?v4@@3UV4@@B", align 8
  %t12 = icmp eq ptr %t11, null
  %t13 = zext i1 %t12 to i32
  %t14 = add nsw i32 %t10, %t13
  %t15 = load ptr, ptr @"?v5@@3UV5@@B", align 8
  %t16 = icmp eq ptr %t15, null
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t14, %t17
  %t19 = load ptr, ptr @"?v6@@3UV6@@B", align 8
  %t20 = icmp eq ptr %t19, null
  %t21 = zext i1 %t20 to i32
  %t22 = add nsw i32 %t18, %t21
  %t23 = load ptr, ptr @"?u1@@3UU@@B", align 8
  %t24 = icmp eq ptr %t23, @"?S@@3QBDB"
  %t25 = zext i1 %t24 to i32
  %t26 = add nsw i32 %t22, %t25
  %t27 = load ptr, ptr @"?u2@@3UU@@B", align 8
  %t28 = icmp eq ptr %t27, null
  %t29 = zext i1 %t28 to i32
  %t30 = add nsw i32 %t26, %t29
  %t31 = load ptr, ptr @"?u3@@3UU@@B", align 8
  %t32 = icmp eq ptr %t31, null
  %t33 = zext i1 %t32 to i32
  %t34 = add nsw i32 %t30, %t33
  %t35 = load ptr, ptr @"?u4@@3UU@@B", align 8
  %t36 = icmp eq ptr %t35, @"?S@@3QBDB"
  %t37 = zext i1 %t36 to i32
  %t38 = add nsw i32 %t34, %t37
  %t39 = load ptr, ptr @"?u5@@3UU@@B", align 8
  %t40 = sext i32 1 to i64
  %t41 = getelementptr inbounds i8, ptr @"?S@@3QBDB", i64 %t40
  %t42 = icmp eq ptr %t39, %t41
  %t43 = zext i1 %t42 to i32
  %t44 = add nsw i32 %t38, %t43
  %t45 = load ptr, ptr @"?u6@@3UU@@B", align 8
  %t46 = sext i32 1 to i64
  %t47 = getelementptr inbounds i8, ptr @"?S@@3QBDB", i64 %t46
  %t48 = icmp eq ptr %t45, %t47
  %t49 = zext i1 %t48 to i32
  %t50 = add nsw i32 %t44, %t49
  %t51 = load ptr, ptr @"?u7@@3UU@@B", align 8
  %t52 = icmp eq ptr %t51, null
  %t53 = zext i1 %t52 to i32
  %t54 = add nsw i32 %t50, %t53
  %t55 = load ptr, ptr @"?u8@@3UU@@B", align 8
  %t56 = icmp eq ptr %t55, null
  %t57 = zext i1 %t56 to i32
  %t58 = add nsw i32 %t54, %t57
  %t59 = load ptr, ptr @"?k1@@3UK@@B", align 8
  %t60 = icmp eq ptr %t59, @"?kk@@3QBHB"
  %t61 = zext i1 %t60 to i32
  %t62 = add nsw i32 %t58, %t61
  %t63 = load ptr, ptr @"?k2@@3UK@@B", align 8
  %t64 = load i32, ptr %t63, align 4
  %t65 = add nsw i32 %t62, %t64
  %t66 = load ptr, ptr @"?k3@@3UK@@B", align 8
  %t67 = load i32, ptr %t66, align 4
  %t68 = add nsw i32 %t65, %t67
  %t69 = load ptr, ptr @"?k4@@3UK@@B", align 8
  %t70 = load i32, ptr %t69, align 4
  %t71 = add nsw i32 %t68, %t70
  %t72 = load ptr, ptr @"?k5@@3UK@@B", align 8
  %t73 = load i32, ptr %t72, align 4
  %t74 = add nsw i32 %t71, %t73
  %t75 = load ptr, ptr @"?a1@@3UAgg@@B", align 8
  %t76 = icmp eq ptr %t75, null
  %t77 = zext i1 %t76 to i32
  %t78 = add nsw i32 %t74, %t77
  %t79 = load ptr, ptr @"?a2@@3UAgg@@B", align 8
  %t80 = icmp eq ptr %t79, null
  %t81 = zext i1 %t80 to i32
  %t82 = add nsw i32 %t78, %t81
  %t83 = icmp eq ptr null, null
  %t84 = zext i1 %t83 to i32
  %t85 = add nsw i32 %t82, %t84
  %t86 = load ptr, ptr @"?u9@@3UU@@B", align 8
  %t87 = icmp eq ptr %t86, null
  %t88 = zext i1 %t87 to i32
  %t89 = add nsw i32 %t85, %t88
  %t90 = sext i32 1 to i64
  %t91 = mul i64 %t90, 16
  %t92 = getelementptr inbounds i8, ptr @"?aa@@3QBUU@@B", i64 %t91
  %t93 = load ptr, ptr %t92, align 8
  %t94 = sext i32 0 to i64
  %t95 = getelementptr inbounds i8, ptr %t93, i64 %t94
  %t96 = load i8, ptr %t95, align 1
  %t97 = sext i8 %t96 to i32
  %t98 = add nsw i32 %t89, %t97
  %t99 = sext i32 3 to i64
  %t100 = mul i64 %t99, 16
  %t101 = getelementptr inbounds i8, ptr @"?aa@@3QBUU@@B", i64 %t100
  %t102 = load ptr, ptr %t101, align 8
  %t103 = sext i32 2 to i64
  %t104 = getelementptr inbounds i8, ptr %t102, i64 %t103
  %t105 = load i8, ptr %t104, align 1
  %t106 = sext i8 %t105 to i32
  %t107 = add nsw i32 %t98, %t106
  %t108 = sext i32 0 to i64
  %t109 = mul i64 %t108, 16
  %t110 = getelementptr inbounds i8, ptr @"?aa@@3QBUU@@B", i64 %t109
  %t111 = load ptr, ptr %t110, align 8
  %t112 = icmp eq ptr %t111, @"?S@@3QBDB"
  %t113 = zext i1 %t112 to i32
  %t114 = add nsw i32 %t107, %t113
  ret i32 %t114
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = load i32, ptr @"?early@@3HA", align 4
  ret i32 %t0
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [3 x i8] c"ab\00", align 1

@.str.1 = private unnamed_addr constant [4 x i8] c"lit\00", align 1

@"?one@@3HB" = internal constant [4 x i8] c"\04\00\00\00", align 4

