target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?copies@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v72 = alloca i32, align 4
  %v73 = alloca [8 x i8], align 4
  %v74 = alloca [8 x i8], align 4
  %v75 = alloca [8 x i8], align 4
  %v76 = alloca [12 x i8], align 4
  %v77 = alloca [12 x i8], align 4
  %v78 = alloca [16 x i8], align 8
  %v79 = alloca [16 x i8], align 8
  %v80 = alloca [16 x i8], align 8
  %v81 = alloca [8 x i8], align 4
  %v82 = alloca [8 x i8], align 4
  %v83 = alloca [48 x i8], align 8
  %v84 = alloca [48 x i8], align 8
  %v85 = alloca [48 x i8], align 8
  %v86 = alloca ptr, align 8
  store i32 0, ptr %v72, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v73, align 1
  %t1 = and i32 %t0, -8
  %t2 = and i32 5, 7
  %t3 = shl i32 %t2, 0
  %t4 = or i32 %t1, %t3
  store i32 %t4, ptr %v73, align 1
  %t5 = load i32, ptr %v73, align 1
  %t6 = and i32 %t5, -249
  %t7 = and i32 17, 31
  %t8 = shl i32 %t7, 3
  %t9 = or i32 %t6, %t8
  store i32 %t9, ptr %v73, align 1
  %t10 = getelementptr inbounds i8, ptr %v73, i64 1
  %t11 = sub nsw i32 0, 9
  %t12 = getelementptr inbounds i8, ptr %t10, i64 -1
  %t13 = load i32, ptr %t12, align 1
  %t14 = and i32 %t13, -32513
  %t15 = and i32 %t11, 127
  %t16 = shl i32 %t15, 8
  %t17 = or i32 %t14, %t16
  store i32 %t17, ptr %t12, align 1
  %t18 = getelementptr inbounds i8, ptr %v73, i64 4
  %t19 = call ptr @"??0C@@QEAA@H@Z"(ptr %t18, i32 4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v74, ptr align 4 %v73, i64 2, i1 false)
  %t20 = getelementptr inbounds i8, ptr %v74, i64 4
  %t21 = getelementptr inbounds i8, ptr %v73, i64 4
  %t22 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t20, ptr %t21)
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 8, i1 false)
  %t23 = getelementptr inbounds i8, ptr %v75, i64 4
  %t24 = call ptr @"??0C@@QEAA@H@Z"(ptr %t23, i32 0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v75, ptr align 4 %v74, i64 2, i1 false)
  %t25 = getelementptr inbounds i8, ptr %v75, i64 4
  %t26 = getelementptr inbounds i8, ptr %v74, i64 4
  %t27 = call ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %t25, ptr %t26)
  %t28 = load i8, ptr %v75, align 1
  %t29 = trunc i8 %t28 to i3
  %t30 = zext i3 %t29 to i32
  %t31 = icmp eq i32 %t30, 5
  br i1 %t31, label %L1, label %L2
L1:
  %t32 = load i8, ptr %v75, align 1
  %t33 = lshr i8 %t32, 3
  %t34 = trunc i8 %t33 to i5
  %t35 = zext i5 %t34 to i32
  %t36 = icmp eq i32 %t35, 17
  br label %L2
L2:
  %t37 = phi i1 [ false, %L0 ], [ %t36, %L1 ]
  br i1 %t37, label %L3, label %L4
L3:
  %t38 = getelementptr inbounds i8, ptr %v75, i64 1
  %t39 = load i8, ptr %t38, align 1
  %t40 = trunc i8 %t39 to i7
  %t41 = sext i7 %t40 to i32
  %t42 = sub nsw i32 0, 9
  %t43 = icmp eq i32 %t41, %t42
  br label %L4
L4:
  %t44 = phi i1 [ false, %L2 ], [ %t43, %L3 ]
  br i1 %t44, label %L5, label %L6
L5:
  %t45 = getelementptr inbounds i8, ptr %v75, i64 4
  %t46 = load i32, ptr %t45, align 4
  %t47 = icmp eq i32 %t46, 4
  br label %L6
L6:
  %t48 = phi i1 [ false, %L4 ], [ %t47, %L5 ]
  br i1 %t48, label %L7, label %L8
L7:
  %t49 = load i32, ptr %v72, align 4
  %t50 = or i32 %t49, 1
  store i32 %t50, ptr %v72, align 4
  br label %L8
