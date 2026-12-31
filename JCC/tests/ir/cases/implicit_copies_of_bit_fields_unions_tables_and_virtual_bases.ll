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
  %t0 = trunc i32 5 to i8
  %t1 = load i8, ptr %v73, align 1
  %t2 = and i8 %t1, -8
  %t3 = and i8 %t0, 7
  %t4 = shl i8 %t3, 0
  %t5 = or i8 %t2, %t4
  store i8 %t5, ptr %v73, align 1
  %t6 = trunc i32 17 to i8
  %t7 = load i8, ptr %v73, align 1
  %t8 = and i8 %t7, -249
  %t9 = and i8 %t6, 31
  %t10 = shl i8 %t9, 3
  %t11 = or i8 %t8, %t10
  store i8 %t11, ptr %v73, align 1
  %t12 = getelementptr inbounds i8, ptr %v73, i64 1
  %t13 = sub nsw i32 0, 9
  %t14 = trunc i32 %t13 to i8
  %t15 = load i8, ptr %t12, align 1
  %t16 = and i8 %t15, -128
  %t17 = and i8 %t14, 127
  %t18 = shl i8 %t17, 0
  %t19 = or i8 %t16, %t18
  store i8 %t19, ptr %t12, align 1
  %t20 = getelementptr inbounds i8, ptr %v73, i64 4
  %t21 = call ptr @"??0C@@QEAA@H@Z"(ptr %t20, i32 4)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v74, ptr align 4 %v73, i64 2, i1 false)
  %t22 = getelementptr inbounds i8, ptr %v74, i64 4
  %t23 = getelementptr inbounds i8, ptr %v73, i64 4
  %t24 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t22, ptr %t23)
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 8, i1 false)
  %t25 = getelementptr inbounds i8, ptr %v75, i64 4
  %t26 = call ptr @"??0C@@QEAA@H@Z"(ptr %t25, i32 0)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v75, ptr align 4 %v74, i64 2, i1 false)
  %t27 = getelementptr inbounds i8, ptr %v75, i64 4
  %t28 = getelementptr inbounds i8, ptr %v74, i64 4
  %t29 = call ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %t27, ptr %t28)
  %t30 = load i8, ptr %v75, align 1
  %t31 = trunc i8 %t30 to i3
  %t32 = zext i3 %t31 to i32
  %t33 = icmp eq i32 %t32, 5
  br i1 %t33, label %L1, label %L2
L1:
  %t34 = load i8, ptr %v75, align 1
  %t35 = lshr i8 %t34, 3
  %t36 = trunc i8 %t35 to i5
  %t37 = zext i5 %t36 to i32
  %t38 = icmp eq i32 %t37, 17
  br label %L2
L2:
  %t39 = phi i1 [ false, %L0 ], [ %t38, %L1 ]
  br i1 %t39, label %L3, label %L4
L3:
  %t40 = getelementptr inbounds i8, ptr %v75, i64 1
  %t41 = load i8, ptr %t40, align 1
  %t42 = trunc i8 %t41 to i7
  %t43 = sext i7 %t42 to i32
  %t44 = sub nsw i32 0, 9
  %t45 = icmp eq i32 %t43, %t44
  br label %L4
L4:
  %t46 = phi i1 [ false, %L2 ], [ %t45, %L3 ]
  br i1 %t46, label %L5, label %L6
L5:
  %t47 = getelementptr inbounds i8, ptr %v75, i64 4
  %t48 = load i32, ptr %t47, align 4
  %t49 = icmp eq i32 %t48, 4
  br label %L6
L6:
  %t50 = phi i1 [ false, %L4 ], [ %t49, %L5 ]
  br i1 %t50, label %L7, label %L8
L7:
  %t51 = load i32, ptr %v72, align 4
  %t52 = or i32 %t51, 1
  store i32 %t52, ptr %v72, align 4
  br label %L8
L8:
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 12, i1 false)
  %t53 = getelementptr inbounds i8, ptr %v76, i64 4
  %t54 = call ptr @"??0C@@QEAA@H@Z"(ptr %t53, i32 0)
  store i32 305419896, ptr %v76, align 4
  %t55 = getelementptr inbounds i8, ptr %v76, i64 4
  store i32 6, ptr %t55, align 4
  %t56 = getelementptr inbounds i8, ptr %v76, i64 8
  store i8 113, ptr %t56, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v77, ptr align 4 %v76, i64 4, i1 false)
  %t57 = getelementptr inbounds i8, ptr %v77, i64 4
  %t58 = getelementptr inbounds i8, ptr %v76, i64 4
  %t59 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t57, ptr %t58)
  %t60 = getelementptr inbounds i8, ptr %v77, i64 8
  %t61 = getelementptr inbounds i8, ptr %v76, i64 8
  %t62 = load i8, ptr %t61, align 1
  store i8 %t62, ptr %t60, align 1
  %t63 = load i32, ptr %v77, align 4
  %t64 = icmp eq i32 %t63, 305419896
  br i1 %t64, label %L9, label %L10
