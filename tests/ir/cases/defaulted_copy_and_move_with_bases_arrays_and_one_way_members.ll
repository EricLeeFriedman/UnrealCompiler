target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?copies@@3HA" = dso_local global i32 0, align 4

@"?moves@@3HA" = dso_local global i32 0, align 4

@"?copy_assigns@@3HA" = dso_local global i32 0, align 4

@"?move_assigns@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v79 = alloca [24 x i8], align 4
  %v80 = alloca [24 x i8], align 4
  %v81 = alloca i32, align 4
  %v82 = alloca [24 x i8], align 4
  %v83 = alloca [16 x i8], align 4
  %v84 = alloca [16 x i8], align 4
  %v85 = alloca [16 x i8], align 4
  %v86 = alloca [4 x i8], align 4
  %v87 = alloca [4 x i8], align 4
  %v88 = alloca [4 x i8], align 4
  %v89 = alloca [4 x i8], align 4
  %t0 = call ptr @"??0D@@QEAA@H@Z"(ptr %v79, i32 10)
  store i32 0, ptr @"?move_assigns@@3HA", align 4
  %t1 = load i32, ptr @"?move_assigns@@3HA", align 4
  store i32 %t1, ptr @"?copy_assigns@@3HA", align 4
  %t2 = load i32, ptr @"?copy_assigns@@3HA", align 4
  store i32 %t2, ptr @"?moves@@3HA", align 4
  %t3 = load i32, ptr @"?moves@@3HA", align 4
  store i32 %t3, ptr @"?copies@@3HA", align 4
  %t4 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %v80, ptr %v79)
  %t5 = getelementptr inbounds i8, ptr %v80, i64 4
  %t6 = getelementptr inbounds i8, ptr %v79, i64 4
  %t7 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %t5, ptr %t6)
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 4
  %t10 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %t8, ptr %t9)
  %t11 = getelementptr inbounds i8, ptr %v80, i64 12
  %t12 = getelementptr inbounds i8, ptr %v79, i64 12
  %t13 = call ptr @"??0MoveOnly@@QEAA@$$QEAU0@@Z"(ptr %t11, ptr %t12)
  %t14 = getelementptr inbounds i8, ptr %v80, i64 16
  %t15 = getelementptr inbounds i8, ptr %v79, i64 16
  %t16 = call ptr @"??0CopyOnly@@QEAA@AEBU0@@Z"(ptr %t14, ptr %t15)
  %t17 = getelementptr inbounds i8, ptr %v80, i64 20
  %t18 = getelementptr inbounds i8, ptr %v79, i64 20
  %t19 = load i32, ptr %t18, align 4
  store i32 %t19, ptr %t17, align 4
  store i32 0, ptr %v81, align 4
  %t20 = load i32, ptr @"?moves@@3HA", align 4
  %t21 = icmp eq i32 %t20, 4
  br i1 %t21, label %L1, label %L2
L1:
  %t22 = load i32, ptr @"?copies@@3HA", align 4
  %t23 = icmp eq i32 %t22, 1
  br label %L2
L2:
  %t24 = phi i1 [ false, %L0 ], [ %t23, %L1 ]
  br i1 %t24, label %L3, label %L4
L3:
  %t25 = load i32, ptr %v79, align 4
  %t26 = sub nsw i32 0, 1
  %t27 = icmp eq i32 %t25, %t26
  br label %L4
L4:
  %t28 = phi i1 [ false, %L2 ], [ %t27, %L3 ]
  br i1 %t28, label %L5, label %L6
L5:
  %t29 = getelementptr inbounds i8, ptr %v79, i64 4
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 4
  %t32 = getelementptr inbounds i8, ptr %t29, i64 %t31
  %t33 = load i32, ptr %t32, align 4
  %t34 = sub nsw i32 0, 1
  %t35 = icmp eq i32 %t33, %t34
  br label %L6
L6:
  %t36 = phi i1 [ false, %L4 ], [ %t35, %L5 ]
  br i1 %t36, label %L7, label %L8
L7:
  %t37 = getelementptr inbounds i8, ptr %v79, i64 12
  %t38 = load i32, ptr %t37, align 4
  %t39 = icmp eq i32 %t38, 0
  br label %L8
L8:
  %t40 = phi i1 [ false, %L6 ], [ %t39, %L7 ]
  br i1 %t40, label %L9, label %L10