L8:
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 12, i1 false)
  %t51 = getelementptr inbounds i8, ptr %v76, i64 4
  %t52 = call ptr @"??0C@@QEAA@H@Z"(ptr %t51, i32 0)
  store i32 305419896, ptr %v76, align 4
  %t53 = getelementptr inbounds i8, ptr %v76, i64 4
  store i32 6, ptr %t53, align 4
  %t54 = getelementptr inbounds i8, ptr %v76, i64 8
  store i8 113, ptr %t54, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v77, ptr align 4 %v76, i64 4, i1 false)
  %t55 = getelementptr inbounds i8, ptr %v77, i64 4
  %t56 = getelementptr inbounds i8, ptr %v76, i64 4
  %t57 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t55, ptr %t56)
  %t58 = getelementptr inbounds i8, ptr %v77, i64 8
  %t59 = getelementptr inbounds i8, ptr %v76, i64 8
  %t60 = load i8, ptr %t59, align 1
  store i8 %t60, ptr %t58, align 1
  %t61 = load i32, ptr %v77, align 4
  %t62 = icmp eq i32 %t61, 305419896
  br i1 %t62, label %L9, label %L10
L9:
  %t63 = getelementptr inbounds i8, ptr %v77, i64 4
  %t64 = load i32, ptr %t63, align 4
  %t65 = icmp eq i32 %t64, 6
  br label %L10
L10:
  %t66 = phi i1 [ false, %L8 ], [ %t65, %L9 ]
  br i1 %t66, label %L11, label %L12
L11:
  %t67 = getelementptr inbounds i8, ptr %v77, i64 8
  %t68 = load i8, ptr %t67, align 1
  %t69 = sext i8 %t68 to i32
  %t70 = sext i8 113 to i32
  %t71 = icmp eq i32 %t69, %t70
  br label %L12
L12:
  %t72 = phi i1 [ false, %L10 ], [ %t71, %L11 ]
  br i1 %t72, label %L13, label %L14
L13:
  %t73 = load i32, ptr %v72, align 4
  %t74 = or i32 %t73, 2
  store i32 %t74, ptr %v72, align 4
  br label %L14
L14:
  %t75 = call ptr @"??0W@@QEAA@H@Z"(ptr %v78, i32 7)
  store ptr @"??_7V@@6B@", ptr %v79, align 8
  %t76 = getelementptr inbounds i8, ptr %v79, i64 8
  %t77 = getelementptr inbounds i8, ptr %v78, i64 8
  %t78 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t76, ptr %t77)
  %t79 = call ptr @"??0W@@QEAA@H@Z"(ptr %v80, i32 1)
  %t80 = getelementptr inbounds i8, ptr %v80, i64 8
  %t81 = getelementptr inbounds i8, ptr %v78, i64 8
  %t82 = call ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %t80, ptr %t81)
  %t83 = call i32 @"?f@V@@UEBAHXZ"(ptr %v79)
  %t84 = icmp eq i32 %t83, 1
  br i1 %t84, label %L15, label %L16
L15:
  %t85 = call i32 @"?f@W@@UEBAHXZ"(ptr %v80)
  %t86 = icmp eq i32 %t85, 9
  br label %L16
L16:
  %t87 = phi i1 [ false, %L14 ], [ %t86, %L15 ]
  br i1 %t87, label %L17, label %L18
L17:
  %t88 = load i32, ptr %v72, align 4
  %t89 = or i32 %t88, 4
  store i32 %t89, ptr %v72, align 4
  br label %L18
L18:
  call void @llvm.memset.p0.i64(ptr align 4 %v81, i8 0, i64 8, i1 false)
  %t90 = call ptr @"??0C@@QEAA@H@Z"(ptr %v81, i32 0)
  store i32 8, ptr %v81, align 4
  %t91 = getelementptr inbounds i8, ptr %v81, i64 4
  store i32 9, ptr %t91, align 4
  %t92 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v82, ptr %v81)
  %t93 = getelementptr inbounds i8, ptr %v82, i64 4
  %t94 = getelementptr inbounds i8, ptr %v81, i64 4
  %t95 = load i32, ptr %t94, align 4
  store i32 %t95, ptr %t93, align 4
  %t96 = load i32, ptr %v82, align 4
  %t97 = icmp eq i32 %t96, 8
  br i1 %t97, label %L19, label %L20
