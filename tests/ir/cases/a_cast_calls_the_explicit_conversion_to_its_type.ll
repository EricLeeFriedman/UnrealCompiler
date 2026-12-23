target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??BEx@@QEBAHXZ"(ptr %m0)
  store i32 %t0, ptr @"?g1@@3HA", align 4
  ret void
}

@"?g1@@3HA" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.1"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i64 @"??BEx@@QEBA_JXZ"(ptr %m0)
  %t1 = trunc i64 %t0 to i32
  store i32 %t1, ptr @"?g2@@3HA", align 4
  ret void
}

@"?g2@@3HA" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.2"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??BRe@@QEBAHXZ"(ptr %m0)
  store i32 %t0, ptr @"?g3@@3HA", align 4
  ret void
}

@"?g3@@3HA" = internal global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.3"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i32 @"??$?BH@Tm@@QEBAHXZ"(ptr %m0)
  store i32 %t0, ptr @"?s@W@@2HA", align 4
  ret void
}

@"?s@W@@2HA" = dso_local global [4 x i8] zeroinitializer, align 4

define internal void @"global.init.4"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %t0 = call i64 @"??BTm@@QEBA_JXZ"(ptr %m0)
  %t1 = trunc i64 %t0 to i32
  store i32 %t1, ptr @"?t@W@@2HB", align 4
  ret void
}

