target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?numbers@@3PAHA" = internal global [8 x i8] c"\09\00\00\00\01\00\00\00", align 4

@"?rows@@3PAY01HA" = internal global [16 x i8] c"\09\00\00\00\00\00\00\00\09\00\00\00\09\00\00\00", align 4

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  call void @llvm.memset.p0.i64(ptr align 8 @"?wide@@3QBNB", i8 0, i64 16, i1 false)
  %t0 = call i32 @"??BQ@@QEBAHXZ"(ptr %m0)
  %t1 = sitofp i32 %t0 to double
  store double %t1, ptr @"?wide@@3QBNB", align 8
  %t2 = getelementptr inbounds i8, ptr @"?wide@@3QBNB", i64 8
  %t3 = sitofp i32 1 to double
  store double %t3, ptr %t2, align 8
  ret void
}

@"?wide@@3QBNB" = internal global [16 x i8] zeroinitializer, align 8

@"?agg@@3UAgg@@A" = internal global [16 x i8] c"\09\00\00\00\02\00\00\00\00\00\00\00\00\00\00\00", align 8

@"?made@@3UInit@@A" = internal global [8 x i8] c"\09\00\00\00\09\00\00\00", align 4

@"?cv@@3UV@@B" = internal constant [4 x i8] c"\07\00\00\00", align 4

@"?by_k@@3PAHA" = dso_local global [9 x i32] zeroinitializer, align 4