L19:
  %t98 = getelementptr inbounds i8, ptr %v82, i64 4
  %t99 = load i32, ptr %t98, align 4
  %t100 = icmp eq i32 %t99, 9
  br label %L20
L20:
  %t101 = phi i1 [ false, %L18 ], [ %t100, %L19 ]
  br i1 %t101, label %L21, label %L22
L21:
  %t102 = load i32, ptr %v72, align 4
  %t103 = or i32 %t102, 8
  store i32 %t103, ptr %v72, align 4
  br label %L22
L22:
  %t104 = call ptr @"??0D@@QEAA@XZ"(ptr %v83, i32 1)
  %t105 = load ptr, ptr %v83, align 8
  %t106 = getelementptr inbounds i8, ptr %t105, i64 4
  %t107 = load i32, ptr %t106, align 4
  %t108 = sext i32 %t107 to i64
  %t109 = getelementptr inbounds i8, ptr %v83, i64 %t108
  store i32 40, ptr %t109, align 4
  %t110 = load ptr, ptr %v83, align 8
  %t111 = getelementptr inbounds i8, ptr %t110, i64 4
  %t112 = load i32, ptr %t111, align 4
  %t113 = sext i32 %t112 to i64
  %t114 = getelementptr inbounds i8, ptr %v83, i64 %t113
  %t115 = getelementptr inbounds i8, ptr %t114, i64 4
  store i32 41, ptr %t115, align 4
  %t116 = getelementptr inbounds i8, ptr %v83, i64 8
  store i32 11, ptr %t116, align 4
  %t117 = getelementptr inbounds i8, ptr %v83, i64 24
  store i32 21, ptr %t117, align 4
  %t118 = getelementptr inbounds i8, ptr %v83, i64 32
  store i32 31, ptr %t118, align 4
  %t119 = call ptr @"??0D@@QEAA@AEBU0@@Z"(ptr %v84, ptr %v83, i32 1)
  %t120 = call ptr @"??0D@@QEAA@XZ"(ptr %v85, i32 1)
  %t121 = call ptr @"??4D@@QEAAAEAU0@AEBU0@@Z"(ptr %v85, ptr %v84)
  %t122 = getelementptr inbounds i8, ptr %v85, i64 16
  store ptr %t122, ptr %v86, align 8
  %t123 = load ptr, ptr %v85, align 8
  %t124 = getelementptr inbounds i8, ptr %t123, i64 4
  %t125 = load i32, ptr %t124, align 4
  %t126 = sext i32 %t125 to i64
  %t127 = getelementptr inbounds i8, ptr %v85, i64 %t126
  %t128 = load i32, ptr %t127, align 4
  %t129 = icmp eq i32 %t128, 40
  br i1 %t129, label %L23, label %L24
L23:
  %t130 = load ptr, ptr %v85, align 8
  %t131 = getelementptr inbounds i8, ptr %t130, i64 4
  %t132 = load i32, ptr %t131, align 4
  %t133 = sext i32 %t132 to i64
  %t134 = getelementptr inbounds i8, ptr %v85, i64 %t133
  %t135 = getelementptr inbounds i8, ptr %t134, i64 4
  %t136 = load i32, ptr %t135, align 4
  %t137 = icmp eq i32 %t136, 41
  br label %L24
L24:
  %t138 = phi i1 [ false, %L22 ], [ %t137, %L23 ]
  br i1 %t138, label %L25, label %L26
L25:
  %t139 = getelementptr inbounds i8, ptr %v85, i64 8
  %t140 = load i32, ptr %t139, align 4
  %t141 = icmp eq i32 %t140, 11
  br label %L26
L26:
  %t142 = phi i1 [ false, %L24 ], [ %t141, %L25 ]
  br i1 %t142, label %L27, label %L28
L27:
  %t143 = load ptr, ptr %v86, align 8
  %t144 = getelementptr inbounds i8, ptr %t143, i64 8
  %t145 = load i32, ptr %t144, align 4
  %t146 = icmp eq i32 %t145, 21
  br label %L28
L28:
  %t147 = phi i1 [ false, %L26 ], [ %t146, %L27 ]
  br i1 %t147, label %L29, label %L30
L29:
  %t148 = load ptr, ptr %v86, align 8
  %t149 = load ptr, ptr %t148, align 8
  %t150 = getelementptr inbounds i8, ptr %t149, i64 4
  %t151 = load i32, ptr %t150, align 4
  %t152 = sext i32 %t151 to i64
  %t153 = getelementptr inbounds i8, ptr %t148, i64 %t152
  %t154 = load i32, ptr %t153, align 4
  %t155 = icmp eq i32 %t154, 40
  br label %L30