@"?t@W@@2HB" = dso_local global [4 x i8] zeroinitializer, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %v63 = alloca [1 x i8], align 1
  %v64 = alloca [1 x i8], align 1
  %v65 = alloca [1 x i8], align 1
  %v66 = alloca [1 x i8], align 1
  %v67 = alloca [1 x i8], align 1
  %v68 = alloca [20 x i8], align 4
  %v69 = alloca i32, align 4
  %v70 = alloca i32, align 4
  %v71 = alloca i32, align 4
  %v72 = alloca i32, align 4
  %v73 = alloca i32, align 4
  %v74 = alloca ptr, align 8
  %v75 = alloca i32, align 4
  %t0 = call ptr @"??0M@@QEAA@XZ"(ptr %v68)
  %t1 = call i32 @"??BEx@@QEBAHXZ"(ptr %v63)
  store i32 %t1, ptr %v69, align 4
  %t2 = call i64 @"??BEx@@QEBA_JXZ"(ptr %v63)
  %t3 = trunc i64 %t2 to i32
  store i32 %t3, ptr %v70, align 4
  %t4 = call i32 @"??BRe@@QEBAHXZ"(ptr %v64)
  store i32 %t4, ptr %v71, align 4
  %t5 = call i32 @"??$?BH@Tm@@QEBAHXZ"(ptr %v66)
  store i32 %t5, ptr %v72, align 4
  %t6 = call i64 @"??BTm@@QEBA_JXZ"(ptr %v66)
  %t7 = trunc i64 %t6 to i32
  store i32 %t7, ptr %v73, align 4
  %t8 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t9 = call i32 @"??BEx@@QEBAHXZ"(ptr %v63)
  store i32 %t9, ptr %t8, align 4
  store ptr %t8, ptr %v74, align 8
  store i32 0, ptr %v75, align 4
  %t10 = load i32, ptr %v69, align 4
  %t11 = icmp eq i32 %t10, 1
  %t12 = load i32, ptr %v70, align 4
  %t13 = icmp eq i32 %t12, 5
  %t14 = zext i1 %t11 to i32
  %t15 = zext i1 %t13 to i32
  %t16 = add nsw i32 %t14, %t15
  %t17 = load i32, ptr %v71, align 4
  %t18 = icmp eq i32 %t17, 1
  %t19 = zext i1 %t18 to i32
  %t20 = add nsw i32 %t16, %t19
  %t21 = load i32, ptr %v72, align 4
  %t22 = icmp eq i32 %t21, 6
  %t23 = zext i1 %t22 to i32
  %t24 = add nsw i32 %t20, %t23
  %t25 = load i32, ptr %v73, align 4
  %t26 = icmp eq i32 %t25, 5
  %t27 = zext i1 %t26 to i32
  %t28 = add nsw i32 %t24, %t27
  %t29 = load ptr, ptr %v74, align 8
  %t30 = load i32, ptr %t29, align 4
  %t31 = icmp eq i32 %t30, 1
  %t32 = zext i1 %t31 to i32
  %t33 = add nsw i32 %t28, %t32
  %t34 = load i32, ptr %v75, align 4
  %t35 = add nsw i32 %t34, %t33
  store i32 %t35, ptr %v75, align 4
  %t36 = load i8, ptr %m0, align 1
  %t37 = call i32 @"??$both@UEx@@@@YAHUEx@@@Z"(i8 %t36)
  %t38 = icmp eq i32 %t37, 11
  %t39 = load i8, ptr %m1, align 1
  %t40 = call i32 @"??$both@URe@@@@YAHURe@@@Z"(i8 %t39)
  %t41 = icmp eq i32 %t40, 11
  %t42 = zext i1 %t38 to i32
  %t43 = zext i1 %t41 to i32
  %t44 = add nsw i32 %t42, %t43
  %t45 = load i8, ptr %m2, align 1
  %t46 = call i32 @"??$both@UEi@@@@YAHUEi@@@Z"(i8 %t45)
  %t47 = icmp eq i32 %t46, 77
  %t48 = zext i1 %t47 to i32
  %t49 = add nsw i32 %t44, %t48
  %t50 = call zeroext i1 @"??BEi@@QEBA_NXZ"(ptr %v65)
  %t51 = zext i1 %t50 to i32
  %t52 = zext i1 false to i32
  %t53 = icmp eq i32 %t51, %t52
  %t54 = zext i1 %t53 to i32
  %t55 = add nsw i32 %t49, %t54
  %t56 = call i64 @"??BNc@@QEAA_JXZ"(ptr %v67)
  %t57 = trunc i64 %t56 to i32
  %t58 = icmp eq i32 %t57, 5
  %t59 = zext i1 %t58 to i32
  %t60 = add nsw i32 %t55, %t59
  %t61 = load i32, ptr %v75, align 4
  %t62 = add nsw i32 %t61, %t60
  store i32 %t62, ptr %v75, align 4
  %t63 = load i32, ptr %v68, align 4
  %t64 = icmp eq i32 %t63, 1
  %t65 = getelementptr inbounds i8, ptr %v68, i64 4
  %t66 = load i32, ptr %t65, align 4
  %t67 = icmp eq i32 %t66, 1
  %t68 = zext i1 %t64 to i32
  %t69 = zext i1 %t67 to i32
  %t70 = add nsw i32 %t68, %t69
  %t71 = getelementptr inbounds i8, ptr %v68, i64 8
  %t72 = load i8, ptr %t71, align 1
  %t73 = trunc i8 %t72 to i1
  %t74 = zext i1 %t73 to i32
  %t75 = add nsw i32 %t70, %t74
  %t76 = getelementptr inbounds i8, ptr %v68, i64 9
  %t77 = load i8, ptr %t76, align 1
  %t78 = trunc i8 %t77 to i1
  %t79 = zext i1 %t78 to i32
  %t80 = add nsw i32 %t75, %t79
  %t81 = getelementptr inbounds i8, ptr %v68, i64 12
  %t82 = load i32, ptr %t81, align 4
  %t83 = icmp eq i32 %t82, 1
  %t84 = zext i1 %t83 to i32
  %t85 = add nsw i32 %t80, %t84
  %t86 = getelementptr inbounds i8, ptr %v68, i64 16
  %t87 = load i32, ptr %t86, align 4
  %t88 = icmp eq i32 %t87, 5
  %t89 = zext i1 %t88 to i32
  %t90 = add nsw i32 %t85, %t89
  %t91 = load i32, ptr %v75, align 4
  %t92 = add nsw i32 %t91, %t90
  store i32 %t92, ptr %v75, align 4
  %t93 = load i32, ptr @"?g1@@3HA", align 4
  %t94 = icmp eq i32 %t93, 1
  %t95 = load i32, ptr @"?g2@@3HA", align 4
  %t96 = icmp eq i32 %t95, 5
  %t97 = zext i1 %t94 to i32
  %t98 = zext i1 %t96 to i32
  %t99 = add nsw i32 %t97, %t98
  %t100 = load i32, ptr @"?g3@@3HA", align 4
  %t101 = icmp eq i32 %t100, 1
  %t102 = zext i1 %t101 to i32
  %t103 = add nsw i32 %t99, %t102
  %t104 = load i32, ptr @"?s@W@@2HA", align 4
  %t105 = icmp eq i32 %t104, 6
  %t106 = zext i1 %t105 to i32
  %t107 = add nsw i32 %t103, %t106
  %t108 = load i32, ptr @"?t@W@@2HB", align 4
  %t109 = icmp eq i32 %t108, 5
  %t110 = zext i1 %t109 to i32
  %t111 = add nsw i32 %t107, %t110
  %t112 = load i32, ptr %v75, align 4
  %t113 = add nsw i32 %t112, %t111
  store i32 %t113, ptr %v75, align 4
  %t114 = icmp eq i32 1, 1
  %t115 = icmp eq i32 1, 1
  %t116 = zext i1 %t114 to i32
  %t117 = zext i1 %t115 to i32
  %t118 = add nsw i32 %t116, %t117
  %t119 = icmp eq i32 1, 1
  %t120 = zext i1 %t119 to i32
  %t121 = add nsw i32 %t118, %t120
  %t122 = call i64 @"??BEx@@QEBA_JXZ"(ptr %v63)
  %t123 = trunc i64 %t122 to i16
  %t124 = sext i16 %t123 to i32
  %t125 = icmp eq i32 %t124, 5
  %t126 = zext i1 %t125 to i32
  %t127 = add nsw i32 %t121, %t126
  %t128 = load i32, ptr %v75, align 4
  %t129 = add nsw i32 %t128, %t127
  store i32 %t129, ptr %v75, align 4
  %t130 = load ptr, ptr %v74, align 8
  %t131 = icmp ne ptr %t130, null
  br i1 %t131, label %L1, label %L2
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %t130, i64 4)
  br label %L2
