target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v30 = alloca [40 x i8], align 8
  %v31 = alloca ptr, align 8
  %v33 = alloca { ptr, i32, i32 }, align 8
  %v35 = alloca { ptr, i32, i32 }, align 8
  %v37 = alloca { ptr, i32, i32 }, align 8
  %v39 = alloca { ptr, i32, i32 }, align 8
  %v40 = alloca { i32, i32 }, align 4
  %v41 = alloca { i32, i32 }, align 4
  %v42 = alloca i32, align 4
  %t0 = call ptr @"??0A@@QEAA@XZ"(ptr %v30, i32 1)
  store ptr %v30, ptr %v31, align 8
  store { ptr, i32, i32 } { ptr @"??_9A@@$BA@AA", i32 0, i32 0 }, ptr %v33, align 8
  store { ptr, i32, i32 } { ptr @"?f@A@@QEAAHH@Z", i32 0, i32 0 }, ptr %v35, align 8
  store { ptr, i32, i32 } { ptr @"?h@B@@QEAAHH@Z", i32 8, i32 0 }, ptr %v37, align 8
  store { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, ptr %v39, align 8
  store { i32, i32 } { i32 24, i32 0 }, ptr %v40, align 4
  store { i32, i32 } { i32 8, i32 0 }, ptr %v41, align 4
  %t1 = load { ptr, i32, i32 }, ptr %v33, align 8
  %t2 = extractvalue { ptr, i32, i32 } %t1, 0
  %t3 = extractvalue { ptr, i32, i32 } %t1, 1
  %t4 = extractvalue { ptr, i32, i32 } %t1, 2
  %t5 = getelementptr inbounds i8, ptr %v30, i64 16
  %t6 = load ptr, ptr %t5, align 8
  %t7 = ashr exact i32 %t4, 2
  %t8 = getelementptr inbounds i32, ptr %t6, i32 %t7
  %t9 = load i32, ptr %t8, align 4
  %t10 = getelementptr inbounds i8, ptr %t5, i32 %t9
  %t11 = getelementptr inbounds i8, ptr %t10, i32 %t3
  %t12 = call i32 %t2(ptr %t11, i32 3)
  %t13 = load ptr, ptr %v31, align 8
  %t14 = load { ptr, i32, i32 }, ptr %v35, align 8
  %t15 = extractvalue { ptr, i32, i32 } %t14, 0
  %t16 = extractvalue { ptr, i32, i32 } %t14, 1
  %t17 = extractvalue { ptr, i32, i32 } %t14, 2
  %t18 = getelementptr inbounds i8, ptr %t13, i64 16
  %t19 = load ptr, ptr %t18, align 8
  %t20 = ashr exact i32 %t17, 2
  %t21 = getelementptr inbounds i32, ptr %t19, i32 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = getelementptr inbounds i8, ptr %t18, i32 %t22
  %t24 = getelementptr inbounds i8, ptr %t23, i32 %t16
  %t25 = call i32 %t15(ptr %t24, i32 1)
  %t26 = add nsw i32 %t12, %t25
  %t27 = load { ptr, i32, i32 }, ptr %v37, align 8
  %t28 = extractvalue { ptr, i32, i32 } %t27, 0
  %t29 = extractvalue { ptr, i32, i32 } %t27, 1
  %t30 = extractvalue { ptr, i32, i32 } %t27, 2
  %t31 = getelementptr inbounds i8, ptr %v30, i64 16
  %t32 = load ptr, ptr %t31, align 8
  %t33 = ashr exact i32 %t30, 2
  %t34 = getelementptr inbounds i32, ptr %t32, i32 %t33
  %t35 = load i32, ptr %t34, align 4
  %t36 = getelementptr inbounds i8, ptr %t31, i32 %t35
  %t37 = getelementptr inbounds i8, ptr %t36, i32 %t29
  %t38 = call i32 %t28(ptr %t37, i32 2)
  %t39 = add nsw i32 %t26, %t38
  %t40 = load { i32, i32 }, ptr %v40, align 4
  %t41 = extractvalue { i32, i32 } %t40, 1
  %t42 = getelementptr inbounds i8, ptr %v30, i64 16
  %t43 = load ptr, ptr %t42, align 8
  %t44 = ashr exact i32 %t41, 2
  %t45 = getelementptr inbounds i32, ptr %t43, i32 %t44
  %t46 = load i32, ptr %t45, align 4
  %t47 = getelementptr inbounds i8, ptr %t42, i32 %t46
  %t48 = extractvalue { i32, i32 } %t40, 0
  %t49 = getelementptr inbounds i8, ptr %t47, i32 %t48
  %t50 = load i32, ptr %t49, align 4
  %t51 = add nsw i32 %t39, %t50
  %t52 = load ptr, ptr %v31, align 8
  %t53 = load { i32, i32 }, ptr %v41, align 4
  %t54 = extractvalue { i32, i32 } %t53, 1
  %t55 = getelementptr inbounds i8, ptr %t52, i64 16
  %t56 = load ptr, ptr %t55, align 8
  %t57 = ashr exact i32 %t54, 2
  %t58 = getelementptr inbounds i32, ptr %t56, i32 %t57
  %t59 = load i32, ptr %t58, align 4
  %t60 = getelementptr inbounds i8, ptr %t55, i32 %t59
  %t61 = extractvalue { i32, i32 } %t53, 0
  %t62 = getelementptr inbounds i8, ptr %t60, i32 %t61
  %t63 = load i32, ptr %t62, align 4
  %t64 = add nsw i32 %t51, %t63
  store i32 %t64, ptr %v42, align 4
  %t65 = load { ptr, i32, i32 }, ptr %v39, align 8
  %t66 = extractvalue { ptr, i32, i32 } %t65, 0
  %t67 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 0
  %t68 = icmp eq ptr %t66, %t67
  %t69 = icmp eq ptr %t66, null
  %t70 = extractvalue { ptr, i32, i32 } %t65, 1
  %t71 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 1
  %t72 = icmp eq i32 %t70, %t71
  %t73 = extractvalue { ptr, i32, i32 } %t65, 2
  %t74 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 2
  %t75 = icmp eq i32 %t73, %t74
  %t76 = and i1 %t72, %t75
  %t77 = or i1 %t69, %t76
  %t78 = and i1 %t68, %t77
  br i1 %t78, label %L1, label %L2
L1:
  %t79 = load { ptr, i32, i32 }, ptr %v33, align 8
  %t80 = extractvalue { ptr, i32, i32 } %t79, 0
  %t81 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 0
  %t82 = icmp eq ptr %t80, %t81
  %t83 = icmp eq ptr %t80, null
  %t84 = extractvalue { ptr, i32, i32 } %t79, 1
  %t85 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 1
  %t86 = icmp eq i32 %t84, %t85
  %t87 = extractvalue { ptr, i32, i32 } %t79, 2
  %t88 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 2
  %t89 = icmp eq i32 %t87, %t88
  %t90 = and i1 %t86, %t89
  %t91 = or i1 %t83, %t90
  %t92 = and i1 %t82, %t91
  %t93 = xor i1 %t92, true
  br label %L2
L2:
  %t94 = phi i1 [ false, %L0 ], [ %t93, %L1 ]
  br i1 %t94, label %L3, label %L4
L3:
  %t95 = load { ptr, i32, i32 }, ptr %v33, align 8
  %t96 = load { ptr, i32, i32 }, ptr %v35, align 8
  %t97 = extractvalue { ptr, i32, i32 } %t95, 0
  %t98 = extractvalue { ptr, i32, i32 } %t96, 0
  %t99 = icmp eq ptr %t97, %t98
  %t100 = icmp eq ptr %t97, null
  %t101 = extractvalue { ptr, i32, i32 } %t95, 1
  %t102 = extractvalue { ptr, i32, i32 } %t96, 1
  %t103 = icmp eq i32 %t101, %t102
  %t104 = extractvalue { ptr, i32, i32 } %t95, 2
  %t105 = extractvalue { ptr, i32, i32 } %t96, 2
  %t106 = icmp eq i32 %t104, %t105
  %t107 = and i1 %t103, %t106
  %t108 = or i1 %t100, %t107
  %t109 = and i1 %t99, %t108
  %t110 = xor i1 %t109, true
  br label %L4
L4:
  %t111 = phi i1 [ false, %L2 ], [ %t110, %L3 ]
  br i1 %t111, label %L5, label %L6
L5:
  %t112 = load { ptr, i32, i32 }, ptr %v35, align 8
  %t113 = load { ptr, i32, i32 }, ptr %v35, align 8
  %t114 = extractvalue { ptr, i32, i32 } %t112, 0
  %t115 = extractvalue { ptr, i32, i32 } %t113, 0
  %t116 = icmp eq ptr %t114, %t115
  %t117 = icmp eq ptr %t114, null
  %t118 = extractvalue { ptr, i32, i32 } %t112, 1
  %t119 = extractvalue { ptr, i32, i32 } %t113, 1
  %t120 = icmp eq i32 %t118, %t119
  %t121 = extractvalue { ptr, i32, i32 } %t112, 2
  %t122 = extractvalue { ptr, i32, i32 } %t113, 2
  %t123 = icmp eq i32 %t121, %t122
  %t124 = and i1 %t120, %t123
  %t125 = or i1 %t117, %t124
  %t126 = and i1 %t116, %t125
  br label %L6
L6:
  %t127 = phi i1 [ false, %L4 ], [ %t126, %L5 ]
  br i1 %t127, label %L7, label %L8
L7:
  %t128 = load { ptr, i32, i32 }, ptr %v39, align 8
  %t129 = extractvalue { ptr, i32, i32 } %t128, 0
  %t130 = icmp ne ptr %t129, null
  %t131 = xor i1 %t130, true
  br label %L8
L8:
  %t132 = phi i1 [ false, %L6 ], [ %t131, %L7 ]
  br i1 %t132, label %L9, label %L10
L9:
  %t133 = load { i32, i32 }, ptr %v40, align 4
  %t134 = extractvalue { i32, i32 } %t133, 0
  %t135 = extractvalue { i32, i32 } { i32 0, i32 -1 }, 0
  %t136 = icmp eq i32 %t134, %t135
  %t137 = extractvalue { i32, i32 } %t133, 1
  %t138 = extractvalue { i32, i32 } { i32 0, i32 -1 }, 1
  %t139 = icmp eq i32 %t137, %t138
  %t140 = and i1 %t136, %t139
  %t141 = xor i1 %t140, true
  br label %L10
L10:
  %t142 = phi i1 [ false, %L8 ], [ %t141, %L9 ]
  br i1 %t142, label %L11, label %L12
L11:
  %t143 = load i32, ptr %v42, align 4
  %t144 = add nsw i32 %t143, 1000
  store i32 %t144, ptr %v42, align 4
  br label %L12
L12:
  %t145 = load { ptr, i32, i32 }, ptr %v35, align 8
  store { ptr, i32, i32 } %t145, ptr %v39, align 8
  %t146 = load { ptr, i32, i32 }, ptr %v39, align 8
  %t147 = extractvalue { ptr, i32, i32 } %t146, 0
  %t148 = extractvalue { ptr, i32, i32 } %t146, 1
  %t149 = extractvalue { ptr, i32, i32 } %t146, 2
  %t150 = getelementptr inbounds i8, ptr %v30, i64 16
  %t151 = load ptr, ptr %t150, align 8
  %t152 = ashr exact i32 %t149, 2
  %t153 = getelementptr inbounds i32, ptr %t151, i32 %t152
  %t154 = load i32, ptr %t153, align 4
  %t155 = getelementptr inbounds i8, ptr %t150, i32 %t154
  %t156 = getelementptr inbounds i8, ptr %t155, i32 %t148
  %t157 = call i32 %t147(ptr %t156, i32 5)
  %t158 = load i32, ptr %v42, align 4
  %t159 = add nsw i32 %t158, %t157
  store i32 %t159, ptr %v42, align 4
  %t160 = load i32, ptr %v42, align 4
  ret i32 %t160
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

