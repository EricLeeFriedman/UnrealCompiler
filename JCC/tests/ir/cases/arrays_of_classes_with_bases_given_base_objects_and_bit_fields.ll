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
  %t48 = icmp ugt i64 %t46, 1537228672809129301
  %t49 = select i1 %t48, i64 -1, i64 %t47
  %t50 = icmp ult i64 %t46, 2
  %t51 = select i1 %t50, i64 -1, i64 %t49
  %t52 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t51)
  call void @llvm.memset.p0.i64(ptr align 4 %t52, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t52, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t52, i8 0, i64 8, i1 false)
  store i32 9, ptr %t52, align 4
  %t53 = getelementptr inbounds i8, ptr %t52, i64 4
  store i32 10, ptr %t53, align 4
  %t54 = getelementptr inbounds i8, ptr %t52, i64 8
  store i32 11, ptr %t54, align 4
  %t55 = getelementptr inbounds i8, ptr %t52, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t55, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t55, i8 0, i64 8, i1 false)
  store i32 12, ptr %t55, align 4
  %t56 = getelementptr inbounds i8, ptr %t55, i64 4
  store i32 13, ptr %t56, align 4
  %t57 = getelementptr inbounds i8, ptr %t55, i64 8
  store i32 14, ptr %t57, align 4
  %t58 = sub i64 %t47, 24
  %t59 = getelementptr inbounds i8, ptr %t52, i64 24
  call void @llvm.memset.p0.i64(ptr align 1 %t59, i8 0, i64 %t58, i1 false)
  store ptr %t52, ptr %v61, align 8
  store i32 0, ptr %v62, align 4
  br label %L9
L9:
  %t60 = load i32, ptr %v62, align 4
  %t61 = load i32, ptr %v57, align 4
  %t62 = icmp slt i32 %t60, %t61
  br i1 %t62, label %L10, label %L12
L10:
  %t63 = load ptr, ptr %v61, align 8
  %t64 = load i32, ptr %v62, align 4
  %t65 = sext i32 %t64 to i64
  %t66 = mul i64 %t65, 12
  %t67 = getelementptr inbounds i8, ptr %t63, i64 %t66
  call void @"?take@@YAXAEBUF@@@Z"(ptr %t67)
  br label %L11
L11:
  %t68 = load i32, ptr %v62, align 4
  %t69 = add nsw i32 %t68, 1
  store i32 %t69, ptr %v62, align 4
  br label %L9
L12:
  %t70 = load ptr, ptr %v61, align 8
  %t71 = icmp ne ptr %t70, null
  br i1 %t71, label %L13, label %L14
L13:
  call void @"??_V@YAXPEAX@Z"(ptr %t70)
  br label %L14
L14:
  %t72 = load i32, ptr %v57, align 4
  %t73 = sext i32 %t72 to i64
  %t74 = mul i64 %t73, 12
  %t75 = icmp ugt i64 %t73, 1537228672809129301
  %t76 = select i1 %t75, i64 -1, i64 %t74
  %t77 = icmp ult i64 %t73, 2
  %t78 = select i1 %t77, i64 -1, i64 %t76
  %t79 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t78)
  call void @llvm.memset.p0.i64(ptr align 4 %t79, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t79, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t79, i8 0, i64 8, i1 false)
  store i32 1, ptr %t79, align 4
  %t80 = getelementptr inbounds i8, ptr %t79, i64 4
  store i32 2, ptr %t80, align 4
  %t81 = getelementptr inbounds i8, ptr %t79, i64 8
  %t82 = load i32, ptr %t81, align 1
  %t83 = and i32 %t82, -8
  %t84 = and i32 3, 7
  %t85 = shl i32 %t84, 0
  %t86 = or i32 %t83, %t85
  store i32 %t86, ptr %t81, align 1
  %t87 = getelementptr inbounds i8, ptr %t79, i64 8
  %t88 = load i32, ptr %t87, align 1
  %t89 = and i32 %t88, -65409
  %t90 = and i32 4, 511
  %t91 = shl i32 %t90, 7
  %t92 = or i32 %t89, %t91
  store i32 %t92, ptr %t87, align 1
  %t93 = getelementptr inbounds i8, ptr %t79, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t93, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t93, i8 0, i64 8, i1 false)
  store i32 5, ptr %t93, align 4
  %t94 = getelementptr inbounds i8, ptr %t93, i64 4
  store i32 6, ptr %t94, align 4
  %t95 = sub i64 %t74, 24
  %t96 = getelementptr inbounds i8, ptr %t79, i64 24
  call void @llvm.memset.p0.i64(ptr align 1 %t96, i8 0, i64 %t95, i1 false)
  store ptr %t79, ptr %v63, align 8
  store i32 0, ptr %v64, align 4
  br label %L15
