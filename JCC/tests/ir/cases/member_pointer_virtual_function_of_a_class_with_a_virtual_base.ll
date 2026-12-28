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
  %t3 = insertvalue { ptr, i32, i32 } zeroinitializer, ptr @"?h@B@@QEAAHH@Z", 0
  %t4 = add i32 0, 8
  %t1 = insertvalue { ptr, i32, i32 } %t3, i32 %t4, 1
  %t2 = icmp eq ptr @"?h@B@@QEAAHH@Z", null
  %t5 = select i1 %t2, { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, { ptr, i32, i32 } %t1
  store { ptr, i32, i32 } %t5, ptr %v37, align 8
  store { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, ptr %v39, align 8
  store { i32, i32 } { i32 24, i32 0 }, ptr %v40, align 4
  %t7 = icmp eq i32 0, -1
  %t9 = add i32 0, 8
  %t6 = insertvalue { i32, i32 } zeroinitializer, i32 %t9, 0
  %t10 = select i1 %t7, { i32, i32 } { i32 0, i32 -1 }, { i32, i32 } %t6
  store { i32, i32 } %t10, ptr %v41, align 4
  %t11 = load { ptr, i32, i32 }, ptr %v33, align 8
  %t12 = extractvalue { ptr, i32, i32 } %t11, 0
  %t13 = extractvalue { ptr, i32, i32 } %t11, 1
  %t14 = extractvalue { ptr, i32, i32 } %t11, 2
  %t15 = getelementptr inbounds i8, ptr %v30, i64 16
  %t16 = load ptr, ptr %t15, align 8
  %t17 = ashr exact i32 %t14, 2
  %t18 = getelementptr inbounds i32, ptr %t16, i32 %t17
  %t19 = load i32, ptr %t18, align 4
  %t20 = getelementptr inbounds i8, ptr %t15, i32 %t19
  %t21 = getelementptr inbounds i8, ptr %t20, i32 %t13
  %t22 = call i32 %t12(ptr %t21, i32 3)
  %t23 = load ptr, ptr %v31, align 8
  %t24 = load { ptr, i32, i32 }, ptr %v35, align 8
  %t25 = extractvalue { ptr, i32, i32 } %t24, 0
  %t26 = extractvalue { ptr, i32, i32 } %t24, 1
  %t27 = extractvalue { ptr, i32, i32 } %t24, 2
  %t28 = getelementptr inbounds i8, ptr %t23, i64 16
  %t29 = load ptr, ptr %t28, align 8
  %t30 = ashr exact i32 %t27, 2
  %t31 = getelementptr inbounds i32, ptr %t29, i32 %t30
  %t32 = load i32, ptr %t31, align 4
  %t33 = getelementptr inbounds i8, ptr %t28, i32 %t32
  %t34 = getelementptr inbounds i8, ptr %t33, i32 %t26
  %t35 = call i32 %t25(ptr %t34, i32 1)
  %t36 = add nsw i32 %t22, %t35
  %t37 = load { ptr, i32, i32 }, ptr %v37, align 8
  %t38 = extractvalue { ptr, i32, i32 } %t37, 0
  %t39 = extractvalue { ptr, i32, i32 } %t37, 1
  %t40 = extractvalue { ptr, i32, i32 } %t37, 2
  %t41 = getelementptr inbounds i8, ptr %v30, i64 16
  %t42 = load ptr, ptr %t41, align 8
  %t43 = ashr exact i32 %t40, 2
  %t44 = getelementptr inbounds i32, ptr %t42, i32 %t43
  %t45 = load i32, ptr %t44, align 4
  %t46 = getelementptr inbounds i8, ptr %t41, i32 %t45
  %t47 = getelementptr inbounds i8, ptr %t46, i32 %t39
  %t48 = call i32 %t38(ptr %t47, i32 2)
  %t49 = add nsw i32 %t36, %t48
  %t50 = load { i32, i32 }, ptr %v40, align 4
  %t51 = extractvalue { i32, i32 } %t50, 1
  %t52 = getelementptr inbounds i8, ptr %v30, i64 16
  %t53 = load ptr, ptr %t52, align 8
  %t54 = ashr exact i32 %t51, 2
  %t55 = getelementptr inbounds i32, ptr %t53, i32 %t54
  %t56 = load i32, ptr %t55, align 4
  %t57 = getelementptr inbounds i8, ptr %t52, i32 %t56
  %t58 = extractvalue { i32, i32 } %t50, 0
  %t59 = getelementptr inbounds i8, ptr %t57, i32 %t58
  %t60 = load i32, ptr %t59, align 4
  %t61 = add nsw i32 %t49, %t60
  %t62 = load ptr, ptr %v31, align 8
  %t63 = load { i32, i32 }, ptr %v41, align 4
  %t64 = extractvalue { i32, i32 } %t63, 1
  %t65 = getelementptr inbounds i8, ptr %t62, i64 16
  %t66 = load ptr, ptr %t65, align 8
  %t67 = ashr exact i32 %t64, 2
  %t68 = getelementptr inbounds i32, ptr %t66, i32 %t67
  %t69 = load i32, ptr %t68, align 4
  %t70 = getelementptr inbounds i8, ptr %t65, i32 %t69
  %t71 = extractvalue { i32, i32 } %t63, 0
  %t72 = getelementptr inbounds i8, ptr %t70, i32 %t71
  %t73 = load i32, ptr %t72, align 4
  %t74 = add nsw i32 %t61, %t73
  store i32 %t74, ptr %v42, align 4
  %t75 = load { ptr, i32, i32 }, ptr %v39, align 8
  %t76 = extractvalue { ptr, i32, i32 } %t75, 0
  %t77 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 0
  %t78 = icmp eq ptr %t76, %t77
  %t79 = icmp eq ptr %t76, null
  %t80 = extractvalue { ptr, i32, i32 } %t75, 1
  %t81 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 1
  %t82 = icmp eq i32 %t80, %t81
  %t83 = extractvalue { ptr, i32, i32 } %t75, 2
  %t84 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 2
  %t85 = icmp eq i32 %t83, %t84
  %t86 = and i1 %t82, %t85
  %t87 = or i1 %t79, %t86
  %t88 = and i1 %t78, %t87
  br i1 %t88, label %L1, label %L2
L1:
  %t89 = load { ptr, i32, i32 }, ptr %v33, align 8
  %t90 = extractvalue { ptr, i32, i32 } %t89, 0
  %t91 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 0
  %t92 = icmp eq ptr %t90, %t91
  %t93 = icmp eq ptr %t90, null
  %t94 = extractvalue { ptr, i32, i32 } %t89, 1
  %t95 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 1
  %t96 = icmp eq i32 %t94, %t95
  %t97 = extractvalue { ptr, i32, i32 } %t89, 2
  %t98 = extractvalue { ptr, i32, i32 } { ptr null, i32 0, i32 -1 }, 2
  %t99 = icmp eq i32 %t97, %t98
  %t100 = and i1 %t96, %t99
  %t101 = or i1 %t93, %t100
  %t102 = and i1 %t92, %t101
  %t103 = xor i1 %t102, true
  br label %L2
L2:
  %t104 = phi i1 [ false, %L0 ], [ %t103, %L1 ]
  br i1 %t104, label %L3, label %L4
L3:
  %t105 = load { ptr, i32, i32 }, ptr %v33, align 8
  %t106 = load { ptr, i32, i32 }, ptr %v35, align 8
  %t107 = extractvalue { ptr, i32, i32 } %t105, 0
  %t108 = extractvalue { ptr, i32, i32 } %t106, 0
  %t109 = icmp eq ptr %t107, %t108
  %t110 = icmp eq ptr %t107, null
  %t111 = extractvalue { ptr, i32, i32 } %t105, 1
  %t112 = extractvalue { ptr, i32, i32 } %t106, 1
  %t113 = icmp eq i32 %t111, %t112
  %t114 = extractvalue { ptr, i32, i32 } %t105, 2
  %t115 = extractvalue { ptr, i32, i32 } %t106, 2
  %t116 = icmp eq i32 %t114, %t115
  %t117 = and i1 %t113, %t116
  %t118 = or i1 %t110, %t117
  %t119 = and i1 %t109, %t118
  %t120 = xor i1 %t119, true
  br label %L4
L4:
  %t121 = phi i1 [ false, %L2 ], [ %t120, %L3 ]
  br i1 %t121, label %L5, label %L6
L5:
  %t122 = load { ptr, i32, i32 }, ptr %v35, align 8
  %t123 = load { ptr, i32, i32 }, ptr %v35, align 8
  %t124 = extractvalue { ptr, i32, i32 } %t122, 0
  %t125 = extractvalue { ptr, i32, i32 } %t123, 0
  %t126 = icmp eq ptr %t124, %t125
  %t127 = icmp eq ptr %t124, null
  %t128 = extractvalue { ptr, i32, i32 } %t122, 1
  %t129 = extractvalue { ptr, i32, i32 } %t123, 1
  %t130 = icmp eq i32 %t128, %t129
  %t131 = extractvalue { ptr, i32, i32 } %t122, 2
  %t132 = extractvalue { ptr, i32, i32 } %t123, 2
  %t133 = icmp eq i32 %t131, %t132
  %t134 = and i1 %t130, %t133
  %t135 = or i1 %t127, %t134
  %t136 = and i1 %t126, %t135
  br label %L6
L6:
  %t137 = phi i1 [ false, %L4 ], [ %t136, %L5 ]
  br i1 %t137, label %L7, label %L8
L7:
  %t138 = load { ptr, i32, i32 }, ptr %v39, align 8
  %t139 = extractvalue { ptr, i32, i32 } %t138, 0
  %t140 = icmp ne ptr %t139, null
  %t141 = xor i1 %t140, true
  br label %L8
L8:
  %t142 = phi i1 [ false, %L6 ], [ %t141, %L7 ]
  br i1 %t142, label %L9, label %L10
L9:
  %t143 = load { i32, i32 }, ptr %v40, align 4
  %t144 = extractvalue { i32, i32 } %t143, 0
  %t145 = extractvalue { i32, i32 } { i32 0, i32 -1 }, 0
  %t146 = icmp eq i32 %t144, %t145
  %t147 = extractvalue { i32, i32 } %t143, 1
  %t148 = extractvalue { i32, i32 } { i32 0, i32 -1 }, 1
  %t149 = icmp eq i32 %t147, %t148
  %t150 = and i1 %t146, %t149
  %t151 = xor i1 %t150, true
  br label %L10
L10:
  %t152 = phi i1 [ false, %L8 ], [ %t151, %L9 ]
  br i1 %t152, label %L11, label %L12
L11:
  %t153 = load i32, ptr %v42, align 4
  %t154 = add nsw i32 %t153, 1000
  store i32 %t154, ptr %v42, align 4
  br label %L12
L12:
  %t155 = load { ptr, i32, i32 }, ptr %v35, align 8
  store { ptr, i32, i32 } %t155, ptr %v39, align 8
  %t156 = load { ptr, i32, i32 }, ptr %v39, align 8
  %t157 = extractvalue { ptr, i32, i32 } %t156, 0
  %t158 = extractvalue { ptr, i32, i32 } %t156, 1
  %t159 = extractvalue { ptr, i32, i32 } %t156, 2
  %t160 = getelementptr inbounds i8, ptr %v30, i64 16
  %t161 = load ptr, ptr %t160, align 8
  %t162 = ashr exact i32 %t159, 2
  %t163 = getelementptr inbounds i32, ptr %t161, i32 %t162
  %t164 = load i32, ptr %t163, align 4
  %t165 = getelementptr inbounds i8, ptr %t160, i32 %t164
  %t166 = getelementptr inbounds i8, ptr %t165, i32 %t158
  %t167 = call i32 %t157(ptr %t166, i32 5)
  %t168 = load i32, ptr %v42, align 4
  %t169 = add nsw i32 %t168, %t167
  store i32 %t169, ptr %v42, align 4
  %t170 = load i32, ptr %v42, align 4
  ret i32 %t170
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

