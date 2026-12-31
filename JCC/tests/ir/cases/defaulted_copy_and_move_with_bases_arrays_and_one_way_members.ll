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
  %t4 = call ptr @"??0D@@QEAA@$$QEAU0@@Z"(ptr %v80, ptr %v79)
  store i32 0, ptr %v81, align 4
  %t5 = load i32, ptr @"?moves@@3HA", align 4
  %t6 = icmp eq i32 %t5, 4
  br i1 %t6, label %L1, label %L2
L1:
  %t7 = load i32, ptr @"?copies@@3HA", align 4
  %t8 = icmp eq i32 %t7, 1
  br label %L2
L2:
  %t9 = phi i1 [ false, %L0 ], [ %t8, %L1 ]
  br i1 %t9, label %L3, label %L4
L3:
  %t10 = load i32, ptr %v79, align 4
  %t11 = sub nsw i32 0, 1
  %t12 = icmp eq i32 %t10, %t11
  br label %L4
L4:
  %t13 = phi i1 [ false, %L2 ], [ %t12, %L3 ]
  br i1 %t13, label %L5, label %L6
L5:
  %t14 = getelementptr inbounds i8, ptr %v79, i64 4
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = sub nsw i32 0, 1
  %t20 = icmp eq i32 %t18, %t19
  br label %L6
L6:
  %t21 = phi i1 [ false, %L4 ], [ %t20, %L5 ]
  br i1 %t21, label %L7, label %L8
L7:
  %t22 = getelementptr inbounds i8, ptr %v79, i64 12
  %t23 = load i32, ptr %t22, align 4
  %t24 = icmp eq i32 %t23, 0
  br label %L8
L8:
  %t25 = phi i1 [ false, %L6 ], [ %t24, %L7 ]
  br i1 %t25, label %L9, label %L10
L9:
  %t26 = getelementptr inbounds i8, ptr %v80, i64 4
  %t27 = sext i32 1 to i64
  %t28 = mul i64 %t27, 4
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  %t30 = load i32, ptr %t29, align 4
  %t31 = icmp eq i32 %t30, 12
  br label %L10
L10:
  %t32 = phi i1 [ false, %L8 ], [ %t31, %L9 ]
  br i1 %t32, label %L11, label %L12
L11:
  %t33 = getelementptr inbounds i8, ptr %v80, i64 20
  %t34 = load i32, ptr %t33, align 4
  %t35 = icmp eq i32 %t34, 15
  br label %L12
L12:
  %t36 = phi i1 [ false, %L10 ], [ %t35, %L11 ]
  br i1 %t36, label %L13, label %L14
L13:
  %t37 = getelementptr inbounds i8, ptr %v80, i64 16
  %t38 = load i32, ptr %t37, align 4
  %t39 = icmp eq i32 %t38, 14
  br label %L14
L14:
  %t40 = phi i1 [ false, %L12 ], [ %t39, %L13 ]
  br i1 %t40, label %L15, label %L16
L15:
  %t41 = load i32, ptr %v81, align 4
  %t42 = or i32 %t41, 1
  store i32 %t42, ptr %v81, align 4
  br label %L16
L16:
  %t43 = call ptr @"??0D@@QEAA@H@Z"(ptr %v82, i32 0)
  store i32 0, ptr @"?move_assigns@@3HA", align 4
  %t44 = load i32, ptr @"?move_assigns@@3HA", align 4
  store i32 %t44, ptr @"?copy_assigns@@3HA", align 4
  %t45 = load i32, ptr @"?copy_assigns@@3HA", align 4
  store i32 %t45, ptr @"?moves@@3HA", align 4
  %t46 = load i32, ptr @"?moves@@3HA", align 4
  store i32 %t46, ptr @"?copies@@3HA", align 4
  %t47 = call ptr @"??4D@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v82, ptr %v80)
  %t48 = load i32, ptr @"?move_assigns@@3HA", align 4
  %t49 = icmp eq i32 %t48, 4
  br i1 %t49, label %L17, label %L18
