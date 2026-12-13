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
  %t22 = load i8, ptr %v73, align 1
  %t23 = trunc i8 %t22 to i3
  %t24 = zext i3 %t23 to i32
  %t25 = trunc i32 %t24 to i8
  %t26 = load i8, ptr %v74, align 1
  %t27 = and i8 %t26, -8
  %t28 = and i8 %t25, 7
  %t29 = shl i8 %t28, 0
  %t30 = or i8 %t27, %t29
  store i8 %t30, ptr %v74, align 1
  %t31 = load i8, ptr %v73, align 1
  %t32 = lshr i8 %t31, 3
  %t33 = trunc i8 %t32 to i5
  %t34 = zext i5 %t33 to i32
  %t35 = trunc i32 %t34 to i8
  %t36 = load i8, ptr %v74, align 1
  %t37 = and i8 %t36, -249
  %t38 = and i8 %t35, 31
  %t39 = shl i8 %t38, 3
  %t40 = or i8 %t37, %t39
  store i8 %t40, ptr %v74, align 1
  %t41 = getelementptr inbounds i8, ptr %v74, i64 1
  %t42 = getelementptr inbounds i8, ptr %v73, i64 1
  %t43 = load i8, ptr %t42, align 1
  %t44 = trunc i8 %t43 to i7
  %t45 = sext i7 %t44 to i32
  %t46 = trunc i32 %t45 to i8
  %t47 = load i8, ptr %t41, align 1
  %t48 = and i8 %t47, -128
  %t49 = and i8 %t46, 127
  %t50 = shl i8 %t49, 0
  %t51 = or i8 %t48, %t50
  store i8 %t51, ptr %t41, align 1
  %t52 = getelementptr inbounds i8, ptr %v74, i64 4
  %t53 = getelementptr inbounds i8, ptr %v73, i64 4
  %t54 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t52, ptr %t53)
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 8, i1 false)
  %t55 = getelementptr inbounds i8, ptr %v75, i64 4
  %t56 = call ptr @"??0C@@QEAA@H@Z"(ptr %t55, i32 0)
  %t57 = load i8, ptr %v74, align 1
  %t58 = trunc i8 %t57 to i3
  %t59 = zext i3 %t58 to i32
  %t60 = trunc i32 %t59 to i8
  %t61 = load i8, ptr %v75, align 1
  %t62 = and i8 %t61, -8
  %t63 = and i8 %t60, 7
  %t64 = shl i8 %t63, 0
  %t65 = or i8 %t62, %t64
  store i8 %t65, ptr %v75, align 1
  %t66 = load i8, ptr %v74, align 1
  %t67 = lshr i8 %t66, 3
  %t68 = trunc i8 %t67 to i5
  %t69 = zext i5 %t68 to i32
  %t70 = trunc i32 %t69 to i8
  %t71 = load i8, ptr %v75, align 1
  %t72 = and i8 %t71, -249
  %t73 = and i8 %t70, 31
  %t74 = shl i8 %t73, 3
  %t75 = or i8 %t72, %t74
  store i8 %t75, ptr %v75, align 1
  %t76 = getelementptr inbounds i8, ptr %v75, i64 1
  %t77 = getelementptr inbounds i8, ptr %v74, i64 1
  %t78 = load i8, ptr %t77, align 1
  %t79 = trunc i8 %t78 to i7
  %t80 = sext i7 %t79 to i32
  %t81 = trunc i32 %t80 to i8
  %t82 = load i8, ptr %t76, align 1
  %t83 = and i8 %t82, -128
  %t84 = and i8 %t81, 127
  %t85 = shl i8 %t84, 0
  %t86 = or i8 %t83, %t85
  store i8 %t86, ptr %t76, align 1
  %t87 = getelementptr inbounds i8, ptr %v75, i64 4
  %t88 = getelementptr inbounds i8, ptr %v74, i64 4
  %t89 = call ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %t87, ptr %t88)
  %t90 = load i8, ptr %v75, align 1
  %t91 = trunc i8 %t90 to i3
  %t92 = zext i3 %t91 to i32
  %t93 = icmp eq i32 %t92, 5
  br i1 %t93, label %L1, label %L2