L9:
  %t41 = getelementptr inbounds i8, ptr %v80, i64 4
  %t42 = sext i32 1 to i64
  %t43 = mul i64 %t42, 4
  %t44 = getelementptr inbounds i8, ptr %t41, i64 %t43
  %t45 = load i32, ptr %t44, align 4
  %t46 = icmp eq i32 %t45, 12
  br label %L10
L10:
  %t47 = phi i1 [ false, %L8 ], [ %t46, %L9 ]
  br i1 %t47, label %L11, label %L12
L11:
  %t48 = getelementptr inbounds i8, ptr %v80, i64 20
  %t49 = load i32, ptr %t48, align 4
  %t50 = icmp eq i32 %t49, 15
  br label %L12
L12:
  %t51 = phi i1 [ false, %L10 ], [ %t50, %L11 ]
  br i1 %t51, label %L13, label %L14
L13:
  %t52 = getelementptr inbounds i8, ptr %v80, i64 16
  %t53 = load i32, ptr %t52, align 4
  %t54 = icmp eq i32 %t53, 14
  br label %L14
L14:
  %t55 = phi i1 [ false, %L12 ], [ %t54, %L13 ]
  br i1 %t55, label %L15, label %L16
L15:
  %t56 = load i32, ptr %v81, align 4
  %t57 = or i32 %t56, 1
  store i32 %t57, ptr %v81, align 4
  br label %L16
L16:
  %t58 = call ptr @"??0D@@QEAA@H@Z"(ptr %v82, i32 0)
  store i32 0, ptr @"?move_assigns@@3HA", align 4
  %t59 = load i32, ptr @"?move_assigns@@3HA", align 4
  store i32 %t59, ptr @"?copy_assigns@@3HA", align 4
  %t60 = load i32, ptr @"?copy_assigns@@3HA", align 4
  store i32 %t60, ptr @"?moves@@3HA", align 4
  %t61 = load i32, ptr @"?moves@@3HA", align 4
  store i32 %t61, ptr @"?copies@@3HA", align 4
  %t62 = call ptr @"??4C@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v82, ptr %v80)
  %t63 = getelementptr inbounds i8, ptr %v82, i64 4
  %t64 = getelementptr inbounds i8, ptr %v80, i64 4
  %t65 = call ptr @"??4C@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t63, ptr %t64)
  %t66 = getelementptr inbounds i8, ptr %t63, i64 4
  %t67 = getelementptr inbounds i8, ptr %t64, i64 4
  %t68 = call ptr @"??4C@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t66, ptr %t67)
  %t69 = getelementptr inbounds i8, ptr %v82, i64 12
  %t70 = getelementptr inbounds i8, ptr %v80, i64 12
  %t71 = call ptr @"??4MoveOnly@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t69, ptr %t70)
  %t72 = getelementptr inbounds i8, ptr %v82, i64 16
  %t73 = getelementptr inbounds i8, ptr %v80, i64 16
  %t74 = call ptr @"??4CopyOnly@@QEAAAEAU0@AEBU0@@Z"(ptr %t72, ptr %t73)
  %t75 = getelementptr inbounds i8, ptr %v82, i64 20
  %t76 = getelementptr inbounds i8, ptr %v80, i64 20
  %t77 = load i32, ptr %t76, align 4
  store i32 %t77, ptr %t75, align 4
  %t78 = load i32, ptr @"?move_assigns@@3HA", align 4
  %t79 = icmp eq i32 %t78, 4
  br i1 %t79, label %L17, label %L18
L17:
  %t80 = load i32, ptr @"?copy_assigns@@3HA", align 4
  %t81 = icmp eq i32 %t80, 1
  br label %L18
L18:
  %t82 = phi i1 [ false, %L16 ], [ %t81, %L17 ]
  br i1 %t82, label %L19, label %L20
L19:
  %t83 = load i32, ptr @"?copies@@3HA", align 4
  %t84 = icmp eq i32 %t83, 0
  br label %L20
L20:
  %t85 = phi i1 [ false, %L18 ], [ %t84, %L19 ]
  br i1 %t85, label %L21, label %L22
L21:
  %t86 = load i32, ptr @"?moves@@3HA", align 4
  %t87 = icmp eq i32 %t86, 0
  br label %L22
L22:
  %t88 = phi i1 [ false, %L20 ], [ %t87, %L21 ]
  br i1 %t88, label %L23, label %L24
L23:
  %t89 = load i32, ptr %v80, align 4
  %t90 = sub nsw i32 0, 1
  %t91 = icmp eq i32 %t89, %t90
  br label %L24
