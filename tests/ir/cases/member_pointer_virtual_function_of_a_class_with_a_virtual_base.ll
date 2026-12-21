target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [40 x i8], align 8
  %v31 = alloca ptr, align 8
  %v33 = alloca { ptr, i32 }, align 8
  %v35 = alloca { ptr, i32 }, align 8
  %v37 = alloca { ptr, i32 }, align 8
  %v39 = alloca { ptr, i32 }, align 8
  %v40 = alloca { i32, i32 }, align 4
  %v41 = alloca { i32, i32 }, align 4
  %v42 = alloca i32, align 4
  %t0 = call ptr @"??0A@@QEAA@XZ"(ptr %v30, i32 1)
  store ptr %v30, ptr %v31, align 8
  store { ptr, i32 } { ptr @"??_9A@@$BA@AA", i32 0 }, ptr %v33, align 8
  store { ptr, i32 } { ptr @"?f@A@@QEAAHH@Z", i32 0 }, ptr %v35, align 8
  %t1 = insertvalue { ptr, i32 } zeroinitializer, ptr @"?h@B@@QEAAHH@Z", 0
  %t2 = extractvalue { ptr, i32 } %t1, 0
  %t3 = extractvalue { ptr, i32 } %t1, 1
  %t4 = add i32 %t3, 8
  %t5 = insertvalue { ptr, i32 } %t1, i32 %t4, 1
  %t6 = icmp eq ptr %t2, null
  %t7 = select i1 %t6, { ptr, i32 } zeroinitializer, { ptr, i32 } %t5
  store { ptr, i32 } %t7, ptr %v37, align 8
  store { ptr, i32 } zeroinitializer, ptr %v39, align 8
  store { i32, i32 } { i32 24, i32 0 }, ptr %v40, align 4
  %t9 = icmp eq i32 0, -1
  %t11 = add i32 0, 8
  %t8 = insertvalue { i32, i32 } zeroinitializer, i32 %t11, 0
  %t12 = select i1 %t9, { i32, i32 } { i32 0, i32 -1 }, { i32, i32 } %t8
  store { i32, i32 } %t12, ptr %v41, align 4
  %t13 = load { ptr, i32 }, ptr %v33, align 8
  %t14 = extractvalue { ptr, i32 } %t13, 0
  %t15 = extractvalue { ptr, i32 } %t13, 1
  %t16 = sext i32 %t15 to i64
  %t17 = getelementptr inbounds i8, ptr %v30, i64 %t16
  %t18 = call i32 %t14(ptr %t17, i32 3)
  %t19 = load ptr, ptr %v31, align 8
  %t20 = load { ptr, i32 }, ptr %v35, align 8
  %t21 = extractvalue { ptr, i32 } %t20, 0
  %t22 = extractvalue { ptr, i32 } %t20, 1
  %t23 = sext i32 %t22 to i64
  %t24 = getelementptr inbounds i8, ptr %t19, i64 %t23
  %t25 = call i32 %t21(ptr %t24, i32 1)
  %t26 = add nsw i32 %t18, %t25
  %t27 = load { ptr, i32 }, ptr %v37, align 8
  %t28 = extractvalue { ptr, i32 } %t27, 0
  %t29 = extractvalue { ptr, i32 } %t27, 1
  %t30 = sext i32 %t29 to i64
  %t31 = getelementptr inbounds i8, ptr %v30, i64 %t30
  %t32 = call i32 %t28(ptr %t31, i32 2)
  %t33 = add nsw i32 %t26, %t32
  %t34 = load { i32, i32 }, ptr %v40, align 4
  %t35 = extractvalue { i32, i32 } %t34, 1
  %t36 = getelementptr inbounds i8, ptr %v30, i64 16
  %t37 = load ptr, ptr %t36, align 8
  %t38 = ashr exact i32 %t35, 2
  %t39 = getelementptr inbounds i32, ptr %t37, i32 %t38
  %t40 = load i32, ptr %t39, align 4
  %t41 = getelementptr inbounds i8, ptr %t36, i32 %t40
  %t42 = extractvalue { i32, i32 } %t34, 0
  %t43 = getelementptr inbounds i8, ptr %t41, i32 %t42
  %t44 = load i32, ptr %t43, align 4
  %t45 = add nsw i32 %t33, %t44
  %t46 = load ptr, ptr %v31, align 8
  %t47 = load { i32, i32 }, ptr %v41, align 4
  %t48 = extractvalue { i32, i32 } %t47, 1
  %t49 = getelementptr inbounds i8, ptr %t46, i64 16
  %t50 = load ptr, ptr %t49, align 8
  %t51 = ashr exact i32 %t48, 2
  %t52 = getelementptr inbounds i32, ptr %t50, i32 %t51
  %t53 = load i32, ptr %t52, align 4
  %t54 = getelementptr inbounds i8, ptr %t49, i32 %t53
  %t55 = extractvalue { i32, i32 } %t47, 0
  %t56 = getelementptr inbounds i8, ptr %t54, i32 %t55
  %t57 = load i32, ptr %t56, align 4
  %t58 = add nsw i32 %t45, %t57
  store i32 %t58, ptr %v42, align 4
  %t59 = load { ptr, i32 }, ptr %v39, align 8
  %t60 = extractvalue { ptr, i32 } %t59, 0
  %t61 = extractvalue { ptr, i32 } zeroinitializer, 0
  %t62 = extractvalue { ptr, i32 } %t59, 1
  %t63 = extractvalue { ptr, i32 } zeroinitializer, 1
  %t64 = icmp eq ptr %t60, %t61
  %t65 = icmp eq ptr %t60, null
  %t66 = icmp eq i32 %t62, %t63
  %t67 = or i1 %t65, %t66
  %t68 = and i1 %t64, %t67
  br i1 %t68, label %L1, label %L2
