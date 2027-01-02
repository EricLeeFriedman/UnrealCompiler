target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define internal void @"global.init.0"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?gf@@3PAUF@@A", i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?gf@@3PAUF@@A", i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?gf@@3PAUF@@A", i8 0, i64 8, i1 false)
  store i32 1, ptr @"?gf@@3PAUF@@A", align 4
  %t0 = getelementptr inbounds i8, ptr @"?gf@@3PAUF@@A", i64 4
  store i32 2, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr @"?gf@@3PAUF@@A", i64 8
  store i32 3, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr @"?gf@@3PAUF@@A", i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  store i32 4, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  store i32 5, ptr %t3, align 4
  ret void
}

@"?gf@@3PAUF@@A" = dso_local global [24 x i8] zeroinitializer, align 16

define internal void @"global.init.1"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?gy@@3PAUY@@A", i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?gy@@3PAUY@@A", i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0W@@QEAA@H@Z"(ptr @"?gy@@3PAUY@@A", i32 1)
  %t1 = getelementptr inbounds i8, ptr @"?gy@@3PAUY@@A", i64 4
  store i32 2, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr @"?gy@@3PAUY@@A", i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 8, i1 false)
  %t3 = call ptr @"??0W@@QEAA@H@Z"(ptr %t2, i32 3)
  ret void
}

@"?gy@@3PAUY@@A" = dso_local global [16 x i8] zeroinitializer, align 16

define internal void @"global.init.2"() {
L0:
  call void @llvm.memset.p0.i64(ptr align 4 @"?gem@@3PAUEm@@A", i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 @"?gem@@3PAUEm@@A", i8 0, i64 8, i1 false)
  %t0 = getelementptr inbounds i8, ptr @"?gem@@3PAUEm@@A", i64 4
  store i32 3, ptr %t0, align 4
  %t1 = getelementptr inbounds i8, ptr @"?gem@@3PAUEm@@A", i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  %t2 = getelementptr inbounds i8, ptr %t1, i64 4
  store i32 4, ptr %t2, align 4
  ret void
}

@"?gem@@3PAUEm@@A" = dso_local global [16 x i8] zeroinitializer, align 16

@"?h@@3IA" = internal global i32 7, align 4

@"?same@@3HC" = internal global i32 0, align 4

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %v57 = alloca i32, align 4
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  %v60 = alloca [1 x [12 x i8]], align 4
  %v61 = alloca ptr, align 8
  %v62 = alloca i32, align 4
  %v63 = alloca ptr, align 8
  %v64 = alloca i32, align 4
  %v65 = alloca ptr, align 8
  %v66 = alloca i32, align 4
  store i32 7, ptr @"?h@@3IA", align 4
  %t0 = load atomic volatile i32, ptr @"?same@@3HC" acquire, align 4
  %t1 = add nsw i32 %t0, 4
  store i32 %t1, ptr %v57, align 4
  store ptr @"?gf@@3PAUF@@A", ptr %m0, align 8
  %t2 = getelementptr inbounds i8, ptr @"?gf@@3PAUF@@A", i64 24
  store ptr %t2, ptr %m1, align 8
  br label %L1
L1:
  %t3 = load ptr, ptr %m0, align 8
  %t4 = load ptr, ptr %m1, align 8
  %t5 = icmp ne ptr %t3, %t4
  br i1 %t5, label %L2, label %L4
L2:
  %t6 = load ptr, ptr %m0, align 8
  store ptr %t6, ptr %v58, align 8
  %t7 = load ptr, ptr %v58, align 8
  call void @"?take@@YAXAEBUF@@@Z"(ptr %t7)
  br label %L3
L3:
  %t8 = load ptr, ptr %m0, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 12
  store ptr %t9, ptr %m0, align 8
  br label %L1
