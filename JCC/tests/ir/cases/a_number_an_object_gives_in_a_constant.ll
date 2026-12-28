target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?numbers@@3PAHA" = internal global [8 x i8] c"\09\00\00\00\01\00\00\00", align 4

@"?rows@@3PAY01HA" = internal global [16 x i8] c"\09\00\00\00\00\00\00\00\09\00\00\00\09\00\00\00", align 16

@"?wide@@3QBNB" = internal constant [16 x i8] c"\00\00\00\00\00\00\22@\00\00\00\00\00\00\F0?", align 16

@"?agg@@3UAgg@@A" = internal global [16 x i8] c"\09\00\00\00\02\00\00\00\00\00\00\00\00\00\00\00", align 8

@"?made@@3UInit@@A" = internal global [8 x i8] c"\09\00\00\00\09\00\00\00", align 4

@"?cv@@3UV@@B" = internal constant [4 x i8] c"\07\00\00\00", align 4

@"?by_k@@3PAHA" = dso_local global [9 x i32] zeroinitializer, align 16

@"?by_v@@3PAHA" = dso_local global [7 x i32] zeroinitializer, align 16

@"?c1@@3HA" = internal global i32 3, align 4

@"?c2@@3HA" = internal global i32 3, align 4

@"?c3@@3HA" = internal global i32 4, align 4

@"?c4@@3HA" = internal global i32 4, align 4

@"?c5@@3HA" = internal global i32 3, align 4

@"?run_at_compile_time@@3HA" = internal global i32 11121, align 4

define dso_local i32 @"?label@@YAHH@Z"(i32 %a0) {
L0:
  %v89 = alloca i32, align 4
  store i32 %a0, ptr %v89, align 4
  %t0 = load i32, ptr %v89, align 4
  switch i32 %t0, label %L1 [
    i32 9, label %L2
    i32 10, label %L3
  ]
L2:
  ret i32 1
L3:
  ret i32 2
L1:
  ret i32 3
}