L30:
  %t156 = phi i1 [ false, %L28 ], [ %t155, %L29 ]
  br i1 %t156, label %L31, label %L32
L31:
  %t157 = getelementptr inbounds i8, ptr %v85, i64 32
  %t158 = load i32, ptr %t157, align 4
  %t159 = icmp eq i32 %t158, 31
  br label %L32
L32:
  %t160 = phi i1 [ false, %L30 ], [ %t159, %L31 ]
  br i1 %t160, label %L33, label %L34
L33:
  %t161 = load i32, ptr %v72, align 4
  %t162 = or i32 %t161, 16
  store i32 %t162, ptr %v72, align 4
  br label %L34
L34:
  %t163 = load i32, ptr %v72, align 4
  ret i32 %t163
}

define linkonce_odr dso_local ptr @"??0D@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8D@@7BM1@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8D@@7BM2@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 40
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = call ptr @"??0C@@QEAA@H@Z"(ptr %t2, i32 0)
  br label %L2
L2:
  %t4 = call ptr @"??0M1@@QEAA@XZ"(ptr %this, i32 0)
  %t5 = getelementptr inbounds i8, ptr %this, i64 16
  %t6 = call ptr @"??0M2@@QEAA@XZ"(ptr %t5, i32 0)
  %t7 = getelementptr inbounds i8, ptr %this, i64 32
  store i32 30, ptr %t7, align 4
  ret ptr %this
}

$"??0D@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0D@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8D@@7BM1@@@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store ptr @"??_8D@@7BM2@@@", ptr %t0, align 8
  %t1 = getelementptr inbounds i8, ptr %this, i64 40
  %t2 = load ptr, ptr %other, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %other, i64 %t5
  %t7 = load i32, ptr %t6, align 4
  store i32 %t7, ptr %t1, align 4
  %t8 = getelementptr inbounds i8, ptr %t1, i64 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 4
  %t10 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t8, ptr %t9)
  br label %L2
L2:
  %t11 = call ptr @"??0M1@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 0)
  %t12 = getelementptr inbounds i8, ptr %this, i64 16
  %t13 = getelementptr inbounds i8, ptr %other, i64 16
  %t14 = call ptr @"??0M2@@QEAA@AEBU0@@Z"(ptr %t12, ptr %t13, i32 0)
  %t15 = getelementptr inbounds i8, ptr %this, i64 32
  %t16 = getelementptr inbounds i8, ptr %other, i64 32
  %t17 = load i32, ptr %t16, align 4
  store i32 %t17, ptr %t15, align 4
  ret ptr %this
}

$"??0D@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4D@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = call ptr @"??4M1@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other)
  %t1 = getelementptr inbounds i8, ptr %this, i64 16
  %t2 = getelementptr inbounds i8, ptr %other, i64 16
  %t3 = call ptr @"??4M2@@QEAAAEAU0@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %this, i64 32
  %t5 = getelementptr inbounds i8, ptr %other, i64 32
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t4, align 4
  ret ptr %this
}

$"??4D@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M1@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8M1@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = call ptr @"??0C@@QEAA@H@Z"(ptr %t1, i32 0)
  br label %L2
L2:
  %t3 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 10, ptr %t3, align 4
  ret ptr %this
}

$"??0M1@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0M2@@QEAA@XZ"(ptr %this, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8M2@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = call ptr @"??0C@@QEAA@H@Z"(ptr %t1, i32 0)
  br label %L2
L2:
  %t3 = getelementptr inbounds i8, ptr %this, i64 8
  store i32 20, ptr %t3, align 4
  ret ptr %this
}

$"??0M2@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0M1@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8M1@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t0, align 4
  %t7 = getelementptr inbounds i8, ptr %t0, i64 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  %t9 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t7, ptr %t8)
  br label %L2
L2:
  %t10 = getelementptr inbounds i8, ptr %this, i64 8
  %t11 = getelementptr inbounds i8, ptr %other, i64 8
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %t10, align 4
  ret ptr %this
}

$"??0M1@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0M2@@QEAA@AEBU0@@Z"(ptr %this, ptr %other, i32 %is_most_derived) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %whole = icmp ne i32 %is_most_derived, 0
  br i1 %whole, label %L1, label %L2