L24:
  %t92 = phi i1 [ false, %L22 ], [ %t91, %L23 ]
  br i1 %t92, label %L25, label %L26
L25:
  %t93 = load i32, ptr %v82, align 4
  %t94 = icmp eq i32 %t93, 10
  br label %L26
L26:
  %t95 = phi i1 [ false, %L24 ], [ %t94, %L25 ]
  br i1 %t95, label %L27, label %L28
L27:
  %t96 = getelementptr inbounds i8, ptr %v82, i64 12
  %t97 = load i32, ptr %t96, align 4
  %t98 = icmp eq i32 %t97, 13
  br label %L28
L28:
  %t99 = phi i1 [ false, %L26 ], [ %t98, %L27 ]
  br i1 %t99, label %L29, label %L30
L29:
  %t100 = getelementptr inbounds i8, ptr %v80, i64 12
  %t101 = load i32, ptr %t100, align 4
  %t102 = icmp eq i32 %t101, 0
  br label %L30
L30:
  %t103 = phi i1 [ false, %L28 ], [ %t102, %L29 ]
  br i1 %t103, label %L31, label %L32
L31:
  %t104 = getelementptr inbounds i8, ptr %v82, i64 20
  %t105 = load i32, ptr %t104, align 4
  %t106 = icmp eq i32 %t105, 15
  br label %L32
L32:
  %t107 = phi i1 [ false, %L30 ], [ %t106, %L31 ]
  br i1 %t107, label %L33, label %L34
L33:
  %t108 = load i32, ptr %v81, align 4
  %t109 = or i32 %t108, 2
  store i32 %t109, ptr %v81, align 4
  br label %L34
L34:
  %t110 = call ptr @"??0E@@QEAA@H@Z"(ptr %v83, i32 3)
  %t111 = call ptr @"??0E@@QEAA@H@Z"(ptr %v84, i32 4)
  store i32 0, ptr @"?move_assigns@@3HA", align 4
  %t112 = load i32, ptr @"?move_assigns@@3HA", align 4
  store i32 %t112, ptr @"?copy_assigns@@3HA", align 4
  %t113 = load i32, ptr @"?copy_assigns@@3HA", align 4
  store i32 %t113, ptr @"?moves@@3HA", align 4
  %t114 = load i32, ptr @"?moves@@3HA", align 4
  store i32 %t114, ptr @"?copies@@3HA", align 4
  %t115 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v85, ptr %v83)
  %t116 = getelementptr inbounds i8, ptr %v85, i64 4
  %t117 = getelementptr inbounds i8, ptr %v83, i64 4
  %t118 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t116, ptr %t117)
  %t119 = getelementptr inbounds i8, ptr %t116, i64 4
  %t120 = getelementptr inbounds i8, ptr %t117, i64 4
  %t121 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t119, ptr %t120)
  %t122 = getelementptr inbounds i8, ptr %v85, i64 12
  %t123 = getelementptr inbounds i8, ptr %v83, i64 12
  %t124 = call ptr @"??0CopyOnly@@QEAA@AEBU0@@Z"(ptr %t122, ptr %t123)
  %t125 = call ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %v84, ptr %v83)
  %t126 = getelementptr inbounds i8, ptr %v84, i64 4
  %t127 = getelementptr inbounds i8, ptr %v83, i64 4
  %t128 = call ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %t126, ptr %t127)
  %t129 = getelementptr inbounds i8, ptr %t126, i64 4
  %t130 = getelementptr inbounds i8, ptr %t127, i64 4
  %t131 = call ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %t129, ptr %t130)
  %t132 = getelementptr inbounds i8, ptr %v84, i64 12
  %t133 = getelementptr inbounds i8, ptr %v83, i64 12
  %t134 = call ptr @"??4CopyOnly@@QEAAAEAU0@AEBU0@@Z"(ptr %t132, ptr %t133)
  %t135 = load i32, ptr @"?copies@@3HA", align 4
  %t136 = icmp eq i32 %t135, 4
  br i1 %t136, label %L35, label %L36
L35:
  %t137 = load i32, ptr @"?copy_assigns@@3HA", align 4
  %t138 = icmp eq i32 %t137, 4
  br label %L36
L36:
  %t139 = phi i1 [ false, %L34 ], [ %t138, %L35 ]
  br i1 %t139, label %L37, label %L38
L37:
  %t140 = load i32, ptr @"?moves@@3HA", align 4
  %t141 = icmp eq i32 %t140, 0
  br label %L38