L4:
  %t10 = sext i32 0 to i64
  %t11 = mul i64 %t10, 8
  %t12 = getelementptr inbounds i8, ptr @"?gy@@3PAUY@@A", i64 %t11
  %t13 = load i32, ptr %t12, align 4
  call void @"?note@@YAXH@Z"(i32 %t13)
  %t14 = sext i32 0 to i64
  %t15 = mul i64 %t14, 8
  %t16 = getelementptr inbounds i8, ptr @"?gy@@3PAUY@@A", i64 %t15
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  %t18 = load i32, ptr %t17, align 4
  call void @"?note@@YAXH@Z"(i32 %t18)
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 8
  %t21 = getelementptr inbounds i8, ptr @"?gy@@3PAUY@@A", i64 %t20
  %t22 = load i32, ptr %t21, align 4
  call void @"?note@@YAXH@Z"(i32 %t22)
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 8
  %t25 = getelementptr inbounds i8, ptr @"?gy@@3PAUY@@A", i64 %t24
  %t26 = getelementptr inbounds i8, ptr %t25, i64 4
  %t27 = load i32, ptr %t26, align 4
  call void @"?note@@YAXH@Z"(i32 %t27)
  store ptr @"?gem@@3PAUEm@@A", ptr %m2, align 8
  %t28 = getelementptr inbounds i8, ptr @"?gem@@3PAUEm@@A", i64 16
  store ptr %t28, ptr %m3, align 8
  br label %L5
L5:
  %t29 = load ptr, ptr %m2, align 8
  %t30 = load ptr, ptr %m3, align 8
  %t31 = icmp ne ptr %t29, %t30
  br i1 %t31, label %L6, label %L8
L6:
  %t32 = load ptr, ptr %m2, align 8
  store ptr %t32, ptr %v59, align 8
  %t33 = load ptr, ptr %v59, align 8
  %t34 = getelementptr inbounds i8, ptr %t33, i64 4
  %t35 = load i32, ptr %t34, align 4
  call void @"?note@@YAXH@Z"(i32 %t35)
  br label %L7
L7:
  %t36 = load ptr, ptr %m2, align 8
  %t37 = getelementptr inbounds i8, ptr %t36, i64 8
  store ptr %t37, ptr %m2, align 8
  br label %L5
L8:
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v60, i8 0, i64 8, i1 false)
  store i32 6, ptr %v60, align 4
  %t38 = getelementptr inbounds i8, ptr %v60, i64 4
  store i32 7, ptr %t38, align 4
  %t39 = getelementptr inbounds i8, ptr %v60, i64 8
  store i32 8, ptr %t39, align 4
  %t40 = sext i32 0 to i64
  %t41 = mul i64 %t40, 12
  %t42 = getelementptr inbounds i8, ptr %v60, i64 %t41
  call void @"?take@@YAXAEBUF@@@Z"(ptr %t42)
  %t43 = udiv i64 12, 12
  %t44 = trunc i64 %t43 to i32
  call void @"?note@@YAXH@Z"(i32 %t44)
  %t45 = load i32, ptr %v57, align 4
  %t46 = sext i32 %t45 to i64
  %t47 = mul i64 %t46, 12
  %t48 = icmp ult i64 %t46, 2
  %t49 = select i1 %t48, i64 -1, i64 %t47
  %t50 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t49)
  call void @llvm.memset.p0.i64(ptr align 4 %t50, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t50, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t50, i8 0, i64 8, i1 false)
  store i32 9, ptr %t50, align 4
  %t51 = getelementptr inbounds i8, ptr %t50, i64 4
  store i32 10, ptr %t51, align 4
  %t52 = getelementptr inbounds i8, ptr %t50, i64 8
  store i32 11, ptr %t52, align 4
  %t53 = getelementptr inbounds i8, ptr %t50, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t53, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t53, i8 0, i64 8, i1 false)
  store i32 12, ptr %t53, align 4
  %t54 = getelementptr inbounds i8, ptr %t53, i64 4
  store i32 13, ptr %t54, align 4
  %t55 = getelementptr inbounds i8, ptr %t53, i64 8
  store i32 14, ptr %t55, align 4
  %t56 = sub i64 %t47, 24
  %t57 = getelementptr inbounds i8, ptr %t50, i64 24
  call void @llvm.memset.p0.i64(ptr align 1 %t57, i8 0, i64 %t56, i1 false)
  store ptr %t50, ptr %v61, align 8
  store i32 0, ptr %v62, align 4
  br label %L9
L9:
  %t58 = load i32, ptr %v62, align 4
  %t59 = load i32, ptr %v57, align 4
  %t60 = icmp slt i32 %t58, %t59
  br i1 %t60, label %L10, label %L12
L10:
  %t61 = load ptr, ptr %v61, align 8
  %t62 = load i32, ptr %v62, align 4
  %t63 = sext i32 %t62 to i64
  %t64 = mul i64 %t63, 12
  %t65 = getelementptr inbounds i8, ptr %t61, i64 %t64
  call void @"?take@@YAXAEBUF@@@Z"(ptr %t65)
  br label %L11