L17:
  %t50 = load i32, ptr @"?copy_assigns@@3HA", align 4
  %t51 = icmp eq i32 %t50, 1
  br label %L18
L18:
  %t52 = phi i1 [ false, %L16 ], [ %t51, %L17 ]
  br i1 %t52, label %L19, label %L20
L19:
  %t53 = load i32, ptr @"?copies@@3HA", align 4
  %t54 = icmp eq i32 %t53, 0
  br label %L20
L20:
  %t55 = phi i1 [ false, %L18 ], [ %t54, %L19 ]
  br i1 %t55, label %L21, label %L22
L21:
  %t56 = load i32, ptr @"?moves@@3HA", align 4
  %t57 = icmp eq i32 %t56, 0
  br label %L22
L22:
  %t58 = phi i1 [ false, %L20 ], [ %t57, %L21 ]
  br i1 %t58, label %L23, label %L24
L23:
  %t59 = load i32, ptr %v80, align 4
  %t60 = sub nsw i32 0, 1
  %t61 = icmp eq i32 %t59, %t60
  br label %L24
L24:
  %t62 = phi i1 [ false, %L22 ], [ %t61, %L23 ]
  br i1 %t62, label %L25, label %L26
L25:
  %t63 = load i32, ptr %v82, align 4
  %t64 = icmp eq i32 %t63, 10
  br label %L26
L26:
  %t65 = phi i1 [ false, %L24 ], [ %t64, %L25 ]
  br i1 %t65, label %L27, label %L28
L27:
  %t66 = getelementptr inbounds i8, ptr %v82, i64 12
  %t67 = load i32, ptr %t66, align 4
  %t68 = icmp eq i32 %t67, 13
  br label %L28
L28:
  %t69 = phi i1 [ false, %L26 ], [ %t68, %L27 ]
  br i1 %t69, label %L29, label %L30
L29:
  %t70 = getelementptr inbounds i8, ptr %v80, i64 12
  %t71 = load i32, ptr %t70, align 4
  %t72 = icmp eq i32 %t71, 0
  br label %L30
L30:
  %t73 = phi i1 [ false, %L28 ], [ %t72, %L29 ]
  br i1 %t73, label %L31, label %L32
L31:
  %t74 = getelementptr inbounds i8, ptr %v82, i64 20
  %t75 = load i32, ptr %t74, align 4
  %t76 = icmp eq i32 %t75, 15
  br label %L32
L32:
  %t77 = phi i1 [ false, %L30 ], [ %t76, %L31 ]
  br i1 %t77, label %L33, label %L34
L33:
  %t78 = load i32, ptr %v81, align 4
  %t79 = or i32 %t78, 2
  store i32 %t79, ptr %v81, align 4
  br label %L34
L34:
  %t80 = call ptr @"??0E@@QEAA@H@Z"(ptr %v83, i32 3)
  %t81 = call ptr @"??0E@@QEAA@H@Z"(ptr %v84, i32 4)
  store i32 0, ptr @"?move_assigns@@3HA", align 4
  %t82 = load i32, ptr @"?move_assigns@@3HA", align 4
  store i32 %t82, ptr @"?copy_assigns@@3HA", align 4
  %t83 = load i32, ptr @"?copy_assigns@@3HA", align 4
  store i32 %t83, ptr @"?moves@@3HA", align 4
  %t84 = load i32, ptr @"?moves@@3HA", align 4
  store i32 %t84, ptr @"?copies@@3HA", align 4
  %t85 = call ptr @"??0E@@QEAA@AEBU0@@Z"(ptr %v85, ptr %v83)
  %t86 = call ptr @"??4E@@QEAAAEAU0@AEBU0@@Z"(ptr %v84, ptr %v83)
  %t87 = load i32, ptr @"?copies@@3HA", align 4
  %t88 = icmp eq i32 %t87, 4
  br i1 %t88, label %L35, label %L36
