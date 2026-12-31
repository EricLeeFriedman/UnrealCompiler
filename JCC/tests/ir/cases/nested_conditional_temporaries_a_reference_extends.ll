target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?s@S@@2HA" = dso_local global i32 0, align 4

define dso_local i32 @"?bar@@YAH_N0@Z"(i1 zeroext %a0, i1 zeroext %a1) {
L0:
  %v22 = alloca i8, align 1
  %v23 = alloca i8, align 1
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v22, align 1
  %t1 = zext i1 %a1 to i8
  store i8 %t1, ptr %v23, align 1
  %t2 = load i32, ptr @"?s@S@@2HA", align 4
  %t3 = load i8, ptr %v22, align 1
  %t4 = trunc i8 %t3 to i1
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load i8, ptr %v23, align 1
  %t6 = trunc i8 %t5 to i1
  br i1 %t6, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t7 = phi i32 [ 7, %L4 ], [ 5, %L5 ]
  br label %L3
L2:
  %t8 = load i8, ptr %v23, align 1
  %t9 = trunc i8 %t8 to i1
  br i1 %t9, label %L7, label %L8
L7:
  br label %L9
L8:
  br label %L9
L9:
  %t10 = phi i32 [ 8, %L7 ], [ 9, %L8 ]
  br label %L3
L3:
  %t11 = phi i32 [ %t7, %L6 ], [ %t10, %L9 ]
  %t12 = sub nsw i32 %t2, %t11
  ret i32 %t12
}