L38:
  %t142 = phi i1 [ false, %L36 ], [ %t141, %L37 ]
  br i1 %t142, label %L39, label %L40
L39:
  %t143 = load i32, ptr @"?move_assigns@@3HA", align 4
  %t144 = icmp eq i32 %t143, 0
  br label %L40
L40:
  %t145 = phi i1 [ false, %L38 ], [ %t144, %L39 ]
  br i1 %t145, label %L41, label %L42
L41:
  %t146 = load i32, ptr %v83, align 4
  %t147 = icmp eq i32 %t146, 3
  br label %L42
L42:
  %t148 = phi i1 [ false, %L40 ], [ %t147, %L41 ]
  br i1 %t148, label %L43, label %L44
L43:
  %t149 = load i32, ptr %v84, align 4
  %t150 = icmp eq i32 %t149, 3
  br label %L44
L44:
  %t151 = phi i1 [ false, %L42 ], [ %t150, %L43 ]
  br i1 %t151, label %L45, label %L46
L45:
  %t152 = load i32, ptr %v81, align 4
  %t153 = or i32 %t152, 4
  store i32 %t153, ptr %v81, align 4
  br label %L46
L46:
  %t154 = call ptr @"??0F@@QEAA@H@Z"(ptr %v86, i32 7)
  %t155 = call ptr @"??0F@@QEAA@H@Z"(ptr %v87, i32 8)
  store i32 0, ptr @"?move_assigns@@3HA", align 4
  %t156 = load i32, ptr @"?move_assigns@@3HA", align 4
  store i32 %t156, ptr @"?copy_assigns@@3HA", align 4
  %t157 = load i32, ptr @"?copy_assigns@@3HA", align 4
  store i32 %t157, ptr @"?moves@@3HA", align 4
  %t158 = load i32, ptr @"?moves@@3HA", align 4
  store i32 %t158, ptr @"?copies@@3HA", align 4
  %t159 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %v88, ptr %v86)
  %t160 = call ptr @"??4C@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v87, ptr %v88)
  %t161 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v89, ptr %v87)
  %t162 = call ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %v89, ptr %v87)
  %t163 = load i32, ptr @"?moves@@3HA", align 4
  %t164 = icmp eq i32 %t163, 1
  br i1 %t164, label %L47, label %L48
L47:
  %t165 = load i32, ptr @"?move_assigns@@3HA", align 4
  %t166 = icmp eq i32 %t165, 1
  br label %L48
L48:
  %t167 = phi i1 [ false, %L46 ], [ %t166, %L47 ]
  br i1 %t167, label %L49, label %L50
L49:
  %t168 = load i32, ptr @"?copies@@3HA", align 4
  %t169 = icmp eq i32 %t168, 1
  br label %L50
L50:
  %t170 = phi i1 [ false, %L48 ], [ %t169, %L49 ]
  br i1 %t170, label %L51, label %L52
L51:
  %t171 = load i32, ptr @"?copy_assigns@@3HA", align 4
  %t172 = icmp eq i32 %t171, 1
  br label %L52
L52:
  %t173 = phi i1 [ false, %L50 ], [ %t172, %L51 ]
  br i1 %t173, label %L53, label %L54
L53:
  %t174 = load i32, ptr %v86, align 4
  %t175 = sub nsw i32 0, 1
  %t176 = icmp eq i32 %t174, %t175
  br label %L54
L54:
  %t177 = phi i1 [ false, %L52 ], [ %t176, %L53 ]
  br i1 %t177, label %L55, label %L56
L55:
  %t178 = load i32, ptr %v87, align 4
  %t179 = icmp eq i32 %t178, 7
  br label %L56
L56:
  %t180 = phi i1 [ false, %L54 ], [ %t179, %L55 ]
  br i1 %t180, label %L57, label %L58
L57:
  %t181 = load i32, ptr %v89, align 4
  %t182 = icmp eq i32 %t181, 7
  br label %L58
L58:
  %t183 = phi i1 [ false, %L56 ], [ %t182, %L57 ]
  br i1 %t183, label %L59, label %L60
L59:
  %t184 = load i32, ptr %v81, align 4
  %t185 = or i32 %t184, 8
  store i32 %t185, ptr %v81, align 4
  br label %L60