L11:
  %t66 = load i32, ptr %v62, align 4
  %t67 = add nsw i32 %t66, 1
  store i32 %t67, ptr %v62, align 4
  br label %L9
L12:
  %t68 = load ptr, ptr %v61, align 8
  %t69 = icmp ne ptr %t68, null
  br i1 %t69, label %L13, label %L14
L13:
  call void @"??_V@YAXPEAX@Z"(ptr %t68)
  br label %L14
L14:
  %t70 = load i32, ptr %v57, align 4
  %t71 = sext i32 %t70 to i64
  %t72 = mul i64 %t71, 12
  %t73 = icmp ult i64 %t71, 2
  %t74 = select i1 %t73, i64 -1, i64 %t72
  %t75 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t74)
  call void @llvm.memset.p0.i64(ptr align 4 %t75, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t75, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t75, i8 0, i64 8, i1 false)
  store i32 1, ptr %t75, align 4
  %t76 = getelementptr inbounds i8, ptr %t75, i64 4
  store i32 2, ptr %t76, align 4
  %t77 = getelementptr inbounds i8, ptr %t75, i64 8
  %t78 = load i32, ptr %t77, align 1
  %t79 = and i32 %t78, -8
  %t80 = and i32 3, 7
  %t81 = shl i32 %t80, 0
  %t82 = or i32 %t79, %t81
  store i32 %t82, ptr %t77, align 1
  %t83 = getelementptr inbounds i8, ptr %t75, i64 8
  %t84 = load i32, ptr %t83, align 1
  %t85 = and i32 %t84, -65409
  %t86 = and i32 4, 511
  %t87 = shl i32 %t86, 7
  %t88 = or i32 %t85, %t87
  store i32 %t88, ptr %t83, align 1
  %t89 = getelementptr inbounds i8, ptr %t75, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t89, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t89, i8 0, i64 8, i1 false)
  store i32 5, ptr %t89, align 4
  %t90 = getelementptr inbounds i8, ptr %t89, i64 4
  store i32 6, ptr %t90, align 4
  %t91 = sub i64 %t72, 24
  %t92 = getelementptr inbounds i8, ptr %t75, i64 24
  call void @llvm.memset.p0.i64(ptr align 1 %t92, i8 0, i64 %t91, i1 false)
  store ptr %t75, ptr %v63, align 8
  store i32 0, ptr %v64, align 4
  br label %L15
L15:
  %t93 = load i32, ptr %v64, align 4
  %t94 = load i32, ptr %v57, align 4
  %t95 = icmp slt i32 %t93, %t94
  br i1 %t95, label %L16, label %L18
L16:
  %t96 = load ptr, ptr %v63, align 8
  %t97 = load i32, ptr %v64, align 4
  %t98 = sext i32 %t97 to i64
  %t99 = mul i64 %t98, 12
  %t100 = getelementptr inbounds i8, ptr %t96, i64 %t99
  call void @"?take@@YAXAEBUBf@@@Z"(ptr %t100)
  br label %L17
L17:
  %t101 = load i32, ptr %v64, align 4
  %t102 = add nsw i32 %t101, 1
  store i32 %t102, ptr %v64, align 4
  br label %L15
L18:
  %t103 = load ptr, ptr %v63, align 8
  %t104 = icmp ne ptr %t103, null
  br i1 %t104, label %L19, label %L20
L19:
  call void @"??_V@YAXPEAX@Z"(ptr %t103)
  br label %L20
L20:
  %t105 = load i32, ptr %v57, align 4
  %t106 = sext i32 %t105 to i64
  %t107 = mul i64 %t106, 12
  %t108 = icmp ult i64 %t106, 2
  %t109 = select i1 %t108, i64 -1, i64 %t107
  %t110 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t109)
  call void @llvm.memset.p0.i64(ptr align 4 %t110, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t110, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t110, i8 0, i64 8, i1 false)
  store i32 1, ptr %t110, align 4
  %t111 = getelementptr inbounds i8, ptr %t110, i64 4
  store i32 2, ptr %t111, align 4
  %t112 = getelementptr inbounds i8, ptr %t110, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t112, i8 0, i64 4, i1 false)
  store i32 3, ptr %t112, align 4
  %t113 = getelementptr inbounds i8, ptr %t110, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t113, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t113, i8 0, i64 8, i1 false)
  store i32 4, ptr %t113, align 4
  %t114 = getelementptr inbounds i8, ptr %t113, i64 4
  store i32 5, ptr %t114, align 4
  %t115 = getelementptr inbounds i8, ptr %t113, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t115, i8 0, i64 4, i1 false)
  store i32 6, ptr %t115, align 4
  %t116 = sub i64 %t107, 24
  %t117 = getelementptr inbounds i8, ptr %t110, i64 24
  call void @llvm.memset.p0.i64(ptr align 1 %t117, i8 0, i64 %t116, i1 false)
  store ptr %t110, ptr %v65, align 8
  store i32 0, ptr %v66, align 4
  br label %L21