L15:
  %t97 = load i32, ptr %v64, align 4
  %t98 = load i32, ptr %v57, align 4
  %t99 = icmp slt i32 %t97, %t98
  br i1 %t99, label %L16, label %L18
L16:
  %t100 = load ptr, ptr %v63, align 8
  %t101 = load i32, ptr %v64, align 4
  %t102 = sext i32 %t101 to i64
  %t103 = mul i64 %t102, 12
  %t104 = getelementptr inbounds i8, ptr %t100, i64 %t103
  call void @"?take@@YAXAEBUBf@@@Z"(ptr %t104)
  br label %L17
L17:
  %t105 = load i32, ptr %v64, align 4
  %t106 = add nsw i32 %t105, 1
  store i32 %t106, ptr %v64, align 4
  br label %L15
L18:
  %t107 = load ptr, ptr %v63, align 8
  %t108 = icmp ne ptr %t107, null
  br i1 %t108, label %L19, label %L20
L19:
  call void @"??_V@YAXPEAX@Z"(ptr %t107)
  br label %L20
L20:
  %t109 = load i32, ptr %v57, align 4
  %t110 = sext i32 %t109 to i64
  %t111 = mul i64 %t110, 12
  %t112 = icmp ugt i64 %t110, 1537228672809129301
  %t113 = select i1 %t112, i64 -1, i64 %t111
  %t114 = icmp ult i64 %t110, 2
  %t115 = select i1 %t114, i64 -1, i64 %t113
  %t116 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t115)
  call void @llvm.memset.p0.i64(ptr align 4 %t116, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t116, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t116, i8 0, i64 8, i1 false)
  store i32 1, ptr %t116, align 4
  %t117 = getelementptr inbounds i8, ptr %t116, i64 4
  store i32 2, ptr %t117, align 4
  %t118 = getelementptr inbounds i8, ptr %t116, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t118, i8 0, i64 4, i1 false)
  store i32 3, ptr %t118, align 4
  %t119 = getelementptr inbounds i8, ptr %t116, i64 12
  call void @llvm.memset.p0.i64(ptr align 4 %t119, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %t119, i8 0, i64 8, i1 false)
  store i32 4, ptr %t119, align 4
  %t120 = getelementptr inbounds i8, ptr %t119, i64 4
  store i32 5, ptr %t120, align 4
  %t121 = getelementptr inbounds i8, ptr %t119, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t121, i8 0, i64 4, i1 false)
  store i32 6, ptr %t121, align 4
  %t122 = sub i64 %t111, 24
  %t123 = getelementptr inbounds i8, ptr %t116, i64 24
  call void @llvm.memset.p0.i64(ptr align 1 %t123, i8 0, i64 %t122, i1 false)
  store ptr %t116, ptr %v65, align 8
  store i32 0, ptr %v66, align 4
  br label %L21
L21:
  %t124 = load i32, ptr %v66, align 4
  %t125 = load i32, ptr %v57, align 4
  %t126 = icmp slt i32 %t124, %t125
  br i1 %t126, label %L22, label %L24
L22:
  %t127 = load ptr, ptr %v65, align 8
  %t128 = load i32, ptr %v66, align 4
  %t129 = sext i32 %t128 to i64
  %t130 = mul i64 %t129, 12
  %t131 = getelementptr inbounds i8, ptr %t127, i64 %t130
  call void @"?take@@YAXAEBUCn@@@Z"(ptr %t131)
  br label %L23
L23:
  %t132 = load i32, ptr %v66, align 4
  %t133 = add nsw i32 %t132, 1
  store i32 %t133, ptr %v66, align 4
  br label %L21
L24:
  %t134 = load ptr, ptr %v65, align 8
  %t135 = icmp ne ptr %t134, null
  br i1 %t135, label %L25, label %L26
L25:
  call void @"??_V@YAXPEAX@Z"(ptr %t134)
  br label %L26
L26:
  %t136 = load i32, ptr @"?h@@3IA", align 4
  %t137 = urem i32 %t136, 100000007
  ret i32 %t137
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