L1:
  store ptr @"??_8M2@@7B@", ptr %this, align 8
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  %t1 = load ptr, ptr %other, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  %t3 = load i32, ptr %t2, align 4
  %t4 = sext i32 %t3 to i64
  %t5 = getelementptr inbounds i8, ptr %other, i64 %t4
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %t0, align 4
  %t7 = getelementptr inbounds i8, ptr %t0, i64 4
  %t8 = getelementptr inbounds i8, ptr %t5, i64 4
  %t9 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t7, ptr %t8)
  br label %L2
L2:
  %t10 = getelementptr inbounds i8, ptr %this, i64 8
  %t11 = getelementptr inbounds i8, ptr %other, i64 8
  %t12 = load i32, ptr %t11, align 4
  store i32 %t12, ptr %t10, align 4
  ret ptr %this
}

$"??0M2@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4M1@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %this, i64 %t3
  %t5 = load ptr, ptr %other, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %other, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %t4, align 4
  %t11 = getelementptr inbounds i8, ptr %t4, i64 4
  %t12 = getelementptr inbounds i8, ptr %t9, i64 4
  %t13 = call ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %t11, ptr %t12)
  %t14 = getelementptr inbounds i8, ptr %this, i64 8
  %t15 = getelementptr inbounds i8, ptr %other, i64 8
  %t16 = load i32, ptr %t15, align 4
  store i32 %t16, ptr %t14, align 4
  ret ptr %this
}

$"??4M1@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??4M2@@QEAAAEAU0@AEBU0@@Z"(ptr %this, ptr %other) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 4
  %t2 = load i32, ptr %t1, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds i8, ptr %this, i64 %t3
  %t5 = load ptr, ptr %other, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %other, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  store i32 %t10, ptr %t4, align 4
  %t11 = getelementptr inbounds i8, ptr %t4, i64 4
  %t12 = getelementptr inbounds i8, ptr %t9, i64 4
  %t13 = call ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %t11, ptr %t12)
  %t14 = getelementptr inbounds i8, ptr %this, i64 8
  %t15 = getelementptr inbounds i8, ptr %other, i64 8
  %t16 = load i32, ptr %t15, align 4
  store i32 %t16, ptr %t14, align 4
  ret ptr %this
}

$"??4M2@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0C@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v17 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v17, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v17, align 8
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
  %v19 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v19, align 8
  %t0 = load ptr, ptr %v19, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %this.addr, align 8
  store i32 %t1, ptr %t2, align 4
  %t3 = load i32, ptr @"?copies@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?copies@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??4C@@QEAAAEAU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0W@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v52 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v52, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v52, align 4
  %t2 = call ptr @"??0V@@QEAA@H@Z"(ptr %t0, i32 %t1)
  store ptr @"??_7W@@6B@", ptr %t0, align 8
  %t3 = load ptr, ptr %this.addr, align 8
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0W@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?f@V@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"?f@V@@UEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?f@W@@UEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 2, %t2
  ret i32 %t3
}

$"?f@W@@UEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0V@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v43 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v43, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7V@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  %t3 = load i32, ptr %v43, align 4
  %t4 = call ptr @"??0C@@QEAA@H@Z"(ptr %t2, i32 %t3)
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0V@@QEAA@H@Z" = comdat any

@"??_7V@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@V@@UEBAHXZ", ptr @"??_GV@@UEAAPEAXI@Z"], comdat, align 8

$"??_7V@@6B@" = comdat any

@"??_7W@@6B@" = linkonce_odr dso_local unnamed_addr constant [2 x ptr] [ptr @"?f@W@@UEBAHXZ", ptr @"??_GW@@UEAAPEAXI@Z"], comdat, align 8

$"??_7W@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GV@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GV@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GW@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GW@@UEAAPEAXI@Z" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

$"??_8D@@7BM1@@@" = comdat any

@"??_8D@@7BM1@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 40], comdat, align 4

$"??_8D@@7BM2@@@" = comdat any

@"??_8D@@7BM2@@@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 24], comdat, align 4

$"??_8M1@@7B@" = comdat any

@"??_8M1@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

$"??_8M2@@7B@" = comdat any

@"??_8M2@@7B@" = linkonce_odr dso_local unnamed_addr constant [2 x i32] [i32 0, i32 16], comdat, align 4

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