L35:
  %t89 = load i32, ptr @"?copy_assigns@@3HA", align 4
  %t90 = icmp eq i32 %t89, 4
  br label %L36
L36:
  %t91 = phi i1 [ false, %L34 ], [ %t90, %L35 ]
  br i1 %t91, label %L37, label %L38
L37:
  %t92 = load i32, ptr @"?moves@@3HA", align 4
  %t93 = icmp eq i32 %t92, 0
  br label %L38
L38:
  %t94 = phi i1 [ false, %L36 ], [ %t93, %L37 ]
  br i1 %t94, label %L39, label %L40
L39:
  %t95 = load i32, ptr @"?move_assigns@@3HA", align 4
  %t96 = icmp eq i32 %t95, 0
  br label %L40
L40:
  %t97 = phi i1 [ false, %L38 ], [ %t96, %L39 ]
  br i1 %t97, label %L41, label %L42
L41:
  %t98 = load i32, ptr %v83, align 4
  %t99 = icmp eq i32 %t98, 3
  br label %L42
L42:
  %t100 = phi i1 [ false, %L40 ], [ %t99, %L41 ]
  br i1 %t100, label %L43, label %L44
L43:
  %t101 = load i32, ptr %v84, align 4
  %t102 = icmp eq i32 %t101, 3
  br label %L44
L44:
  %t103 = phi i1 [ false, %L42 ], [ %t102, %L43 ]
  br i1 %t103, label %L45, label %L46
L45:
  %t104 = load i32, ptr %v81, align 4
  %t105 = or i32 %t104, 4
  store i32 %t105, ptr %v81, align 4
  br label %L46
L46:
  %t106 = call ptr @"??0F@@QEAA@H@Z"(ptr %v86, i32 7)
  %t107 = call ptr @"??0F@@QEAA@H@Z"(ptr %v87, i32 8)
  store i32 0, ptr @"?move_assigns@@3HA", align 4
  %t108 = load i32, ptr @"?move_assigns@@3HA", align 4
  store i32 %t108, ptr @"?copy_assigns@@3HA", align 4
  %t109 = load i32, ptr @"?copy_assigns@@3HA", align 4
  store i32 %t109, ptr @"?moves@@3HA", align 4
  %t110 = load i32, ptr @"?moves@@3HA", align 4
  store i32 %t110, ptr @"?copies@@3HA", align 4
  %t111 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %v88, ptr %v86)
  %t112 = call ptr @"??4C@@QEAAAEAU0@$$QEAU0@@Z"(ptr %v87, ptr %v88)
  %t113 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v89, ptr %v87)
  %t114 = call ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %v89, ptr %v87)
  %t115 = load i32, ptr @"?moves@@3HA", align 4
  %t116 = icmp eq i32 %t115, 1
  br i1 %t116, label %L47, label %L48
L47:
  %t117 = load i32, ptr @"?move_assigns@@3HA", align 4
  %t118 = icmp eq i32 %t117, 1
  br label %L48
L48:
  %t119 = phi i1 [ false, %L46 ], [ %t118, %L47 ]
  br i1 %t119, label %L49, label %L50
L49:
  %t120 = load i32, ptr @"?copies@@3HA", align 4
  %t121 = icmp eq i32 %t120, 1
  br label %L50
L50:
  %t122 = phi i1 [ false, %L48 ], [ %t121, %L49 ]
  br i1 %t122, label %L51, label %L52
L51:
  %t123 = load i32, ptr @"?copy_assigns@@3HA", align 4
  %t124 = icmp eq i32 %t123, 1
  br label %L52
L52:
  %t125 = phi i1 [ false, %L50 ], [ %t124, %L51 ]
  br i1 %t125, label %L53, label %L54
