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
  %t2 = load i32, ptr %v96, align 1
  %t3 = and i32 %t2, -512
  %t4 = and i32 255, 511
  %t5 = shl i32 %t4, 0
  %t6 = or i32 %t3, %t5
  store i32 %t6, ptr %v96, align 1
  store i32 9, ptr %v97, align 4
  %t7 = sext i32 0 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr @"?numbers@@3PAHA", i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp eq i32 %t10, 9
  %t12 = sext i32 1 to i64
  %t13 = mul i64 %t12, 4
  %t14 = getelementptr inbounds i8, ptr @"?numbers@@3PAHA", i64 %t13
  %t15 = load i32, ptr %t14, align 4
  %t16 = icmp eq i32 %t15, 1
  %t17 = zext i1 %t11 to i32
  %t18 = zext i1 %t16 to i32
  %t19 = add nsw i32 %t17, %t18
  %t20 = sext i32 0 to i64
  %t21 = mul i64 %t20, 8
  %t22 = getelementptr inbounds i8, ptr @"?rows@@3PAY01HA", i64 %t21
  %t23 = sext i32 0 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = icmp eq i32 %t26, 9
  %t28 = zext i1 %t27 to i32
  %t29 = add nsw i32 %t19, %t28
  %t30 = sext i32 1 to i64
  %t31 = mul i64 %t30, 8
  %t32 = getelementptr inbounds i8, ptr @"?rows@@3PAY01HA", i64 %t31
  %t33 = sext i32 1 to i64
  %t34 = mul i64 %t33, 4
  %t35 = getelementptr inbounds i8, ptr %t32, i64 %t34
  %t36 = load i32, ptr %t35, align 4
  %t37 = icmp eq i32 %t36, 9
  %t38 = zext i1 %t37 to i32
  %t39 = add nsw i32 %t29, %t38
  %t40 = sext i32 0 to i64
  %t41 = mul i64 %t40, 8
  %t42 = getelementptr inbounds i8, ptr @"?wide@@3QBNB", i64 %t41
  %t43 = load double, ptr %t42, align 8
  %t44 = fcmp oeq double %t43, 0x4022000000000000
  %t45 = zext i1 %t44 to i32
  %t46 = add nsw i32 %t39, %t45
  %t47 = load i32, ptr %v95, align 4
  %t48 = add nsw i32 %t47, %t46
  store i32 %t48, ptr %v95, align 4
  %t49 = load i32, ptr @"?agg@@3UAgg@@A", align 4
  %t50 = icmp eq i32 %t49, 9
  %t51 = load i32, ptr @"?made@@3UInit@@A", align 4
  %t52 = icmp eq i32 %t51, 9
  %t53 = zext i1 %t50 to i32
  %t54 = zext i1 %t52 to i32
  %t55 = add nsw i32 %t53, %t54
  %t56 = getelementptr inbounds i8, ptr @"?made@@3UInit@@A", i64 4
  %t57 = load i32, ptr %t56, align 4
  %t58 = icmp eq i32 %t57, 9
  %t59 = zext i1 %t58 to i32
  %t60 = add nsw i32 %t55, %t59
  %t61 = icmp eq i32 9, 9
  %t62 = zext i1 %t61 to i32
  %t63 = add nsw i32 %t60, %t62
  %t64 = icmp eq i32 6, 6
  %t65 = zext i1 %t64 to i32
  %t66 = add nsw i32 %t63, %t65
  %t67 = load i32, ptr %v95, align 4
  %t68 = add nsw i32 %t67, %t66
  store i32 %t68, ptr %v95, align 4
  %t69 = sext i32 36 to i64
  %t70 = icmp eq i64 36, %t69
  %t71 = sext i32 28 to i64
  %t72 = icmp eq i64 28, %t71
  %t73 = zext i1 %t70 to i32
  %t74 = zext i1 %t72 to i32
  %t75 = add nsw i32 %t73, %t74
  %t76 = icmp eq i32 9, 9
  %t77 = zext i1 %t76 to i32
  %t78 = add nsw i32 %t75, %t77
  %t79 = icmp eq i32 10, 10
  %t80 = zext i1 %t79 to i32
  %t81 = add nsw i32 %t78, %t80
  %t82 = icmp eq i32 7, 7
  %t83 = zext i1 %t82 to i32
  %t84 = add nsw i32 %t81, %t83
  %t85 = load i32, ptr %v95, align 4
  %t86 = add nsw i32 %t85, %t84
  store i32 %t86, ptr %v95, align 4
  %t87 = load i32, ptr @"?c1@@3HA", align 4
  %t88 = icmp eq i32 %t87, 3
  %t89 = load i32, ptr @"?c2@@3HA", align 4
  %t90 = icmp eq i32 %t89, 3
  %t91 = zext i1 %t88 to i32
  %t92 = zext i1 %t90 to i32
  %t93 = add nsw i32 %t91, %t92
  %t94 = load i32, ptr @"?c3@@3HA", align 4
  %t95 = icmp eq i32 %t94, 4
  %t96 = zext i1 %t95 to i32
  %t97 = add nsw i32 %t93, %t96
  %t98 = load i32, ptr @"?c4@@3HA", align 4
  %t99 = icmp eq i32 %t98, 4
  %t100 = zext i1 %t99 to i32
  %t101 = add nsw i32 %t97, %t100
  %t102 = load i32, ptr @"?c5@@3HA", align 4
  %t103 = icmp eq i32 %t102, 3
  %t104 = zext i1 %t103 to i32
  %t105 = add nsw i32 %t101, %t104
  %t106 = load i32, ptr %v95, align 4
  %t107 = add nsw i32 %t106, %t105
  store i32 %t107, ptr %v95, align 4
  %t108 = load i32, ptr @"?run_at_compile_time@@3HA", align 4
  %t109 = call i32 @"?body@@YAHH@Z"(i32 0)
  %t110 = icmp eq i32 %t108, %t109
  %t111 = load i32, ptr @"?run_at_compile_time@@3HA", align 4
  %t112 = icmp eq i32 %t111, 11121
  %t113 = zext i1 %t110 to i32
  %t114 = zext i1 %t112 to i32
  %t115 = add nsw i32 %t113, %t114
  %t116 = call i32 @"?label@@YAHH@Z"(i32 9)
  %t117 = icmp eq i32 %t116, 1
  %t118 = zext i1 %t117 to i32
  %t119 = add nsw i32 %t115, %t118
  %t120 = call i32 @"?label@@YAHH@Z"(i32 10)
  %t121 = icmp eq i32 %t120, 2
  %t122 = zext i1 %t121 to i32
  %t123 = add nsw i32 %t119, %t122
  %t124 = call i32 @"?label@@YAHH@Z"(i32 0)
  %t125 = icmp eq i32 %t124, 3
  %t126 = zext i1 %t125 to i32
  %t127 = add nsw i32 %t123, %t126
  %t128 = load i32, ptr %v95, align 4
  %t129 = add nsw i32 %t128, %t127
  store i32 %t129, ptr %v95, align 4
  %t130 = call i64 @"??BL@@QEBA_JXZ"(ptr %m1)
  %t131 = call i32 @"??BQ@@QEBAHXZ"(ptr %m2)
  %t132 = call i32 @"?given@@YAHH_J@Z"(i32 %t131, i64 %t130)
  %t133 = icmp eq i32 %t132, 905
  %t134 = icmp eq i32 9, 9
  %t135 = zext i1 %t133 to i32
  %t136 = zext i1 %t134 to i32
  %t137 = add nsw i32 %t135, %t136
  %t138 = icmp eq i32 9, 9
  %t139 = zext i1 %t138 to i32
  %t140 = add nsw i32 %t137, %t139
  %t141 = load i16, ptr %v96, align 1
  %t142 = trunc i16 %t141 to i9
  %t143 = sext i9 %t142 to i32
  %t144 = icmp eq i32 %t143, 255
  %t145 = zext i1 %t144 to i32
  %t146 = add nsw i32 %t140, %t145
  %t147 = getelementptr inbounds i8, ptr %v96, i64 4
  %t148 = load i32, ptr %t147, align 4
  %t149 = icmp eq i32 %t148, 9
  %t150 = zext i1 %t149 to i32
  %t151 = add nsw i32 %t146, %t150
  %t152 = load i32, ptr %v95, align 4
  %t153 = add nsw i32 %t152, %t151
  store i32 %t153, ptr %v95, align 4
  %t154 = sext i32 36 to i64
  %t155 = icmp eq i64 36, %t154
  %t156 = icmp eq i32 9, 9
  %t157 = zext i1 %t155 to i32
  %t158 = zext i1 %t156 to i32
  %t159 = add nsw i32 %t157, %t158
  %t160 = icmp eq i32 9, 9
  %t161 = zext i1 %t160 to i32
  %t162 = add nsw i32 %t159, %t161
  %t163 = load i32, ptr @"?z@?$U@UQ@@@@2HA", align 4
  %t164 = icmp eq i32 %t163, 9
  %t165 = zext i1 %t164 to i32
  %t166 = add nsw i32 %t162, %t165
  %t167 = icmp eq i32 9, 9
  %t168 = zext i1 %t167 to i32
  %t169 = add nsw i32 %t166, %t168
  %t170 = load i32, ptr %v95, align 4
  %t171 = add nsw i32 %t170, %t169
  store i32 %t171, ptr %v95, align 4
  %t172 = sext i32 36 to i64
  %t173 = icmp eq i64 36, %t172
  %t174 = icmp eq i32 9, 9
  %t175 = zext i1 %t173 to i32
  %t176 = zext i1 %t174 to i32
  %t177 = add nsw i32 %t175, %t176
  %t178 = call i32 @"??$taken@$08@@YAHXZ"()
  %t179 = icmp eq i32 %t178, 9
  %t180 = zext i1 %t179 to i32
  %t181 = add nsw i32 %t177, %t180
  %t182 = call i32 @"??$chosen@UB@@@@YAHXZ"()
  %t183 = icmp eq i32 %t182, 1
  %t184 = zext i1 %t183 to i32
  %t185 = add nsw i32 %t181, %t184
  %t186 = load i32, ptr %v97, align 4
  %t187 = icmp eq i32 %t186, 9
  %t188 = zext i1 %t187 to i32
  %t189 = add nsw i32 %t185, %t188
  %t190 = load i32, ptr %v95, align 4
  %t191 = add nsw i32 %t190, %t189
  store i32 %t191, ptr %v95, align 4
  %t192 = load i32, ptr %v95, align 4
  ret i32 %t192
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