define dso_local i32 @"?foo@@YAH_N0@Z"(i1 zeroext %a0, i1 zeroext %a1) {
L0:
  %m0 = alloca [3 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [3 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  store i8 0, ptr %m3, align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [1 x i8], align 1
  store i8 0, ptr %m5, align 1
  %m6 = alloca [4 x i8], align 1
  %m7 = alloca [1 x i8], align 1
  store i8 0, ptr %m7, align 1
  %m8 = alloca [5 x i8], align 1
  %m9 = alloca [1 x i8], align 1
  store i8 0, ptr %m9, align 1
  %m10 = alloca [1 x i8], align 1
  store i8 0, ptr %m10, align 1
  %m11 = alloca [1 x i8], align 1
  store i8 0, ptr %m11, align 1
  %m12 = alloca [1 x i8], align 1
  store i8 0, ptr %m12, align 1
  %m13 = alloca [1 x i8], align 1
  store i8 0, ptr %m13, align 1
  %m14 = alloca [1 x i8], align 1
  store i8 0, ptr %m14, align 1
  %m15 = alloca [1 x i8], align 1
  store i8 0, ptr %m15, align 1
  %m16 = alloca [1 x i8], align 1
  store i8 0, ptr %m16, align 1
  %m17 = alloca [1 x i8], align 1
  store i8 0, ptr %m17, align 1
  %m18 = alloca [8 x i8], align 8
  %m19 = alloca [8 x i8], align 8
  %v25 = alloca i8, align 1
  %v26 = alloca i8, align 1
  %v28 = alloca i32, align 4
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v25, align 1
  %t1 = zext i1 %a1 to i8
  store i8 %t1, ptr %v26, align 1
  store i32 1, ptr %v28, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 3, i1 false)
  %t2 = call ptr @"??0S@@QEAA@H@Z"(ptr %m0, i32 1)
  %t3 = getelementptr inbounds i8, ptr %m0, i64 1
  %t4 = call ptr @"??0S@@QEAA@H@Z"(ptr %t3, i32 2)
  %t5 = getelementptr inbounds i8, ptr %m0, i64 2
  %t6 = call ptr @"??0S@@QEAA@H@Z"(ptr %t5, i32 3)
  %t7 = load i32, ptr %v28, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds i8, ptr %m0, i64 %t8
  store ptr %t9, ptr %v29, align 8
  %t10 = call ptr @"??0S@@QEAA@H@Z"(ptr %m1, i32 0)
  store ptr %m1, ptr %v30, align 8
  %t11 = load i8, ptr %v25, align 1
  %t12 = trunc i8 %t11 to i1
  br i1 %t12, label %L1, label %L2
L1:
  %t13 = load i8, ptr %v26, align 1
  %t14 = trunc i8 %t13 to i1
  br i1 %t14, label %L4, label %L5
L4:
  call void @llvm.memset.p0.i64(ptr align 1 %m2, i8 0, i64 3, i1 false)
  %t15 = call ptr @"??0S@@QEAA@H@Z"(ptr %m2, i32 1)
  %t16 = getelementptr inbounds i8, ptr %m2, i64 1
  %t17 = call ptr @"??0S@@QEAA@H@Z"(ptr %t16, i32 2)
  %t18 = getelementptr inbounds i8, ptr %m2, i64 2
  %t19 = call ptr @"??0S@@QEAA@H@Z"(ptr %t18, i32 3)
  store i8 1, ptr %m3, align 1
  %t20 = load i32, ptr %v28, align 4
  %t21 = sext i32 %t20 to i64
  %t22 = getelementptr inbounds i8, ptr %m2, i64 %t21
  br label %L6
L5:
  %t23 = call ptr @"??0S@@QEAA@H@Z"(ptr %m4, i32 0)
  store i8 1, ptr %m5, align 1
  br label %L6
L6:
  %t24 = phi ptr [ %t22, %L4 ], [ %m4, %L5 ]
  br label %L3
L2:
  %t25 = load i8, ptr %v26, align 1
  %t26 = trunc i8 %t25 to i1
  br i1 %t26, label %L7, label %L8
L7:
  call void @llvm.memset.p0.i64(ptr align 1 %m6, i8 0, i64 4, i1 false)
  %t27 = call ptr @"??0S@@QEAA@H@Z"(ptr %m6, i32 1)
  %t28 = getelementptr inbounds i8, ptr %m6, i64 1
  %t29 = call ptr @"??0S@@QEAA@H@Z"(ptr %t28, i32 2)
  %t30 = getelementptr inbounds i8, ptr %m6, i64 2
  %t31 = call ptr @"??0S@@QEAA@H@Z"(ptr %t30, i32 3)
  %t32 = getelementptr inbounds i8, ptr %m6, i64 3
  %t33 = call ptr @"??0S@@QEAA@H@Z"(ptr %t32, i32 4)
  store i8 1, ptr %m7, align 1
  %t34 = load i32, ptr %v28, align 4
  %t35 = sext i32 %t34 to i64
  %t36 = getelementptr inbounds i8, ptr %m6, i64 %t35
  br label %L9
L8:
  call void @llvm.memset.p0.i64(ptr align 1 %m8, i8 0, i64 5, i1 false)
  %t37 = call ptr @"??0S@@QEAA@H@Z"(ptr %m8, i32 1)
  %t38 = getelementptr inbounds i8, ptr %m8, i64 1
  %t39 = call ptr @"??0S@@QEAA@H@Z"(ptr %t38, i32 2)
  %t40 = getelementptr inbounds i8, ptr %m8, i64 2
  %t41 = call ptr @"??0S@@QEAA@H@Z"(ptr %t40, i32 3)
  %t42 = getelementptr inbounds i8, ptr %m8, i64 3
  %t43 = call ptr @"??0S@@QEAA@H@Z"(ptr %t42, i32 4)
  %t44 = getelementptr inbounds i8, ptr %m8, i64 4
  %t45 = call ptr @"??0S@@QEAA@H@Z"(ptr %t44, i32 5)
  store i8 1, ptr %m9, align 1
  %t46 = load i32, ptr %v28, align 4
  %t47 = sext i32 %t46 to i64
  %t48 = getelementptr inbounds i8, ptr %m8, i64 %t47
  br label %L9
L9:
  %t49 = phi ptr [ %t36, %L7 ], [ %t48, %L8 ]
  br label %L3
L3:
  %t50 = phi ptr [ %t24, %L6 ], [ %t49, %L9 ]
  store ptr %t50, ptr %v31, align 8
  %t53 = ptrtoint ptr %t50 to i64
  %t54 = ptrtoint ptr %m2 to i64
  %t51 = sub i64 %t53, %t54
  %t52 = icmp ult i64 %t51, 3
  %t56 = load i8, ptr %m3, align 1
  %t55 = icmp ne i8 %t56, 0
  store i8 0, ptr %m3, align 1
  %t57 = and i1 %t55, %t52
  %t58 = xor i1 %t52, true
  %t59 = and i1 %t55, %t58
  %t60 = zext i1 %t57 to i8
  %t61 = zext i1 %t59 to i8
  store i8 %t60, ptr %m10, align 1
  store i8 %t61, ptr %m11, align 1
  %t64 = ptrtoint ptr %t50 to i64
  %t65 = ptrtoint ptr %m4 to i64
  %t62 = sub i64 %t64, %t65
  %t63 = icmp ult i64 %t62, 1
  %t67 = load i8, ptr %m5, align 1
  %t66 = icmp ne i8 %t67, 0
  store i8 0, ptr %m5, align 1
  %t68 = and i1 %t66, %t63
  %t69 = xor i1 %t63, true
  %t70 = and i1 %t66, %t69
  %t71 = zext i1 %t68 to i8
  %t72 = zext i1 %t70 to i8
  store i8 %t71, ptr %m12, align 1
  store i8 %t72, ptr %m13, align 1
  %t75 = ptrtoint ptr %t50 to i64
  %t76 = ptrtoint ptr %m6 to i64
  %t73 = sub i64 %t75, %t76
  %t74 = icmp ult i64 %t73, 4
  %t78 = load i8, ptr %m7, align 1
  %t77 = icmp ne i8 %t78, 0
  store i8 0, ptr %m7, align 1
  %t79 = and i1 %t77, %t74
  %t80 = xor i1 %t74, true
  %t81 = and i1 %t77, %t80
  %t82 = zext i1 %t79 to i8
  %t83 = zext i1 %t81 to i8
  store i8 %t82, ptr %m14, align 1
  store i8 %t83, ptr %m15, align 1
  %t86 = ptrtoint ptr %t50 to i64
  %t87 = ptrtoint ptr %m8 to i64
  %t84 = sub i64 %t86, %t87
  %t85 = icmp ult i64 %t84, 5
  %t89 = load i8, ptr %m9, align 1
  %t88 = icmp ne i8 %t89, 0
  store i8 0, ptr %m9, align 1
  %t90 = and i1 %t88, %t85
  %t91 = xor i1 %t85, true
  %t92 = and i1 %t88, %t91
  %t93 = zext i1 %t90 to i8
  %t94 = zext i1 %t92 to i8
  store i8 %t93, ptr %m16, align 1
  store i8 %t94, ptr %m17, align 1
  %t95 = load i8, ptr %m17, align 1
  %t96 = icmp ne i8 %t95, 0
  br i1 %t96, label %L10, label %L11
L10:
  store i64 5, ptr %m18, align 8
  br label %L12
L12:
  %t97 = load i64, ptr %m18, align 8
  %t98 = icmp ne i64 %t97, 0
  br i1 %t98, label %L13, label %L14
L13:
  %t99 = sub i64 %t97, 1
  store i64 %t99, ptr %m18, align 8
  %t100 = mul i64 %t99, 1
  %t101 = getelementptr inbounds i8, ptr %m8, i64 %t100
  call void @"??1S@@QEAA@XZ"(ptr %t101)
  br label %L12
L14:
  store i8 0, ptr %m17, align 1
  br label %L11
L11:
  %t102 = load i8, ptr %m15, align 1
  %t103 = icmp ne i8 %t102, 0
  br i1 %t103, label %L15, label %L16
L15:
  %t104 = getelementptr inbounds i8, ptr %m6, i64 3
  call void @"??1S@@QEAA@XZ"(ptr %t104)
  %t105 = getelementptr inbounds i8, ptr %m6, i64 2
  call void @"??1S@@QEAA@XZ"(ptr %t105)
  %t106 = getelementptr inbounds i8, ptr %m6, i64 1
  call void @"??1S@@QEAA@XZ"(ptr %t106)
  call void @"??1S@@QEAA@XZ"(ptr %m6)
  store i8 0, ptr %m15, align 1
  br label %L16
L16:
  %t107 = load i8, ptr %m13, align 1
  %t108 = icmp ne i8 %t107, 0
  br i1 %t108, label %L17, label %L18
L17:
  call void @"??1S@@QEAA@XZ"(ptr %m4)
  store i8 0, ptr %m13, align 1
  br label %L18
L18:
  %t109 = load i8, ptr %m11, align 1
  %t110 = icmp ne i8 %t109, 0
  br i1 %t110, label %L19, label %L20
L19:
  %t111 = getelementptr inbounds i8, ptr %m2, i64 2
  call void @"??1S@@QEAA@XZ"(ptr %t111)
  %t112 = getelementptr inbounds i8, ptr %m2, i64 1
  call void @"??1S@@QEAA@XZ"(ptr %t112)
  call void @"??1S@@QEAA@XZ"(ptr %m2)
  store i8 0, ptr %m11, align 1
  br label %L20
L20:
  %t113 = load i8, ptr %v26, align 1
  %t114 = trunc i8 %t113 to i1
  %t115 = load i8, ptr %v25, align 1
  %t116 = trunc i8 %t115 to i1
  %t117 = call i32 @"?bar@@YAH_N0@Z"(i1 zeroext %t116, i1 zeroext %t114)
  %t118 = load i8, ptr %m16, align 1
  %t119 = icmp ne i8 %t118, 0
  br i1 %t119, label %L21, label %L22
L21:
  store i64 5, ptr %m19, align 8
  br label %L23
L23:
  %t120 = load i64, ptr %m19, align 8
  %t121 = icmp ne i64 %t120, 0
  br i1 %t121, label %L24, label %L25
L24:
  %t122 = sub i64 %t120, 1
  store i64 %t122, ptr %m19, align 8
  %t123 = mul i64 %t122, 1
  %t124 = getelementptr inbounds i8, ptr %m8, i64 %t123
  call void @"??1S@@QEAA@XZ"(ptr %t124)
  br label %L23
L25:
  store i8 0, ptr %m16, align 1
  br label %L22
L22:
  %t125 = load i8, ptr %m14, align 1
  %t126 = icmp ne i8 %t125, 0
  br i1 %t126, label %L26, label %L27
L26:
  %t127 = getelementptr inbounds i8, ptr %m6, i64 3
  call void @"??1S@@QEAA@XZ"(ptr %t127)
  %t128 = getelementptr inbounds i8, ptr %m6, i64 2
  call void @"??1S@@QEAA@XZ"(ptr %t128)
  %t129 = getelementptr inbounds i8, ptr %m6, i64 1
  call void @"??1S@@QEAA@XZ"(ptr %t129)
  call void @"??1S@@QEAA@XZ"(ptr %m6)
  store i8 0, ptr %m14, align 1
  br label %L27
L27:
  %t130 = load i8, ptr %m12, align 1
  %t131 = icmp ne i8 %t130, 0
  br i1 %t131, label %L28, label %L29
L28:
  call void @"??1S@@QEAA@XZ"(ptr %m4)
  store i8 0, ptr %m12, align 1
  br label %L29
L29:
  %t132 = load i8, ptr %m10, align 1
  %t133 = icmp ne i8 %t132, 0
  br i1 %t133, label %L30, label %L31
L30:
  %t134 = getelementptr inbounds i8, ptr %m2, i64 2
  call void @"??1S@@QEAA@XZ"(ptr %t134)
  %t135 = getelementptr inbounds i8, ptr %m2, i64 1
  call void @"??1S@@QEAA@XZ"(ptr %t135)
  call void @"??1S@@QEAA@XZ"(ptr %m2)
  store i8 0, ptr %m10, align 1
  br label %L31
L31:
  call void @"??1S@@QEAA@XZ"(ptr %m1)
  %t136 = getelementptr inbounds i8, ptr %m0, i64 2
  call void @"??1S@@QEAA@XZ"(ptr %t136)
  %t137 = getelementptr inbounds i8, ptr %m0, i64 1
  call void @"??1S@@QEAA@XZ"(ptr %t137)
  call void @"??1S@@QEAA@XZ"(ptr %m0)
  ret i32 %t117
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?foo@@YAH_N0@Z"(i1 zeroext true, i1 zeroext true)
  %t1 = call i32 @"?foo@@YAH_N0@Z"(i1 zeroext true, i1 zeroext false)
  %t2 = add nsw i32 %t0, %t1
  %t3 = call i32 @"?foo@@YAH_N0@Z"(i1 zeroext false, i1 zeroext true)
  %t4 = add nsw i32 %t2, %t3
  %t5 = call i32 @"?foo@@YAH_N0@Z"(i1 zeroext false, i1 zeroext false)
  %t6 = add nsw i32 %t4, %t5
  %t7 = load i32, ptr @"?s@S@@2HA", align 4
  %t8 = add nsw i32 %t6, %t7
  ret i32 %t8
}

define linkonce_odr dso_local ptr @"??0S@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v18 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v18, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr @"?s@S@@2HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?s@S@@2HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0S@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1S@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?s@S@@2HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?s@S@@2HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1S@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