L9:
  %t65 = getelementptr inbounds i8, ptr %v77, i64 4
  %t66 = load i32, ptr %t65, align 4
  %t67 = icmp eq i32 %t66, 6
  br label %L10
L10:
  %t68 = phi i1 [ false, %L8 ], [ %t67, %L9 ]
  br i1 %t68, label %L11, label %L12
L11:
  %t69 = getelementptr inbounds i8, ptr %v77, i64 8
  %t70 = load i8, ptr %t69, align 1
  %t71 = sext i8 %t70 to i32
  %t72 = sext i8 113 to i32
  %t73 = icmp eq i32 %t71, %t72
  br label %L12
L12:
  %t74 = phi i1 [ false, %L10 ], [ %t73, %L11 ]
  br i1 %t74, label %L13, label %L14
L13:
  %t75 = load i32, ptr %v72, align 4
  %t76 = or i32 %t75, 2
  store i32 %t76, ptr %v72, align 4
  br label %L14
L14:
  %t77 = call ptr @"??0W@@QEAA@H@Z"(ptr %v78, i32 7)
  store ptr @"??_7V@@6B@", ptr %v79, align 8
  %t78 = getelementptr inbounds i8, ptr %v79, i64 8
  %t79 = getelementptr inbounds i8, ptr %v78, i64 8
  %t80 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t78, ptr %t79)
  %t81 = call ptr @"??0W@@QEAA@H@Z"(ptr %v80, i32 1)
  %t82 = getelementptr inbounds i8, ptr %v80, i64 8
  %t83 = getelementptr inbounds i8, ptr %v78, i64 8
  %t84 = call ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %t82, ptr %t83)
  %t85 = call i32 @"?f@V@@UEBAHXZ"(ptr %v79)
  %t86 = icmp eq i32 %t85, 1
  br i1 %t86, label %L15, label %L16
L15:
  %t87 = call i32 @"?f@W@@UEBAHXZ"(ptr %v80)
  %t88 = icmp eq i32 %t87, 9
  br label %L16
L16:
  %t89 = phi i1 [ false, %L14 ], [ %t88, %L15 ]
  br i1 %t89, label %L17, label %L18
L17:
  %t90 = load i32, ptr %v72, align 4
  %t91 = or i32 %t90, 4
  store i32 %t91, ptr %v72, align 4
  br label %L18
L18:
  call void @llvm.memset.p0.i64(ptr align 4 %v81, i8 0, i64 8, i1 false)
  %t92 = call ptr @"??0C@@QEAA@H@Z"(ptr %v81, i32 0)
  store i32 8, ptr %v81, align 4
  %t93 = getelementptr inbounds i8, ptr %v81, i64 4
  store i32 9, ptr %t93, align 4
  %t94 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v82, ptr %v81)
  %t95 = getelementptr inbounds i8, ptr %v82, i64 4
  %t96 = getelementptr inbounds i8, ptr %v81, i64 4
  %t97 = load i32, ptr %t96, align 4
  store i32 %t97, ptr %t95, align 4
  %t98 = load i32, ptr %v82, align 4
  %t99 = icmp eq i32 %t98, 8
  br i1 %t99, label %L19, label %L20
L19:
  %t100 = getelementptr inbounds i8, ptr %v82, i64 4
  %t101 = load i32, ptr %t100, align 4
  %t102 = icmp eq i32 %t101, 9
  br label %L20
L20:
  %t103 = phi i1 [ false, %L18 ], [ %t102, %L19 ]
  br i1 %t103, label %L21, label %L22
L21:
  %t104 = load i32, ptr %v72, align 4
  %t105 = or i32 %t104, 8
  store i32 %t105, ptr %v72, align 4
  br label %L22