L60:
  %t186 = load i32, ptr %v81, align 4
  ret i32 %t186
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v57, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v57, align 4
  %t2 = call ptr @"??0Base@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  %t5 = load i32, ptr %v57, align 4
  %t6 = add nsw i32 %t5, 1
  %t7 = call ptr @"??0C@@QEAA@H@Z"(ptr %t4, i32 %t6)
  %t8 = getelementptr inbounds i8, ptr %t4, i64 4
  %t9 = load i32, ptr %v57, align 4
  %t10 = add nsw i32 %t9, 2
  %t11 = call ptr @"??0C@@QEAA@H@Z"(ptr %t8, i32 %t10)
  %t12 = getelementptr inbounds i8, ptr %t3, i64 12
  %t13 = load i32, ptr %v57, align 4
  %t14 = add nsw i32 %t13, 3
  %t15 = call ptr @"??0MoveOnly@@QEAA@H@Z"(ptr %t12, i32 %t14)
  %t16 = getelementptr inbounds i8, ptr %t3, i64 16
  %t17 = load i32, ptr %v57, align 4
  %t18 = add nsw i32 %t17, 4
  %t19 = call ptr @"??0CopyOnly@@QEAA@H@Z"(ptr %t16, i32 %t18)
  %t20 = getelementptr inbounds i8, ptr %t3, i64 20
  %t21 = load i32, ptr %v57, align 4
  %t22 = add nsw i32 %t21, 5
  store i32 %t22, ptr %t20, align 4
  %t23 = load ptr, ptr %this.addr, align 8
  ret ptr %t23
}

$"??0D@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v22, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v22, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = sub nsw i32 0, 1
  %t5 = load ptr, ptr %v22, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load i32, ptr @"?moves@@3HA", align 4
  %t7 = add nsw i32 %t6, 1
  store i32 %t7, ptr @"?moves@@3HA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0C@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0MoveOnly@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v33 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v33, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v33, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %v33, align 8
  store i32 0, ptr %t4, align 4
  %t5 = load i32, ptr @"?moves@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?moves@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0MoveOnly@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0CopyOnly@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v42, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?copies@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?copies@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0CopyOnly@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4C@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v26 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v26, align 8
  %t0 = load ptr, ptr %v26, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = sub nsw i32 0, 1
  %t4 = load ptr, ptr %v26, align 8
  store i32 %t3, ptr %t4, align 4
  %t5 = load i32, ptr @"?move_assigns@@3HA", align 4
  %t6 = add nsw i32 %t5, 1
  store i32 %t6, ptr @"?move_assigns@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??4C@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4MoveOnly@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v35 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v35, align 8
  %t0 = load ptr, ptr %v35, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load ptr, ptr %v35, align 8
  store i32 0, ptr %t3, align 4
  %t4 = load i32, ptr @"?move_assigns@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?move_assigns@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??4MoveOnly@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4CopyOnly@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v44 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v44, align 8
  %t0 = load ptr, ptr %v44, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load i32, ptr @"?copy_assigns@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?copy_assigns@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??4CopyOnly@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v67 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v67, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v67, align 4
  %t2 = call ptr @"??0Base@@QEAA@H@Z"(ptr %t0, i32 %t1)
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = getelementptr inbounds i8, ptr %t3, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 8, i1 false)
  %t5 = load i32, ptr %v67, align 4
  %t6 = call ptr @"??0C@@QEAA@H@Z"(ptr %t4, i32 %t5)
  %t7 = getelementptr inbounds i8, ptr %t4, i64 4
  %t8 = load i32, ptr %v67, align 4
  %t9 = call ptr @"??0C@@QEAA@H@Z"(ptr %t7, i32 %t8)
  %t10 = getelementptr inbounds i8, ptr %t3, i64 12
  %t11 = load i32, ptr %v67, align 4
  %t12 = call ptr @"??0CopyOnly@@QEAA@H@Z"(ptr %t10, i32 %t11)
  %t13 = load ptr, ptr %this.addr, align 8
  ret ptr %t13
}

$"??0E@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v20 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v20, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v20, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?copies@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?copies@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0C@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v24, align 8
  %t0 = load ptr, ptr %v24, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load i32, ptr @"?copy_assigns@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?copy_assigns@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??4C@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0F@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v76 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v76, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v76, align 4
  %t3 = call ptr @"??0C@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0F@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Base@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v49 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v49, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v49, align 4
  %t3 = call ptr @"??0C@@QEAA@H@Z"(ptr %t1, i32 %t2)
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Base@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v18, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0MoveOnly@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v31, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v31, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0MoveOnly@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0CopyOnly@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v40 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v40, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v40, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0CopyOnly@@QEAA@H@Z" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