define dso_local i32 @"?given@@YAHH_J@Z"(i32 %a0, i64 %a1) {
L0:
  %v91 = alloca i32, align 4
  %v92 = alloca i64, align 8
  store i32 %a0, ptr %v91, align 4
  store i64 %a1, ptr %v92, align 8
  %t0 = load i32, ptr %v91, align 4
  %t1 = mul nsw i32 %t0, 100
  %t2 = load i64, ptr %v92, align 8
  %t3 = trunc i64 %t2 to i32
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v95 = alloca i32, align 4
  %v96 = alloca [44 x i8], align 4
  %v97 = alloca i32, align 4
  store i32 0, ptr %v95, align 4
  %t0 = getelementptr inbounds i8, ptr %v96, i64 4
  %t1 = call i32 @"??BQ@@QEBAHXZ"(ptr %m0)
  store i32 %t1, ptr %t0, align 4
  %t2 = trunc i32 255 to i16
  %t3 = load i16, ptr %v96, align 1
  %t4 = and i16 %t3, -512
  %t5 = and i16 %t2, 511
  %t6 = shl i16 %t5, 0
  %t7 = or i16 %t4, %t6
  store i16 %t7, ptr %v96, align 1
  store i32 9, ptr %v97, align 4
  %t8 = sext i32 0 to i64
  %t9 = mul i64 %t8, 4
  %t10 = getelementptr inbounds i8, ptr @"?numbers@@3PAHA", i64 %t9
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp eq i32 %t11, 9
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 4
  %t15 = getelementptr inbounds i8, ptr @"?numbers@@3PAHA", i64 %t14
  %t16 = load i32, ptr %t15, align 4
  %t17 = icmp eq i32 %t16, 1
  %t18 = zext i1 %t12 to i32
  %t19 = zext i1 %t17 to i32
  %t20 = add nsw i32 %t18, %t19
  %t21 = sext i32 0 to i64
  %t22 = mul i64 %t21, 8
  %t23 = getelementptr inbounds i8, ptr @"?rows@@3PAY01HA", i64 %t22
  %t24 = sext i32 0 to i64
  %t25 = mul i64 %t24, 4
  %t26 = getelementptr inbounds i8, ptr %t23, i64 %t25
  %t27 = load i32, ptr %t26, align 4
  %t28 = icmp eq i32 %t27, 9
  %t29 = zext i1 %t28 to i32
  %t30 = add nsw i32 %t20, %t29
  %t31 = sext i32 1 to i64
  %t32 = mul i64 %t31, 8
  %t33 = getelementptr inbounds i8, ptr @"?rows@@3PAY01HA", i64 %t32
  %t34 = sext i32 1 to i64
  %t35 = mul i64 %t34, 4
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = icmp eq i32 %t37, 9
  %t39 = zext i1 %t38 to i32
  %t40 = add nsw i32 %t30, %t39
  %t41 = sext i32 0 to i64
  %t42 = mul i64 %t41, 8
  %t43 = getelementptr inbounds i8, ptr @"?wide@@3QBNB", i64 %t42
  %t44 = load double, ptr %t43, align 8
  %t45 = fcmp oeq double %t44, 0x4022000000000000
  %t46 = zext i1 %t45 to i32
  %t47 = add nsw i32 %t40, %t46
  %t48 = load i32, ptr %v95, align 4
  %t49 = add nsw i32 %t48, %t47
  store i32 %t49, ptr %v95, align 4
  %t50 = load i32, ptr @"?agg@@3UAgg@@A", align 4
  %t51 = icmp eq i32 %t50, 9
  %t52 = load i32, ptr @"?made@@3UInit@@A", align 4
  %t53 = icmp eq i32 %t52, 9
  %t54 = zext i1 %t51 to i32
  %t55 = zext i1 %t53 to i32
  %t56 = add nsw i32 %t54, %t55
  %t57 = getelementptr inbounds i8, ptr @"?made@@3UInit@@A", i64 4
  %t58 = load i32, ptr %t57, align 4
  %t59 = icmp eq i32 %t58, 9
  %t60 = zext i1 %t59 to i32
  %t61 = add nsw i32 %t56, %t60
  %t62 = icmp eq i32 9, 9
  %t63 = zext i1 %t62 to i32
  %t64 = add nsw i32 %t61, %t63
  %t65 = icmp eq i32 6, 6
  %t66 = zext i1 %t65 to i32
  %t67 = add nsw i32 %t64, %t66
  %t68 = load i32, ptr %v95, align 4
  %t69 = add nsw i32 %t68, %t67
  store i32 %t69, ptr %v95, align 4
  %t70 = sext i32 36 to i64
  %t71 = icmp eq i64 36, %t70
  %t72 = sext i32 28 to i64
  %t73 = icmp eq i64 28, %t72
  %t74 = zext i1 %t71 to i32
  %t75 = zext i1 %t73 to i32
  %t76 = add nsw i32 %t74, %t75
  %t77 = icmp eq i32 9, 9
  %t78 = zext i1 %t77 to i32
  %t79 = add nsw i32 %t76, %t78
  %t80 = icmp eq i32 10, 10
  %t81 = zext i1 %t80 to i32
  %t82 = add nsw i32 %t79, %t81
  %t83 = icmp eq i32 7, 7
  %t84 = zext i1 %t83 to i32
  %t85 = add nsw i32 %t82, %t84
  %t86 = load i32, ptr %v95, align 4
  %t87 = add nsw i32 %t86, %t85
  store i32 %t87, ptr %v95, align 4
  %t88 = load i32, ptr @"?c1@@3HA", align 4
  %t89 = icmp eq i32 %t88, 3
  %t90 = load i32, ptr @"?c2@@3HA", align 4
  %t91 = icmp eq i32 %t90, 3
  %t92 = zext i1 %t89 to i32
  %t93 = zext i1 %t91 to i32
  %t94 = add nsw i32 %t92, %t93
  %t95 = load i32, ptr @"?c3@@3HA", align 4
  %t96 = icmp eq i32 %t95, 4
  %t97 = zext i1 %t96 to i32
  %t98 = add nsw i32 %t94, %t97
  %t99 = load i32, ptr @"?c4@@3HA", align 4
  %t100 = icmp eq i32 %t99, 4
  %t101 = zext i1 %t100 to i32
  %t102 = add nsw i32 %t98, %t101
  %t103 = load i32, ptr @"?c5@@3HA", align 4
  %t104 = icmp eq i32 %t103, 3
  %t105 = zext i1 %t104 to i32
  %t106 = add nsw i32 %t102, %t105
  %t107 = load i32, ptr %v95, align 4
  %t108 = add nsw i32 %t107, %t106
  store i32 %t108, ptr %v95, align 4
  %t109 = load i32, ptr @"?run_at_compile_time@@3HA", align 4
  %t110 = call i32 @"?body@@YAHH@Z"(i32 0)
  %t111 = icmp eq i32 %t109, %t110
  %t112 = load i32, ptr @"?run_at_compile_time@@3HA", align 4
  %t113 = icmp eq i32 %t112, 11121
  %t114 = zext i1 %t111 to i32
  %t115 = zext i1 %t113 to i32
  %t116 = add nsw i32 %t114, %t115
  %t117 = call i32 @"?label@@YAHH@Z"(i32 9)
  %t118 = icmp eq i32 %t117, 1
  %t119 = zext i1 %t118 to i32
  %t120 = add nsw i32 %t116, %t119
  %t121 = call i32 @"?label@@YAHH@Z"(i32 10)
  %t122 = icmp eq i32 %t121, 2
  %t123 = zext i1 %t122 to i32
  %t124 = add nsw i32 %t120, %t123
  %t125 = call i32 @"?label@@YAHH@Z"(i32 0)
  %t126 = icmp eq i32 %t125, 3
  %t127 = zext i1 %t126 to i32
  %t128 = add nsw i32 %t124, %t127
  %t129 = load i32, ptr %v95, align 4
  %t130 = add nsw i32 %t129, %t128
  store i32 %t130, ptr %v95, align 4
  %t131 = call i64 @"??BL@@QEBA_JXZ"(ptr %m1)
  %t132 = call i32 @"??BQ@@QEBAHXZ"(ptr %m2)
  %t133 = call i32 @"?given@@YAHH_J@Z"(i32 %t132, i64 %t131)
  %t134 = icmp eq i32 %t133, 905
  %t135 = icmp eq i32 9, 9
  %t136 = zext i1 %t134 to i32
  %t137 = zext i1 %t135 to i32
  %t138 = add nsw i32 %t136, %t137
  %t139 = icmp eq i32 9, 9
  %t140 = zext i1 %t139 to i32
  %t141 = add nsw i32 %t138, %t140
  %t142 = load i16, ptr %v96, align 1
  %t143 = trunc i16 %t142 to i9
  %t144 = sext i9 %t143 to i32
  %t145 = icmp eq i32 %t144, 255
  %t146 = zext i1 %t145 to i32
  %t147 = add nsw i32 %t141, %t146
  %t148 = getelementptr inbounds i8, ptr %v96, i64 4
  %t149 = load i32, ptr %t148, align 4
  %t150 = icmp eq i32 %t149, 9
  %t151 = zext i1 %t150 to i32
  %t152 = add nsw i32 %t147, %t151
  %t153 = load i32, ptr %v95, align 4
  %t154 = add nsw i32 %t153, %t152
  store i32 %t154, ptr %v95, align 4
  %t155 = sext i32 36 to i64
  %t156 = icmp eq i64 36, %t155
  %t157 = icmp eq i32 9, 9
  %t158 = zext i1 %t156 to i32
  %t159 = zext i1 %t157 to i32
  %t160 = add nsw i32 %t158, %t159
  %t161 = icmp eq i32 9, 9
  %t162 = zext i1 %t161 to i32
  %t163 = add nsw i32 %t160, %t162
  %t164 = load i32, ptr @"?z@?$U@UQ@@@@2HA", align 4
  %t165 = icmp eq i32 %t164, 9
  %t166 = zext i1 %t165 to i32
  %t167 = add nsw i32 %t163, %t166
  %t168 = icmp eq i32 9, 9
  %t169 = zext i1 %t168 to i32
  %t170 = add nsw i32 %t167, %t169
  %t171 = load i32, ptr %v95, align 4
  %t172 = add nsw i32 %t171, %t170
  store i32 %t172, ptr %v95, align 4
  %t173 = sext i32 36 to i64
  %t174 = icmp eq i64 36, %t173
  %t175 = icmp eq i32 9, 9
  %t176 = zext i1 %t174 to i32
  %t177 = zext i1 %t175 to i32
  %t178 = add nsw i32 %t176, %t177
  %t179 = call i32 @"??$taken@$08@@YAHXZ"()
  %t180 = icmp eq i32 %t179, 9
  %t181 = zext i1 %t180 to i32
  %t182 = add nsw i32 %t178, %t181
  %t183 = call i32 @"??$chosen@UB@@@@YAHXZ"()
  %t184 = icmp eq i32 %t183, 1
  %t185 = zext i1 %t184 to i32
  %t186 = add nsw i32 %t182, %t185
  %t187 = load i32, ptr %v97, align 4
  %t188 = icmp eq i32 %t187, 9
  %t189 = zext i1 %t188 to i32
  %t190 = add nsw i32 %t186, %t189
  %t191 = load i32, ptr %v95, align 4
  %t192 = add nsw i32 %t191, %t190
  store i32 %t192, ptr %v95, align 4
  %t193 = load i32, ptr %v95, align 4
  ret i32 %t193
}