L2:
  %t132 = load i32, ptr %v75, align 4
  ret i32 %t132
}

define linkonce_odr dso_local i32 @"??BEx@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??BEx@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i64 @"??BEx@@QEBA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 5 to i64
  ret i64 %t0
}

$"??BEx@@QEBA_JXZ" = comdat any

define linkonce_odr dso_local i32 @"??BRe@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 1
}

$"??BRe@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$?BH@Tm@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 6
}

$"??$?BH@Tm@@QEBAHXZ" = comdat any

define linkonce_odr dso_local i64 @"??BTm@@QEBA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 5 to i64
  ret i64 %t0
}

$"??BTm@@QEBA_JXZ" = comdat any

define linkonce_odr dso_local ptr @"??0M@@QEAA@XZ"(ptr %this) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = call i32 @"??BEx@@QEBAHXZ"(ptr %m0)
  store i32 %t2, ptr %t1, align 4
  %t3 = getelementptr inbounds i8, ptr %t1, i64 4
  %t4 = call i32 @"??BRe@@QEBAHXZ"(ptr %m1)
  store i32 %t4, ptr %t3, align 4
  %t5 = getelementptr inbounds i8, ptr %t1, i64 8
  %t6 = call zeroext i1 @"??BEb@@QEBA_NXZ"(ptr %m2)
  %t7 = zext i1 %t6 to i8
  store i8 %t7, ptr %t5, align 1
  %t8 = getelementptr inbounds i8, ptr %t1, i64 9
  %t9 = call zeroext i1 @"??BEb@@QEBA_NXZ"(ptr %m3)
  %t10 = zext i1 %t9 to i8
  store i8 %t10, ptr %t8, align 1
  %t11 = getelementptr inbounds i8, ptr %t1, i64 12
  %t12 = call i32 @"??BEx@@QEBAHXZ"(ptr %m4)
  store i32 %t12, ptr %t11, align 4
  %t13 = getelementptr inbounds i8, ptr %t1, i64 16
  %t14 = call i64 @"??BEx@@QEBA_JXZ"(ptr %m5)
  %t15 = trunc i64 %t14 to i32
  store i32 %t15, ptr %t13, align 4
  %t16 = load ptr, ptr %this.addr, align 8
  ret ptr %t16
}

$"??0M@@QEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"??$both@UEx@@@@YAHUEx@@@Z"(i8 %a0) comdat {
L0:
  %v47 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v47, align 1
  %t0 = call i32 @"??BEx@@QEBAHXZ"(ptr %v47)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??BEx@@QEBAHXZ"(ptr %v47)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$both@UEx@@@@YAHUEx@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@URe@@@@YAHURe@@@Z"(i8 %a0) comdat {
L0:
  %v47 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v47, align 1
  %t0 = call i32 @"??BRe@@QEBAHXZ"(ptr %v47)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??BRe@@QEBAHXZ"(ptr %v47)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$both@URe@@@@YAHURe@@@Z" = comdat any

define linkonce_odr dso_local i32 @"??$both@UEi@@@@YAHUEi@@@Z"(i8 %a0) comdat {
L0:
  %v47 = alloca [1 x i8], align 1
  store i8 %a0, ptr %v47, align 1
  %t0 = call i32 @"??BEi@@QEBAHXZ"(ptr %v47)
  %t1 = mul nsw i32 %t0, 10
  %t2 = call i32 @"??BEi@@QEBAHXZ"(ptr %v47)
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"??$both@UEi@@@@YAHUEi@@@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BEi@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 false
}

$"??BEi@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i64 @"??BNc@@QEAA_JXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = sext i32 5 to i64
  ret i64 %t0
}

$"??BNc@@QEAA_JXZ" = comdat any

define linkonce_odr dso_local zeroext i1 @"??BEb@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i1 true
}

$"??BEb@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??BEi@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  ret i32 7
}

$"??BEi@@QEBAHXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  call void @"global.init.3"()
  call void @"global.init.4"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