L53:
  %t126 = load i32, ptr %v86, align 4
  %t127 = sub nsw i32 0, 1
  %t128 = icmp eq i32 %t126, %t127
  br label %L54
L54:
  %t129 = phi i1 [ false, %L52 ], [ %t128, %L53 ]
  br i1 %t129, label %L55, label %L56
L55:
  %t130 = load i32, ptr %v87, align 4
  %t131 = icmp eq i32 %t130, 7
  br label %L56
L56:
  %t132 = phi i1 [ false, %L54 ], [ %t131, %L55 ]
  br i1 %t132, label %L57, label %L58
L57:
  %t133 = load i32, ptr %v89, align 4
  %t134 = icmp eq i32 %t133, 7
  br label %L58
L58:
  %t135 = phi i1 [ false, %L56 ], [ %t134, %L57 ]
  br i1 %t135, label %L59, label %L60
L59:
  %t136 = load i32, ptr %v81, align 4
  %t137 = or i32 %t136, 8
  store i32 %t137, ptr %v81, align 4
  br label %L60
L60:
  %t138 = load i32, ptr %v81, align 4
  ret i32 %t138
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 4
  %t6 = call ptr @"??0C@@QEAA@$$QEAU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %this, i64 12
  %t8 = getelementptr inbounds i8, ptr %other, i64 12
  %t9 = call ptr @"??0MoveOnly@@QEAA@$$QEAU0@@Z"(ptr %t7, ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %this, i64 16
  %t11 = getelementptr inbounds i8, ptr %other, i64 16
  %t12 = call ptr @"??0CopyOnly@@QEAA@AEBU0@@Z"(ptr %t10, ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %this, i64 20
  %t14 = getelementptr inbounds i8, ptr %other, i64 20
  %t15 = load i32, ptr %t14, align 4
  store i32 %t15, ptr %t13, align 4
  ret ptr %this
}

$"??0D@@QEAA@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4D@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??4C@@QEAAAEAU0@$$QEAU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??4C@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 4
  %t6 = call ptr @"??4C@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %this, i64 12
  %t8 = getelementptr inbounds i8, ptr %other, i64 12
  %t9 = call ptr @"??4MoveOnly@@QEAAAEAU0@$$QEAU0@@Z"(ptr %t7, ptr %t8)
  %t10 = getelementptr inbounds i8, ptr %this, i64 16
  %t11 = getelementptr inbounds i8, ptr %other, i64 16
  %t12 = call ptr @"??4CopyOnly@@QEAAAEAU0@AEBU0@@Z"(ptr %t10, ptr %t11)
  %t13 = getelementptr inbounds i8, ptr %this, i64 20
  %t14 = getelementptr inbounds i8, ptr %other, i64 20
  %t15 = load i32, ptr %t14, align 4
  store i32 %t15, ptr %t13, align 4
  ret ptr %this
}

$"??4D@@QEAAAEAU0@$$QEAU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0E@@QEAA@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 4
  %t6 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %this, i64 12
  %t8 = getelementptr inbounds i8, ptr %other, i64 12
  %t9 = call ptr @"??0CopyOnly@@QEAA@AEBU0@@Z"(ptr %t7, ptr %t8)
  ret ptr %this
}

$"??0E@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4E@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 4
  %t2 = getelementptr inbounds i8, ptr %other, i64 4
  %t3 = call ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  %t5 = getelementptr inbounds i8, ptr %t2, i64 4
  %t6 = call ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %t4, ptr %t5)
  %t7 = getelementptr inbounds i8, ptr %this, i64 12
  %t8 = getelementptr inbounds i8, ptr %other, i64 12
  %t9 = call ptr @"??4CopyOnly@@QEAAAEAU0@AEBU0@@Z"(ptr %t7, ptr %t8)
  ret ptr %this
}

$"??4E@@QEAAAEAU0@AEBU0@@Z" = comdat any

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