L22:
  %t106 = call ptr @"??0D@@QEAA@XZ"(ptr %v83, i32 1)
  %t107 = load ptr, ptr %v83, align 8
  %t108 = getelementptr inbounds i8, ptr %t107, i64 4
  %t109 = load i32, ptr %t108, align 4
  %t110 = sext i32 %t109 to i64
  %t111 = getelementptr inbounds i8, ptr %v83, i64 %t110
  store i32 40, ptr %t111, align 4
  %t112 = load ptr, ptr %v83, align 8
  %t113 = getelementptr inbounds i8, ptr %t112, i64 4
  %t114 = load i32, ptr %t113, align 4
  %t115 = sext i32 %t114 to i64
  %t116 = getelementptr inbounds i8, ptr %v83, i64 %t115
  %t117 = getelementptr inbounds i8, ptr %t116, i64 4
  store i32 41, ptr %t117, align 4
  %t118 = getelementptr inbounds i8, ptr %v83, i64 8
  store i32 11, ptr %t118, align 4
  %t119 = getelementptr inbounds i8, ptr %v83, i64 24
  store i32 21, ptr %t119, align 4
  %t120 = getelementptr inbounds i8, ptr %v83, i64 32
  store i32 31, ptr %t120, align 4
  %t121 = call ptr @"??0D@@QEAA@AEBU0@@Z"(ptr %v84, ptr %v83, i32 1)
  %t122 = call ptr @"??0D@@QEAA@XZ"(ptr %v85, i32 1)
  %t123 = call ptr @"??4D@@QEAAAEAU0@AEBU0@@Z"(ptr %v85, ptr %v84)
  %t124 = getelementptr inbounds i8, ptr %v85, i64 16
  store ptr %t124, ptr %v86, align 8
  %t125 = load ptr, ptr %v85, align 8
  %t126 = getelementptr inbounds i8, ptr %t125, i64 4
  %t127 = load i32, ptr %t126, align 4
  %t128 = sext i32 %t127 to i64
  %t129 = getelementptr inbounds i8, ptr %v85, i64 %t128
  %t130 = load i32, ptr %t129, align 4
  %t131 = icmp eq i32 %t130, 40
  br i1 %t131, label %L23, label %L24
L23:
  %t132 = load ptr, ptr %v85, align 8
  %t133 = getelementptr inbounds i8, ptr %t132, i64 4
  %t134 = load i32, ptr %t133, align 4
  %t135 = sext i32 %t134 to i64
  %t136 = getelementptr inbounds i8, ptr %v85, i64 %t135
  %t137 = getelementptr inbounds i8, ptr %t136, i64 4
  %t138 = load i32, ptr %t137, align 4
  %t139 = icmp eq i32 %t138, 41
  br label %L24
L24:
  %t140 = phi i1 [ false, %L22 ], [ %t139, %L23 ]
  br i1 %t140, label %L25, label %L26
L25:
  %t141 = getelementptr inbounds i8, ptr %v85, i64 8
  %t142 = load i32, ptr %t141, align 4
  %t143 = icmp eq i32 %t142, 11
  br label %L26
L26:
  %t144 = phi i1 [ false, %L24 ], [ %t143, %L25 ]
  br i1 %t144, label %L27, label %L28
L27:
  %t145 = load ptr, ptr %v86, align 8
  %t146 = getelementptr inbounds i8, ptr %t145, i64 8
  %t147 = load i32, ptr %t146, align 4
  %t148 = icmp eq i32 %t147, 21
  br label %L28
L28:
  %t149 = phi i1 [ false, %L26 ], [ %t148, %L27 ]
  br i1 %t149, label %L29, label %L30
L29:
  %t150 = load ptr, ptr %v86, align 8
  %t151 = load ptr, ptr %t150, align 8
  %t152 = getelementptr inbounds i8, ptr %t151, i64 4
  %t153 = load i32, ptr %t152, align 4
  %t154 = sext i32 %t153 to i64
  %t155 = getelementptr inbounds i8, ptr %t150, i64 %t154
  %t156 = load i32, ptr %t155, align 4
  %t157 = icmp eq i32 %t156, 40
  br label %L30
L30:
  %t158 = phi i1 [ false, %L28 ], [ %t157, %L29 ]
  br i1 %t158, label %L31, label %L32
L31:
  %t159 = getelementptr inbounds i8, ptr %v85, i64 32
  %t160 = load i32, ptr %t159, align 4
  %t161 = icmp eq i32 %t160, 31
  br label %L32
L32:
  %t162 = phi i1 [ false, %L30 ], [ %t161, %L31 ]
  br i1 %t162, label %L33, label %L34
L33:
  %t163 = load i32, ptr %v72, align 4
  %t164 = or i32 %t163, 16
  store i32 %t164, ptr %v72, align 4
  br label %L34
L34:
  %t165 = load i32, ptr %v72, align 4
  ret i32 %t165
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