L21:
  %t118 = load i32, ptr %v66, align 4
  %t119 = load i32, ptr %v57, align 4
  %t120 = icmp slt i32 %t118, %t119
  br i1 %t120, label %L22, label %L24
L22:
  %t121 = load ptr, ptr %v65, align 8
  %t122 = load i32, ptr %v66, align 4
  %t123 = sext i32 %t122 to i64
  %t124 = mul i64 %t123, 12
  %t125 = getelementptr inbounds i8, ptr %t121, i64 %t124
  call void @"?take@@YAXAEBUCn@@@Z"(ptr %t125)
  br label %L23
L23:
  %t126 = load i32, ptr %v66, align 4
  %t127 = add nsw i32 %t126, 1
  store i32 %t127, ptr %v66, align 4
  br label %L21
L24:
  %t128 = load ptr, ptr %v65, align 8
  %t129 = icmp ne ptr %t128, null
  br i1 %t129, label %L25, label %L26
L25:
  call void @"??_V@YAXPEAX@Z"(ptr %t128)
  br label %L26
L26:
  %t130 = load i32, ptr @"?h@@3IA", align 4
  %t131 = urem i32 %t130, 100000007
  ret i32 %t131
}

define linkonce_odr dso_local ptr @"??0W@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v23, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0W@@QEAA@H@Z" = comdat any

define internal void @"?take@@YAXAEBUF@@@Z"(ptr %a0) {
L0:
  %v49 = alloca ptr, align 8
  store ptr %a0, ptr %v49, align 8
  %t0 = load ptr, ptr %v49, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"?note@@YAXH@Z"(i32 %t1)
  %t2 = load ptr, ptr %v49, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  call void @"?note@@YAXH@Z"(i32 %t4)
  %t5 = load ptr, ptr %v49, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  call void @"?note@@YAXH@Z"(i32 %t7)
  ret void
}

define internal void @"?note@@YAXH@Z"(i32 %a0) {
L0:
  %v47 = alloca i32, align 4
  store i32 %a0, ptr %v47, align 4
  %t0 = load i32, ptr @"?h@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v47, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?h@@3IA", align 4
  ret void
}

define internal void @"?take@@YAXAEBUBf@@@Z"(ptr %a0) {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"?note@@YAXH@Z"(i32 %t1)
  %t2 = load ptr, ptr %v51, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  call void @"?note@@YAXH@Z"(i32 %t4)
  %t5 = load ptr, ptr %v51, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i8, ptr %t6, align 1
  %t8 = trunc i8 %t7 to i3
  %t9 = sext i3 %t8 to i32
  call void @"?note@@YAXH@Z"(i32 %t9)
  %t10 = load ptr, ptr %v51, align 8
  %t11 = getelementptr inbounds i8, ptr %t10, i64 8
  %t12 = load i16, ptr %t11, align 1
  %t13 = lshr i16 %t12, 7
  %t14 = trunc i16 %t13 to i9
  %t15 = sext i9 %t14 to i32
  call void @"?note@@YAXH@Z"(i32 %t15)
  ret void
}

define internal void @"?take@@YAXAEBUCn@@@Z"(ptr %a0) {
L0:
  %v53 = alloca ptr, align 8
  store ptr %a0, ptr %v53, align 8
  %t0 = load ptr, ptr %v53, align 8
  %t1 = load i32, ptr %t0, align 4
  call void @"?note@@YAXH@Z"(i32 %t1)
  %t2 = load ptr, ptr %v53, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 4
  %t4 = load i32, ptr %t3, align 4
  call void @"?note@@YAXH@Z"(i32 %t4)
  %t5 = load ptr, ptr %v53, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 8
  %t7 = load i32, ptr %t6, align 4
  call void @"?note@@YAXH@Z"(i32 %t7)
  ret void
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  call void @"global.init.1"()
  call void @"global.init.2"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