L1:
  %t69 = load { ptr, i32 }, ptr %v33, align 8
  %t70 = extractvalue { ptr, i32 } %t69, 0
  %t71 = extractvalue { ptr, i32 } zeroinitializer, 0
  %t72 = extractvalue { ptr, i32 } %t69, 1
  %t73 = extractvalue { ptr, i32 } zeroinitializer, 1
  %t74 = icmp eq ptr %t70, %t71
  %t75 = icmp eq ptr %t70, null
  %t76 = icmp eq i32 %t72, %t73
  %t77 = or i1 %t75, %t76
  %t78 = and i1 %t74, %t77
  %t79 = xor i1 %t78, true
  br label %L2
L2:
  %t80 = phi i1 [ false, %L0 ], [ %t79, %L1 ]
  br i1 %t80, label %L3, label %L4
L3:
  %t81 = load { ptr, i32 }, ptr %v33, align 8
  %t82 = load { ptr, i32 }, ptr %v35, align 8
  %t83 = extractvalue { ptr, i32 } %t81, 0
  %t84 = extractvalue { ptr, i32 } %t82, 0
  %t85 = extractvalue { ptr, i32 } %t81, 1
  %t86 = extractvalue { ptr, i32 } %t82, 1
  %t87 = icmp eq ptr %t83, %t84
  %t88 = icmp eq ptr %t83, null
  %t89 = icmp eq i32 %t85, %t86
  %t90 = or i1 %t88, %t89
  %t91 = and i1 %t87, %t90
  %t92 = xor i1 %t91, true
  br label %L4
L4:
  %t93 = phi i1 [ false, %L2 ], [ %t92, %L3 ]
  br i1 %t93, label %L5, label %L6
L5:
  %t94 = load { ptr, i32 }, ptr %v35, align 8
  %t95 = load { ptr, i32 }, ptr %v35, align 8
  %t96 = extractvalue { ptr, i32 } %t94, 0
  %t97 = extractvalue { ptr, i32 } %t95, 0
  %t98 = extractvalue { ptr, i32 } %t94, 1
  %t99 = extractvalue { ptr, i32 } %t95, 1
  %t100 = icmp eq ptr %t96, %t97
  %t101 = icmp eq ptr %t96, null
  %t102 = icmp eq i32 %t98, %t99
  %t103 = or i1 %t101, %t102
  %t104 = and i1 %t100, %t103
  br label %L6
L6:
  %t105 = phi i1 [ false, %L4 ], [ %t104, %L5 ]
  br i1 %t105, label %L7, label %L8