L1:
  %t94 = load i8, ptr %v75, align 1
  %t95 = lshr i8 %t94, 3
  %t96 = trunc i8 %t95 to i5
  %t97 = zext i5 %t96 to i32
  %t98 = icmp eq i32 %t97, 17
  br label %L2
L2:
  %t99 = phi i1 [ false, %L0 ], [ %t98, %L1 ]
  br i1 %t99, label %L3, label %L4
L3:
  %t100 = getelementptr inbounds i8, ptr %v75, i64 1
  %t101 = load i8, ptr %t100, align 1
  %t102 = trunc i8 %t101 to i7
  %t103 = sext i7 %t102 to i32
  %t104 = sub nsw i32 0, 9
  %t105 = icmp eq i32 %t103, %t104
  br label %L4
L4:
  %t106 = phi i1 [ false, %L2 ], [ %t105, %L3 ]
  br i1 %t106, label %L5, label %L6
L5:
  %t107 = getelementptr inbounds i8, ptr %v75, i64 4
  %t108 = load i32, ptr %t107, align 4
  %t109 = icmp eq i32 %t108, 4
  br label %L6
L6:
  %t110 = phi i1 [ false, %L4 ], [ %t109, %L5 ]
  br i1 %t110, label %L7, label %L8
L7:
  %t111 = load i32, ptr %v72, align 4
  %t112 = or i32 %t111, 1
  store i32 %t112, ptr %v72, align 4
  br label %L8
L8:
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 12, i1 false)
  %t113 = getelementptr inbounds i8, ptr %v76, i64 4
  %t114 = call ptr @"??0C@@QEAA@H@Z"(ptr %t113, i32 0)
  store i32 305419896, ptr %v76, align 4
  %t115 = getelementptr inbounds i8, ptr %v76, i64 4
  store i32 6, ptr %t115, align 4
  %t116 = getelementptr inbounds i8, ptr %v76, i64 8
  store i8 113, ptr %t116, align 1
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v77, ptr align 4 %v76, i64 4, i1 false)
  %t117 = getelementptr inbounds i8, ptr %v77, i64 4
  %t118 = getelementptr inbounds i8, ptr %v76, i64 4
  %t119 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t117, ptr %t118)
  %t120 = getelementptr inbounds i8, ptr %v77, i64 8
  %t121 = getelementptr inbounds i8, ptr %v76, i64 8
  %t122 = load i8, ptr %t121, align 1
  store i8 %t122, ptr %t120, align 1
  %t123 = load i32, ptr %v77, align 4
  %t124 = icmp eq i32 %t123, 305419896
  br i1 %t124, label %L9, label %L10
L9:
  %t125 = getelementptr inbounds i8, ptr %v77, i64 4
  %t126 = load i32, ptr %t125, align 4
  %t127 = icmp eq i32 %t126, 6
  br label %L10
L10:
  %t128 = phi i1 [ false, %L8 ], [ %t127, %L9 ]
  br i1 %t128, label %L11, label %L12
L11:
  %t129 = getelementptr inbounds i8, ptr %v77, i64 8
  %t130 = load i8, ptr %t129, align 1
  %t131 = sext i8 %t130 to i32
  %t132 = sext i8 113 to i32
  %t133 = icmp eq i32 %t131, %t132
  br label %L12
L12:
  %t134 = phi i1 [ false, %L10 ], [ %t133, %L11 ]
  br i1 %t134, label %L13, label %L14
L13:
  %t135 = load i32, ptr %v72, align 4
  %t136 = or i32 %t135, 2
  store i32 %t136, ptr %v72, align 4
  br label %L14