@"?by_v@@3PAHA" = dso_local global [7 x i32] zeroinitializer, align 4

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
  %m3 = alloca [1 x i8], align 1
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
  %t8 = call i32 @"??BQ@@QEBAHXZ"(ptr %m1)
  store i32 %t8, ptr %v97, align 4
  %t9 = sext i32 0 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr @"?numbers@@3PAHA", i64 %t10
  %t12 = load i32, ptr %t11, align 4
  %t13 = icmp eq i32 %t12, 9
  %t14 = sext i32 1 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr @"?numbers@@3PAHA", i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp eq i32 %t17, 1
  %t19 = zext i1 %t13 to i32
  %t20 = zext i1 %t18 to i32
  %t21 = add nsw i32 %t19, %t20
  %t22 = sext i32 0 to i64
  %t23 = mul i64 %t22, 8
  %t24 = getelementptr inbounds i8, ptr @"?rows@@3PAY01HA", i64 %t23
  %t25 = sext i32 0 to i64
  %t26 = mul i64 %t25, 4
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = load i32, ptr %t27, align 4
  %t29 = icmp eq i32 %t28, 9
  %t30 = zext i1 %t29 to i32
  %t31 = add nsw i32 %t21, %t30
  %t32 = sext i32 1 to i64
  %t33 = mul i64 %t32, 8
  %t34 = getelementptr inbounds i8, ptr @"?rows@@3PAY01HA", i64 %t33
  %t35 = sext i32 1 to i64
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %t34, i64 %t36
  %t38 = load i32, ptr %t37, align 4
  %t39 = icmp eq i32 %t38, 9
  %t40 = zext i1 %t39 to i32
  %t41 = add nsw i32 %t31, %t40
  %t42 = sext i32 0 to i64
  %t43 = mul i64 %t42, 8
  %t44 = getelementptr inbounds i8, ptr @"?wide@@3QBNB", i64 %t43
  %t45 = load double, ptr %t44, align 8
  %t46 = fcmp oeq double %t45, 0x4022000000000000
  %t47 = zext i1 %t46 to i32
  %t48 = add nsw i32 %t41, %t47
  %t49 = load i32, ptr %v95, align 4
  %t50 = add nsw i32 %t49, %t48
  store i32 %t50, ptr %v95, align 4
  %t51 = load i32, ptr @"?agg@@3UAgg@@A", align 4
  %t52 = icmp eq i32 %t51, 9
  %t53 = load i32, ptr @"?made@@3UInit@@A", align 4
  %t54 = icmp eq i32 %t53, 9
  %t55 = zext i1 %t52 to i32
  %t56 = zext i1 %t54 to i32
  %t57 = add nsw i32 %t55, %t56
  %t58 = getelementptr inbounds i8, ptr @"?made@@3UInit@@A", i64 4
  %t59 = load i32, ptr %t58, align 4
  %t60 = icmp eq i32 %t59, 9
  %t61 = zext i1 %t60 to i32
  %t62 = add nsw i32 %t57, %t61
  %t63 = icmp eq i32 9, 9
  %t64 = zext i1 %t63 to i32
  %t65 = add nsw i32 %t62, %t64
  %t66 = icmp eq i32 6, 6
  %t67 = zext i1 %t66 to i32
  %t68 = add nsw i32 %t65, %t67
  %t69 = load i32, ptr %v95, align 4
  %t70 = add nsw i32 %t69, %t68
  store i32 %t70, ptr %v95, align 4
  %t71 = sext i32 36 to i64
  %t72 = icmp eq i64 36, %t71
  %t73 = sext i32 28 to i64
  %t74 = icmp eq i64 28, %t73
  %t75 = zext i1 %t72 to i32
  %t76 = zext i1 %t74 to i32
  %t77 = add nsw i32 %t75, %t76
  %t78 = icmp eq i32 9, 9
  %t79 = zext i1 %t78 to i32
  %t80 = add nsw i32 %t77, %t79
  %t81 = icmp eq i32 10, 10
  %t82 = zext i1 %t81 to i32
  %t83 = add nsw i32 %t80, %t82
  %t84 = icmp eq i32 7, 7
  %t85 = zext i1 %t84 to i32
  %t86 = add nsw i32 %t83, %t85
  %t87 = load i32, ptr %v95, align 4
  %t88 = add nsw i32 %t87, %t86
  store i32 %t88, ptr %v95, align 4
  %t89 = load i32, ptr @"?c1@@3HA", align 4
  %t90 = icmp eq i32 %t89, 3
  %t91 = load i32, ptr @"?c2@@3HA", align 4
  %t92 = icmp eq i32 %t91, 3
  %t93 = zext i1 %t90 to i32
  %t94 = zext i1 %t92 to i32
  %t95 = add nsw i32 %t93, %t94
  %t96 = load i32, ptr @"?c3@@3HA", align 4
  %t97 = icmp eq i32 %t96, 4
  %t98 = zext i1 %t97 to i32
  %t99 = add nsw i32 %t95, %t98
  %t100 = load i32, ptr @"?c4@@3HA", align 4
  %t101 = icmp eq i32 %t100, 4
  %t102 = zext i1 %t101 to i32
  %t103 = add nsw i32 %t99, %t102
  %t104 = load i32, ptr @"?c5@@3HA", align 4
  %t105 = icmp eq i32 %t104, 3
  %t106 = zext i1 %t105 to i32
  %t107 = add nsw i32 %t103, %t106
  %t108 = load i32, ptr %v95, align 4
  %t109 = add nsw i32 %t108, %t107
  store i32 %t109, ptr %v95, align 4
  %t110 = load i32, ptr @"?run_at_compile_time@@3HA", align 4
  %t111 = call i32 @"?body@@YAHH@Z"(i32 0)
  %t112 = icmp eq i32 %t110, %t111
  %t113 = load i32, ptr @"?run_at_compile_time@@3HA", align 4
  %t114 = icmp eq i32 %t113, 11121
  %t115 = zext i1 %t112 to i32
  %t116 = zext i1 %t114 to i32
  %t117 = add nsw i32 %t115, %t116
  %t118 = call i32 @"?label@@YAHH@Z"(i32 9)
  %t119 = icmp eq i32 %t118, 1
  %t120 = zext i1 %t119 to i32
  %t121 = add nsw i32 %t117, %t120
  %t122 = call i32 @"?label@@YAHH@Z"(i32 10)
  %t123 = icmp eq i32 %t122, 2
  %t124 = zext i1 %t123 to i32
  %t125 = add nsw i32 %t121, %t124
  %t126 = call i32 @"?label@@YAHH@Z"(i32 0)
  %t127 = icmp eq i32 %t126, 3
  %t128 = zext i1 %t127 to i32
  %t129 = add nsw i32 %t125, %t128
  %t130 = load i32, ptr %v95, align 4
  %t131 = add nsw i32 %t130, %t129
  store i32 %t131, ptr %v95, align 4
  %t132 = call i32 @"??BQ@@QEBAHXZ"(ptr %m2)
  %t133 = call i64 @"??BL@@QEBA_JXZ"(ptr %m3)
  %t134 = call i32 @"?given@@YAHH_J@Z"(i32 %t132, i64 %t133)
  %t135 = icmp eq i32 %t134, 905
  %t136 = icmp eq i32 9, 9
  %t137 = zext i1 %t135 to i32
  %t138 = zext i1 %t136 to i32
  %t139 = add nsw i32 %t137, %t138
  %t140 = icmp eq i32 9, 9
  %t141 = zext i1 %t140 to i32
  %t142 = add nsw i32 %t139, %t141
  %t143 = load i16, ptr %v96, align 1
  %t144 = trunc i16 %t143 to i9
  %t145 = sext i9 %t144 to i32
  %t146 = icmp eq i32 %t145, 255
  %t147 = zext i1 %t146 to i32
  %t148 = add nsw i32 %t142, %t147
  %t149 = getelementptr inbounds i8, ptr %v96, i64 4
  %t150 = load i32, ptr %t149, align 4
  %t151 = icmp eq i32 %t150, 9
  %t152 = zext i1 %t151 to i32
  %t153 = add nsw i32 %t148, %t152
  %t154 = load i32, ptr %v95, align 4
  %t155 = add nsw i32 %t154, %t153
  store i32 %t155, ptr %v95, align 4
  %t156 = sext i32 36 to i64
  %t157 = icmp eq i64 36, %t156
  %t158 = icmp eq i32 9, 9
  %t159 = zext i1 %t157 to i32
  %t160 = zext i1 %t158 to i32
  %t161 = add nsw i32 %t159, %t160
  %t162 = icmp eq i32 9, 9
  %t163 = zext i1 %t162 to i32
  %t164 = add nsw i32 %t161, %t163
  %t165 = load i32, ptr @"?z@?$U@UQ@@@@2HA", align 4
  %t166 = icmp eq i32 %t165, 9
  %t167 = zext i1 %t166 to i32
  %t168 = add nsw i32 %t164, %t167
  %t169 = icmp eq i32 9, 9
  %t170 = zext i1 %t169 to i32
  %t171 = add nsw i32 %t168, %t170
  %t172 = load i32, ptr %v95, align 4
  %t173 = add nsw i32 %t172, %t171
  store i32 %t173, ptr %v95, align 4
  %t174 = sext i32 36 to i64
  %t175 = icmp eq i64 36, %t174
  %t176 = icmp eq i32 9, 9
  %t177 = zext i1 %t175 to i32
  %t178 = zext i1 %t176 to i32
  %t179 = add nsw i32 %t177, %t178
  %t180 = call i32 @"??$taken@$08@@YAHXZ"()
  %t181 = icmp eq i32 %t180, 9
  %t182 = zext i1 %t181 to i32
  %t183 = add nsw i32 %t179, %t182
  %t184 = call i32 @"??$chosen@UB@@@@YAHXZ"()
  %t185 = icmp eq i32 %t184, 1
  %t186 = zext i1 %t185 to i32
  %t187 = add nsw i32 %t183, %t186
  %t188 = load i32, ptr %v97, align 4
  %t189 = icmp eq i32 %t188, 9
  %t190 = zext i1 %t189 to i32
  %t191 = add nsw i32 %t187, %t190
  %t192 = load i32, ptr %v95, align 4
  %t193 = add nsw i32 %t192, %t191
  store i32 %t193, ptr %v95, align 4
  %t194 = load i32, ptr %v95, align 4
  ret i32 %t194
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

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [2 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"??__E?z@?$U@UQ@@@@2HA@@YAXXZ", ptr @"?z@?$U@UQ@@@@2HA" }, { i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

define linkonce_odr dso_local void @"??__E?z@?$U@UQ@@@@2HA@@YAXXZ"() comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??BQ@@QEBAHXZ"(ptr %m0)
  store i32 %t0, ptr @"?z@?$U@UQ@@@@2HA", align 4
  ret void
}

$"??__E?z@?$U@UQ@@@@2HA@@YAXXZ" = comdat any

$"?z@?$U@UQ@@@@2HA" = comdat any

@"?z@?$U@UQ@@@@2HA" = linkonce_odr dso_local global [4 x i8] zeroinitializer, comdat, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