define linkonce_odr dso_local i32 @"??BQ@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 9
}

$"??BQ@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?body@@YAHH@Z"(i32 %a0) comdat {
L0:
  %v83 = alloca i32, align 4
  %v85 = alloca [1 x i8], align 1
  %v86 = alloca [1 x i8], align 1
  %v87 = alloca [1 x i8], align 1
  store i32 %a0, ptr %v83, align 4
  %t0 = call i64 @"??BL@@QEBA_JXZ"(ptr %v85)
  %t1 = icmp ne i64 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  %t2 = load i32, ptr %v83, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr %v83, align 4
  br label %L2
L2:
  %t4 = call i32 @"??BZ@@QEBAHXZ"(ptr %v86)
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %L3, label %L4
L3:
  %t6 = load i32, ptr %v83, align 4
  %t7 = add nsw i32 %t6, 2
  store i32 %t7, ptr %v83, align 4
  br label %L4
L4:
  %t8 = call zeroext i1 @"??BB@@QEBA_NXZ"(ptr %v87)
  br i1 %t8, label %L5, label %L6
L5:
  %t9 = load i32, ptr %v83, align 4
  %t10 = add nsw i32 %t9, 4
  store i32 %t10, ptr %v83, align 4
  br label %L6
L6:
  br label %L7
L7:
  %t11 = call i64 @"??BL@@QEBA_JXZ"(ptr %v85)
  %t12 = icmp ne i64 %t11, 0
  br i1 %t12, label %L8, label %L9
L8:
  %t13 = load i32, ptr %v83, align 4
  %t14 = add nsw i32 %t13, 8
  store i32 %t14, ptr %v83, align 4
  %t15 = load i32, ptr %v83, align 4
  %t16 = icmp sgt i32 %t15, 20
  br i1 %t16, label %L10, label %L11
L10:
  br label %L9
L11:
  br label %L7
L9:
  br label %L12
L12:
  %t17 = load i32, ptr %v83, align 4
  %t18 = add nsw i32 %t17, 100
  store i32 %t18, ptr %v83, align 4
  br label %L13
L13:
  %t19 = call i32 @"??BZ@@QEBAHXZ"(ptr %v86)
  %t20 = icmp ne i32 %t19, 0
  br i1 %t20, label %L12, label %L14
L14:
  %t21 = call i64 @"??BL@@QEBA_JXZ"(ptr %v85)
  switch i64 %t21, label %L17 [
    i64 5, label %L16
  ]
L16:
  %t22 = load i32, ptr %v83, align 4
  %t23 = add nsw i32 %t22, 1000
  store i32 %t23, ptr %v83, align 4
  br label %L15
L17:
  %t24 = load i32, ptr %v83, align 4
  %t25 = add nsw i32 %t24, 5000
  store i32 %t25, ptr %v83, align 4
  br label %L15
L15:
  %t26 = load i32, ptr %v83, align 4
  %t27 = call i64 @"??BL@@QEBA_JXZ"(ptr %v85)
  %t28 = icmp ne i64 %t27, 0
  br i1 %t28, label %L18, label %L19
L18:
  br label %L20
L19:
  br label %L20
L20:
  %t29 = phi i32 [ 10000, %L18 ], [ 20000, %L19 ]
  %t30 = add nsw i32 %t26, %t29
  ret i32 %t30
}

$"?body@@YAHH@Z" = comdat any

define linkonce_odr dso_local i64 @"??BL@@QEBA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 5 to i64
  ret i64 %t0
}

$"??BL@@QEBA_JXZ" = comdat any

define linkonce_odr dso_local i32 @"??$taken@$08@@YAHXZ"() comdat {
L0:
  ret i32 9
}

$"??$taken@$08@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$chosen@UB@@@@YAHXZ"() comdat {
L0:
  ret i32 1
}

$"??$chosen@UB@@@@YAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??BZ@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 0
}

$"??BZ@@QEBAHXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BB@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??BB@@QEBA_NXZ" = comdat any

$"?z@?$U@UQ@@@@2HA" = comdat any

@"?z@?$U@UQ@@@@2HA" = linkonce_odr dso_local global [4 x i8] c"\09\00\00\00", comdat, align 4