L14:
  %t137 = call ptr @"??0W@@QEAA@H@Z"(ptr %v78, i32 7)
  store ptr @"??_7V@@6B@", ptr %v79, align 8
  %t138 = getelementptr inbounds i8, ptr %v79, i64 8
  %t139 = getelementptr inbounds i8, ptr %v78, i64 8
  %t140 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %t138, ptr %t139)
  %t141 = call ptr @"??0W@@QEAA@H@Z"(ptr %v80, i32 1)
  %t142 = getelementptr inbounds i8, ptr %v80, i64 8
  %t143 = getelementptr inbounds i8, ptr %v78, i64 8
  %t144 = call ptr @"??4C@@QEAAAEAU0@AEBU0@@Z"(ptr %t142, ptr %t143)
  %t145 = load ptr, ptr %v79, align 8
  %t146 = getelementptr inbounds ptr, ptr %t145, i64 0
  %t147 = load ptr, ptr %t146, align 8
  %t148 = call i32 %t147(ptr %v79)
  %t149 = icmp eq i32 %t148, 1
  br i1 %t149, label %L15, label %L16
L15:
  %t150 = load ptr, ptr %v80, align 8
  %t151 = getelementptr inbounds ptr, ptr %t150, i64 0
  %t152 = load ptr, ptr %t151, align 8
  %t153 = call i32 %t152(ptr %v80)
  %t154 = icmp eq i32 %t153, 9
  br label %L16
L16:
  %t155 = phi i1 [ false, %L14 ], [ %t154, %L15 ]
  br i1 %t155, label %L17, label %L18
L17:
  %t156 = load i32, ptr %v72, align 4
  %t157 = or i32 %t156, 4
  store i32 %t157, ptr %v72, align 4
  br label %L18
L18:
  call void @llvm.memset.p0.i64(ptr align 4 %v81, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 1 %v81, i8 0, i64 1, i1 false)
  %t158 = call ptr @"??0C@@QEAA@H@Z"(ptr %v81, i32 0)
  store i32 8, ptr %v81, align 4
  %t159 = getelementptr inbounds i8, ptr %v81, i64 4
  store i32 9, ptr %t159, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 1 %v82, ptr align 1 %v81, i64 1, i1 false)
  %t160 = call ptr @"??0C@@QEAA@AEBU0@@Z"(ptr %v82, ptr %v81)
  %t161 = getelementptr inbounds i8, ptr %v82, i64 4
  %t162 = getelementptr inbounds i8, ptr %v81, i64 4
  %t163 = load i32, ptr %t162, align 4
  store i32 %t163, ptr %t161, align 4
  %t164 = load i32, ptr %v82, align 4
  %t165 = icmp eq i32 %t164, 8
  br i1 %t165, label %L19, label %L20
L19:
  %t166 = getelementptr inbounds i8, ptr %v82, i64 4
  %t167 = load i32, ptr %t166, align 4
  %t168 = icmp eq i32 %t167, 9
  br label %L20
L20:
  %t169 = phi i1 [ false, %L18 ], [ %t168, %L19 ]
  br i1 %t169, label %L21, label %L22
L21:
  %t170 = load i32, ptr %v72, align 4
  %t171 = or i32 %t170, 8
  store i32 %t171, ptr %v72, align 4
  br label %L22