L7:
  %t106 = load { ptr, i32 }, ptr %v39, align 8
  %t107 = extractvalue { ptr, i32 } %t106, 0
  %t108 = icmp ne ptr %t107, null
  %t109 = xor i1 %t108, true
  br label %L8
L8:
  %t110 = phi i1 [ false, %L6 ], [ %t109, %L7 ]
  br i1 %t110, label %L9, label %L10
L9:
  %t111 = load { i32, i32 }, ptr %v40, align 4
  %t112 = extractvalue { i32, i32 } %t111, 0
  %t113 = extractvalue { i32, i32 } { i32 0, i32 -1 }, 0
  %t114 = icmp eq i32 %t112, %t113
  %t115 = extractvalue { i32, i32 } %t111, 1
  %t116 = extractvalue { i32, i32 } { i32 0, i32 -1 }, 1
  %t117 = icmp eq i32 %t115, %t116
  %t118 = and i1 %t114, %t117
  %t119 = xor i1 %t118, true
  br label %L10
L10:
  %t120 = phi i1 [ false, %L8 ], [ %t119, %L9 ]
  br i1 %t120, label %L11, label %L12
L11:
  %t121 = load i32, ptr %v42, align 4
  %t122 = add nsw i32 %t121, 1000
  store i32 %t122, ptr %v42, align 4
  br label %L12
L12:
  %t123 = load { ptr, i32 }, ptr %v35, align 8
  store { ptr, i32 } %t123, ptr %v39, align 8
  %t124 = load { ptr, i32 }, ptr %v39, align 8
  %t125 = extractvalue { ptr, i32 } %t124, 0
  %t126 = extractvalue { ptr, i32 } %t124, 1
  %t127 = sext i32 %t126 to i64
  %t128 = getelementptr inbounds i8, ptr %v30, i64 %t127
  %t129 = call i32 %t125(ptr %t128, i32 5)
  %t130 = load i32, ptr %v42, align 4
  %t131 = add nsw i32 %t130, %t129
  store i32 %t131, ptr %v42, align 4
  %t132 = load i32, ptr %v42, align 4
  ret i32 %t132
}

define linkonce_odr dso_local ptr @"??0A@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = icmp ne i32 %is_most_derived, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = getelementptr inbounds i8, ptr %t0, i64 16
  store ptr @"??_8A@@7B@", ptr %t2, align 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 32
  %t4 = call ptr @"??0V@@QEAA@XZ"(ptr %t3)
  br label %L2
L2:
  %t5 = getelementptr inbounds i8, ptr %t0, i64 8
  %t6 = call ptr @"??0B@@QEAA@XZ"(ptr %t5)
  store ptr @"??_7A@@6B@", ptr %t0, align 8
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 24
  store i32 4, ptr %t8, align 4
  %t9 = load ptr, ptr %this.addr, align 8
  ret ptr %t9
}

$"??0A@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?f@A@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 16
  %t3 = load ptr, ptr %t2, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = sext i32 %t5 to i64
  %t7 = getelementptr inbounds i8, ptr %t2, i64 %t6
  %t8 = load i32, ptr %t7, align 4
  %t9 = add nsw i32 %t0, %t8
  %t10 = load ptr, ptr %this.addr, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 24
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t9, %t12
  ret i32 %t13
}

$"?f@A@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"?h@B@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load i32, ptr %v18, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t0, %t2
  ret i32 %t3
}

$"?h@B@@QEAAHH@Z" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 10, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0V@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0B@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0B@@QEAA@XZ" = comdat any

@"??_7A@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?g@A@@UEAAHH@Z"], comdat, align 8

$"??_7A@@6B@" = comdat any

define linkonce_odr dso_local i32 @"?g@A@@UEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load i32, ptr %v23, align 4
  %t1 = mul nsw i32 %t0, 2
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 24
  %t4 = load i32, ptr %t3, align 4
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"?g@A@@UEAAHH@Z" = comdat any

$"??_9A@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9A@@$BA@AA"(ptr %this, ...) "thunk" comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

$"??_8A@@7B@" = comdat any

@"??_8A@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 -16, i32 16], comdat, align 4