L22:
  %t172 = call ptr @"??0D@@QEAA@XZ"(ptr %v83, i32 1)
  %t173 = load ptr, ptr %v83, align 8
  %t174 = getelementptr inbounds i8, ptr %t173, i64 4
  %t175 = load i32, ptr %t174, align 4
  %t176 = sext i32 %t175 to i64
  %t177 = getelementptr inbounds i8, ptr %v83, i64 %t176
  store i32 40, ptr %t177, align 4
  %t178 = load ptr, ptr %v83, align 8
  %t179 = getelementptr inbounds i8, ptr %t178, i64 4
  %t180 = load i32, ptr %t179, align 4
  %t181 = sext i32 %t180 to i64
  %t182 = getelementptr inbounds i8, ptr %v83, i64 %t181
  %t183 = getelementptr inbounds i8, ptr %t182, i64 4
  store i32 41, ptr %t183, align 4
  %t184 = getelementptr inbounds i8, ptr %v83, i64 8
  store i32 11, ptr %t184, align 4
  %t185 = getelementptr inbounds i8, ptr %v83, i64 24
  store i32 21, ptr %t185, align 4
  %t186 = getelementptr inbounds i8, ptr %v83, i64 32
  store i32 31, ptr %t186, align 4
  %t187 = call ptr @"??0D@@QEAA@AEBU0@@Z"(ptr %v84, ptr %v83, i32 1)
  %t188 = call ptr @"??0D@@QEAA@XZ"(ptr %v85, i32 1)
  %t189 = call ptr @"??4D@@QEAAAEAU0@AEBU0@@Z"(ptr %v85, ptr %v84)
  %t190 = getelementptr inbounds i8, ptr %v85, i64 16
  store ptr %t190, ptr %v86, align 8
  %t191 = load ptr, ptr %v85, align 8
  %t192 = getelementptr inbounds i8, ptr %t191, i64 4
  %t193 = load i32, ptr %t192, align 4
  %t194 = sext i32 %t193 to i64
  %t195 = getelementptr inbounds i8, ptr %v85, i64 %t194
  %t196 = load i32, ptr %t195, align 4
  %t197 = icmp eq i32 %t196, 40
  br i1 %t197, label %L23, label %L24
L23:
  %t198 = load ptr, ptr %v85, align 8
  %t199 = getelementptr inbounds i8, ptr %t198, i64 4
  %t200 = load i32, ptr %t199, align 4
  %t201 = sext i32 %t200 to i64
  %t202 = getelementptr inbounds i8, ptr %v85, i64 %t201
  %t203 = getelementptr inbounds i8, ptr %t202, i64 4
  %t204 = load i32, ptr %t203, align 4
  %t205 = icmp eq i32 %t204, 41
  br label %L24
L24:
  %t206 = phi i1 [ false, %L22 ], [ %t205, %L23 ]
  br i1 %t206, label %L25, label %L26
L25:
  %t207 = getelementptr inbounds i8, ptr %v85, i64 8
  %t208 = load i32, ptr %t207, align 4
  %t209 = icmp eq i32 %t208, 11
  br label %L26
L26:
  %t210 = phi i1 [ false, %L24 ], [ %t209, %L25 ]
  br i1 %t210, label %L27, label %L28
L27:
  %t211 = load ptr, ptr %v86, align 8
  %t212 = getelementptr inbounds i8, ptr %t211, i64 8
  %t213 = load i32, ptr %t212, align 4
  %t214 = icmp eq i32 %t213, 21
  br label %L28
L28:
  %t215 = phi i1 [ false, %L26 ], [ %t214, %L27 ]
  br i1 %t215, label %L29, label %L30
L29:
  %t216 = load ptr, ptr %v86, align 8
  %t217 = load ptr, ptr %t216, align 8
  %t218 = getelementptr inbounds i8, ptr %t217, i64 4
  %t219 = load i32, ptr %t218, align 4
  %t220 = sext i32 %t219 to i64
  %t221 = getelementptr inbounds i8, ptr %t216, i64 %t220
  %t222 = load i32, ptr %t221, align 4
  %t223 = icmp eq i32 %t222, 40
  br label %L30
L30:
  %t224 = phi i1 [ false, %L28 ], [ %t223, %L29 ]
  br i1 %t224, label %L31, label %L32
L31:
  %t225 = getelementptr inbounds i8, ptr %v85, i64 32
  %t226 = load i32, ptr %t225, align 4
  %t227 = icmp eq i32 %t226, 31
  br label %L32
L32:
  %t228 = phi i1 [ false, %L30 ], [ %t227, %L31 ]
  br i1 %t228, label %L33, label %L34
L33:
  %t229 = load i32, ptr %v72, align 4
  %t230 = or i32 %t229, 16
  store i32 %t230, ptr %v72, align 4
  br label %L34
L34:
  %t231 = load i32, ptr %v72, align 4
  ret i32 %t231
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

