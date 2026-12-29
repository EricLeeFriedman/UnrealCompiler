target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?h@@3IA" = dso_local global i32 0, align 4

@"?n@@3HA" = dso_local global i32 0, align 4

define dso_local void @"?make@@YA?AUHold@@HAEBUT@@@Z"(ptr sret([12 x i8]) align 4 %ret, i32 %a0, ptr %a1) {
L0:
  %v42 = alloca i32, align 4
  %v43 = alloca ptr, align 8
  store i32 %a0, ptr %v42, align 4
  store ptr %a1, ptr %v43, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 12, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v42, align 4
  %t1 = call ptr @"??0T@@QEAA@H@Z"(ptr %ret, i32 %t0)
  %t2 = getelementptr inbounds i8, ptr %ret, i64 4
  %t3 = load i32, ptr %v42, align 4
  %t4 = add nsw i32 %t3, 1
  %t5 = call ptr @"??0T@@QEAA@H@Z"(ptr %t2, i32 %t4)
  %t6 = getelementptr inbounds i8, ptr %ret, i64 8
  %t7 = load i32, ptr %v42, align 4
  %t8 = call ptr @"??0T@@QEAA@H@Z"(ptr %t6, i32 %t7)
  ret void
}

define dso_local ptr @"?pass@@YAAEBURange@@AEBU1@AEBUT@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v45 = alloca ptr, align 8
  %v46 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  store ptr %a1, ptr %v46, align 8
  %t0 = load ptr, ptr %v45, align 8
  ret ptr %t0
}

define dso_local i32 @"?loops@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [12 x i8], align 4
  %m2 = alloca [8 x i8], align 8
  %m3 = alloca [8 x i8], align 8
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [12 x i8], align 4
  %m7 = alloca [8 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [1 x i8], align 1
  store i8 0, ptr %m10, align 1
  %m11 = alloca [12 x i8], align 4
  %m12 = alloca [1 x i8], align 1
  store i8 0, ptr %m12, align 1
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [1 x i8], align 1
  store i8 0, ptr %m14, align 1
  %m15 = alloca [8 x i8], align 8
  %m16 = alloca [8 x i8], align 8
  %m17 = alloca [4 x i8], align 4
  %m18 = alloca [12 x i8], align 4
  %m19 = alloca [8 x i8], align 8
  %m20 = alloca [8 x i8], align 8
  %m21 = alloca [4 x i8], align 4
  %m22 = alloca [12 x i8], align 4
  %m23 = alloca [8 x i8], align 8
  %m24 = alloca [8 x i8], align 8
  %m25 = alloca [12 x i8], align 4
  %m26 = alloca [4 x i8], align 4
  %m27 = alloca [12 x i8], align 4
  %m28 = alloca [4 x i8], align 4
  %m29 = alloca [12 x i8], align 4
  %m30 = alloca [8 x i8], align 8
  %m31 = alloca [8 x i8], align 8
  %m32 = alloca [4 x i8], align 4
  %m33 = alloca [12 x i8], align 4
  %m34 = alloca [8 x i8], align 8
  %m35 = alloca [8 x i8], align 8
  %v49 = alloca i32, align 4
  %v50 = alloca [8 x i8], align 4
  %v51 = alloca ptr, align 8
  %v52 = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca [4 x i8], align 4
  %v55 = alloca ptr, align 8
  %v56 = alloca [4 x i8], align 4
  %v57 = alloca i32, align 4
  %v58 = alloca ptr, align 8
  %v59 = alloca ptr, align 8
  store i32 0, ptr %v49, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v50, i8 0, i64 8, i1 false)
  %t0 = call ptr @"??0T@@QEAA@H@Z"(ptr %v50, i32 1)
  %t1 = getelementptr inbounds i8, ptr %v50, i64 4
  %t2 = call ptr @"??0T@@QEAA@H@Z"(ptr %t1, i32 2)
  %t3 = call ptr @"??0T@@QEAA@H@Z"(ptr %m0, i32 9)
  call void @"?make@@YA?AUHold@@HAEBUT@@@Z"(ptr sret([12 x i8]) align 4 %m1, i32 1, ptr %m0)
  %t4 = call ptr @"?get@Hold@@QEBAAEBURange@@XZ"(ptr %m1)
  %t5 = call ptr @"?begin@Range@@QEBAPEBUT@@XZ"(ptr %t4)
  store ptr %t5, ptr %m2, align 8
  %t6 = call ptr @"?end@Range@@QEBAPEBUT@@XZ"(ptr %t4)
  store ptr %t6, ptr %m3, align 8
  br label %L1
L1:
  %t7 = load ptr, ptr %m2, align 8
  %t8 = load ptr, ptr %m3, align 8
  %t9 = icmp ne ptr %t7, %t8
  br i1 %t9, label %L2, label %L4
L2:
  %t10 = load ptr, ptr %m2, align 8
  store ptr %t10, ptr %v51, align 8
  %t11 = load i32, ptr %v49, align 4
  %t12 = mul nsw i32 %t11, 10
  %t13 = load ptr, ptr %v51, align 8
  %t14 = call i32 @"??BT@@QEBAHXZ"(ptr %t13)
  %t15 = add nsw i32 %t12, %t14
  store i32 %t15, ptr %v49, align 4
  br label %L3
L3:
  %t16 = load ptr, ptr %m2, align 8
  %t17 = getelementptr inbounds i8, ptr %t16, i64 4
  store ptr %t17, ptr %m2, align 8
  br label %L1
L4:
  %t18 = getelementptr inbounds i8, ptr %m1, i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t18)
  %t19 = getelementptr inbounds i8, ptr %m1, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t19)
  call void @"??1T@@QEAA@XZ"(ptr %m1)
  call void @"??1T@@QEAA@XZ"(ptr %m0)
  %t20 = call ptr @"??0T@@QEAA@H@Z"(ptr %m4, i32 5)
  %t21 = call ptr @"??0T@@QEAA@H@Z"(ptr %m5, i32 9)
  call void @"?make@@YA?AUHold@@HAEBUT@@@Z"(ptr sret([12 x i8]) align 4 %m6, i32 1, ptr %m5)
  %t22 = call ptr @"?get@Hold@@QEBAAEBURange@@XZ"(ptr %m6)
  %t23 = call ptr @"?pass@@YAAEBURange@@AEBU1@AEBUT@@@Z"(ptr %t22, ptr %m4)
  %t24 = call ptr @"?begin@Range@@QEBAPEBUT@@XZ"(ptr %t23)
  store ptr %t24, ptr %m7, align 8
  %t25 = call ptr @"?end@Range@@QEBAPEBUT@@XZ"(ptr %t23)
  store ptr %t25, ptr %m8, align 8
  br label %L5
L5:
  %t26 = load ptr, ptr %m7, align 8
  %t27 = load ptr, ptr %m8, align 8
  %t28 = icmp ne ptr %t26, %t27
  br i1 %t28, label %L6, label %L8
L6:
  %t29 = load ptr, ptr %m7, align 8
  store ptr %t29, ptr %v52, align 8
  %t30 = load ptr, ptr %v52, align 8
  %t31 = call i32 @"??BT@@QEBAHXZ"(ptr %t30)
  %t32 = icmp eq i32 %t31, 2
  br i1 %t32, label %L9, label %L10
L9:
  br label %L8
L10:
  %t33 = load i32, ptr %v49, align 4
  %t34 = mul nsw i32 %t33, 10
  %t35 = load ptr, ptr %v52, align 8
  %t36 = call i32 @"??BT@@QEBAHXZ"(ptr %t35)
  %t37 = add nsw i32 %t34, %t36
  store i32 %t37, ptr %v49, align 4
  br label %L7
L7:
  %t38 = load ptr, ptr %m7, align 8
  %t39 = getelementptr inbounds i8, ptr %t38, i64 4
  store ptr %t39, ptr %m7, align 8
  br label %L5
L8:
  %t40 = getelementptr inbounds i8, ptr %m6, i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t40)
  %t41 = getelementptr inbounds i8, ptr %m6, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t41)
  call void @"??1T@@QEAA@XZ"(ptr %m6)
  call void @"??1T@@QEAA@XZ"(ptr %m5)
  call void @"??1T@@QEAA@XZ"(ptr %m4)
  store i32 0, ptr %v53, align 4
  br label %L11
L11:
  %t42 = load i32, ptr %v53, align 4
  %t43 = icmp slt i32 %t42, 3
  br i1 %t43, label %L12, label %L14
L12:
  %t44 = load i32, ptr %v53, align 4
  %t45 = icmp eq i32 %t44, 1
  br i1 %t45, label %L15, label %L16
L15:
  %t46 = call ptr @"??0T@@QEAA@H@Z"(ptr %m9, i32 9)
  store i8 1, ptr %m10, align 1
  call void @"?make@@YA?AUHold@@HAEBUT@@@Z"(ptr sret([12 x i8]) align 4 %m11, i32 1, ptr %m9)
  store i8 1, ptr %m12, align 1
  %t47 = call ptr @"?get@Hold@@QEBAAEBURange@@XZ"(ptr %m11)
  br label %L17
L16:
  %t48 = call ptr @"??0T@@QEAA@H@Z"(ptr %m13, i32 6)
  store i8 1, ptr %m14, align 1
  %t49 = call ptr @"?pass@@YAAEBURange@@AEBU1@AEBUT@@@Z"(ptr %v50, ptr %m13)
  br label %L17
L17:
  %t50 = phi ptr [ %t47, %L15 ], [ %t49, %L16 ]
  %t51 = call ptr @"?begin@Range@@QEBAPEBUT@@XZ"(ptr %t50)
  store ptr %t51, ptr %m15, align 8
  %t52 = call ptr @"?end@Range@@QEBAPEBUT@@XZ"(ptr %t50)
  store ptr %t52, ptr %m16, align 8
  br label %L18
L18:
  %t53 = load ptr, ptr %m15, align 8
  %t54 = load ptr, ptr %m16, align 8
  %t55 = icmp ne ptr %t53, %t54
  br i1 %t55, label %L19, label %L21
L19:
  %t56 = load ptr, ptr %m15, align 8
  %t57 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %v54, ptr %t56)
  %t58 = load i32, ptr %v49, align 4
  %t59 = mul nsw i32 %t58, 10
  %t60 = call i32 @"??BT@@QEBAHXZ"(ptr %v54)
  %t61 = add nsw i32 %t59, %t60
  store i32 %t61, ptr %v49, align 4
  call void @"??1T@@QEAA@XZ"(ptr %v54)
  br label %L20
L20:
  %t62 = load ptr, ptr %m15, align 8
  %t63 = getelementptr inbounds i8, ptr %t62, i64 4
  store ptr %t63, ptr %m15, align 8
  br label %L18
L21:
  %t64 = load i8, ptr %m14, align 1
  %t65 = icmp ne i8 %t64, 0
  br i1 %t65, label %L22, label %L23
L22:
  call void @"??1T@@QEAA@XZ"(ptr %m13)
  store i8 0, ptr %m14, align 1
  br label %L23
L23:
  %t66 = load i8, ptr %m12, align 1
  %t67 = icmp ne i8 %t66, 0
  br i1 %t67, label %L24, label %L25
L24:
  %t68 = getelementptr inbounds i8, ptr %m11, i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t68)
  %t69 = getelementptr inbounds i8, ptr %m11, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t69)
  call void @"??1T@@QEAA@XZ"(ptr %m11)
  store i8 0, ptr %m12, align 1
  br label %L25
L25:
  %t70 = load i8, ptr %m10, align 1
  %t71 = icmp ne i8 %t70, 0
  br i1 %t71, label %L26, label %L27
L26:
  call void @"??1T@@QEAA@XZ"(ptr %m9)
  store i8 0, ptr %m10, align 1
  br label %L27
L27:
  br label %L13
L13:
  %t72 = load i32, ptr %v53, align 4
  %t73 = add nsw i32 %t72, 1
  store i32 %t73, ptr %v53, align 4
  br label %L11
L14:
  %t74 = call ptr @"??0T@@QEAA@H@Z"(ptr %m17, i32 9)
  call void @"?make@@YA?AUHold@@HAEBUT@@@Z"(ptr sret([12 x i8]) align 4 %m18, i32 3, ptr %m17)
  %t75 = call ptr @"?ptr@Hold@@QEBAPEBURange@@XZ"(ptr %m18)
  %t76 = call ptr @"?begin@Range@@QEBAPEBUT@@XZ"(ptr %t75)
  store ptr %t76, ptr %m19, align 8
  %t77 = call ptr @"?end@Range@@QEBAPEBUT@@XZ"(ptr %t75)
  store ptr %t77, ptr %m20, align 8
  br label %L28
L28:
  %t78 = load ptr, ptr %m19, align 8
  %t79 = load ptr, ptr %m20, align 8
  %t80 = icmp ne ptr %t78, %t79
  br i1 %t80, label %L29, label %L31
L29:
  %t81 = load ptr, ptr %m19, align 8
  store ptr %t81, ptr %v55, align 8
  %t82 = load i32, ptr %v49, align 4
  %t83 = mul nsw i32 %t82, 10
  %t84 = load ptr, ptr %v55, align 8
  %t85 = call i32 @"??BT@@QEBAHXZ"(ptr %t84)
  %t86 = add nsw i32 %t83, %t85
  store i32 %t86, ptr %v49, align 4
  br label %L30
L30:
  %t87 = load ptr, ptr %m19, align 8
  %t88 = getelementptr inbounds i8, ptr %t87, i64 4
  store ptr %t88, ptr %m19, align 8
  br label %L28
L31:
  %t89 = getelementptr inbounds i8, ptr %m18, i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t89)
  %t90 = getelementptr inbounds i8, ptr %m18, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t90)
  call void @"??1T@@QEAA@XZ"(ptr %m18)
  call void @"??1T@@QEAA@XZ"(ptr %m17)
  %t91 = call ptr @"??0T@@QEAA@H@Z"(ptr %v56, i32 4)
  %t92 = call ptr @"??0T@@QEAA@H@Z"(ptr %m21, i32 9)
  %t93 = call i32 @"??BT@@QEBAHXZ"(ptr %v56)
  call void @"?make@@YA?AUHold@@HAEBUT@@@Z"(ptr sret([12 x i8]) align 4 %m22, i32 %t93, ptr %m21)
  %t94 = call ptr @"?begin@Range@@QEBAPEBUT@@XZ"(ptr %v50)
  store ptr %t94, ptr %m23, align 8
  %t95 = call ptr @"?end@Range@@QEBAPEBUT@@XZ"(ptr %v50)
  store ptr %t95, ptr %m24, align 8
  br label %L32
L32:
  %t96 = load ptr, ptr %m23, align 8
  %t97 = load ptr, ptr %m24, align 8
  %t98 = icmp ne ptr %t96, %t97
  br i1 %t98, label %L33, label %L35
L33:
  %t99 = load ptr, ptr %m23, align 8
  %t100 = call i32 @"??BT@@QEBAHXZ"(ptr %t99)
  store i32 %t100, ptr %v57, align 4
  %t101 = load i32, ptr %v57, align 4
  %t102 = call i32 @"??BT@@QEBAHXZ"(ptr %v56)
  %t103 = add nsw i32 %t101, %t102
  %t104 = load i32, ptr %v49, align 4
  %t105 = add nsw i32 %t104, %t103
  store i32 %t105, ptr %v49, align 4
  br label %L34
L34:
  %t106 = load ptr, ptr %m23, align 8
  %t107 = getelementptr inbounds i8, ptr %t106, i64 4
  store ptr %t107, ptr %m23, align 8
  br label %L32
L35:
  %t108 = getelementptr inbounds i8, ptr %m22, i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t108)
  %t109 = getelementptr inbounds i8, ptr %m22, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t109)
  call void @"??1T@@QEAA@XZ"(ptr %m22)
  call void @"??1T@@QEAA@XZ"(ptr %m21)
  call void @"??1T@@QEAA@XZ"(ptr %v56)
  %t110 = call ptr @"??0T@@QEAA@H@Z"(ptr %m26, i32 9)
  call void @"?make@@YA?AUHold@@HAEBUT@@@Z"(ptr sret([12 x i8]) align 4 %m27, i32 1, ptr %m26)
  %t111 = getelementptr inbounds i8, ptr %m27, i64 8
  %t112 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %m25, ptr %t111)
  %t113 = getelementptr inbounds i8, ptr %m25, i64 4
  %t114 = call ptr @"??0T@@QEAA@H@Z"(ptr %t113, i32 3)
  %t115 = getelementptr inbounds i8, ptr %m25, i64 8
  %t116 = call ptr @"??0T@@QEAA@H@Z"(ptr %m28, i32 5)
  call void @"?make@@YA?AUHold@@HAEBUT@@@Z"(ptr sret([12 x i8]) align 4 %m29, i32 4, ptr %m28)
  %t117 = getelementptr inbounds i8, ptr %m29, i64 8
  %t118 = call ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %t115, ptr %t117)
  store ptr %m25, ptr %m30, align 8
  %t119 = getelementptr inbounds i8, ptr %m25, i64 12
  store ptr %t119, ptr %m31, align 8
  br label %L36
L36:
  %t120 = load ptr, ptr %m30, align 8
  %t121 = load ptr, ptr %m31, align 8
  %t122 = icmp ne ptr %t120, %t121
  br i1 %t122, label %L37, label %L39
L37:
  %t123 = load ptr, ptr %m30, align 8
  store ptr %t123, ptr %v58, align 8
  %t124 = load i32, ptr %v49, align 4
  %t125 = mul nsw i32 %t124, 10
  %t126 = load ptr, ptr %v58, align 8
  %t127 = call i32 @"??BT@@QEBAHXZ"(ptr %t126)
  %t128 = add nsw i32 %t125, %t127
  store i32 %t128, ptr %v49, align 4
  br label %L38
L38:
  %t129 = load ptr, ptr %m30, align 8
  %t130 = getelementptr inbounds i8, ptr %t129, i64 4
  store ptr %t130, ptr %m30, align 8
  br label %L36
L39:
  call void @"??1T@@QEAA@XZ"(ptr %t115)
  call void @"??1T@@QEAA@XZ"(ptr %t113)
  call void @"??1T@@QEAA@XZ"(ptr %m25)
  %t131 = getelementptr inbounds i8, ptr %m29, i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t131)
  %t132 = getelementptr inbounds i8, ptr %m29, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t132)
  call void @"??1T@@QEAA@XZ"(ptr %m29)
  call void @"??1T@@QEAA@XZ"(ptr %m28)
  %t133 = getelementptr inbounds i8, ptr %m27, i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t133)
  %t134 = getelementptr inbounds i8, ptr %m27, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t134)
  call void @"??1T@@QEAA@XZ"(ptr %m27)
  call void @"??1T@@QEAA@XZ"(ptr %m26)
  %t135 = call ptr @"??0T@@QEAA@H@Z"(ptr %m32, i32 9)
  call void @"?make@@YA?AUHold@@HAEBUT@@@Z"(ptr sret([12 x i8]) align 4 %m33, i32 7, ptr %m32)
  %t136 = call ptr @"?get@Hold@@QEBAAEBURange@@XZ"(ptr %m33)
  %t137 = call ptr @"?begin@Range@@QEBAPEBUT@@XZ"(ptr %t136)
  store ptr %t137, ptr %m34, align 8
  %t138 = call ptr @"?end@Range@@QEBAPEBUT@@XZ"(ptr %t136)
  store ptr %t138, ptr %m35, align 8
  br label %L40
L40:
  %t139 = load ptr, ptr %m34, align 8
  %t140 = load ptr, ptr %m35, align 8
  %t141 = icmp ne ptr %t139, %t140
  br i1 %t141, label %L41, label %L43
L41:
  %t142 = load ptr, ptr %m34, align 8
  store ptr %t142, ptr %v59, align 8
  %t143 = load i32, ptr %v49, align 4
  %t144 = mul nsw i32 %t143, 10
  %t145 = load ptr, ptr %v59, align 8
  %t146 = call i32 @"??BT@@QEBAHXZ"(ptr %t145)
  %t147 = add nsw i32 %t144, %t146
  %t148 = getelementptr inbounds i8, ptr %m33, i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t148)
  %t149 = getelementptr inbounds i8, ptr %m33, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t149)
  call void @"??1T@@QEAA@XZ"(ptr %m33)
  call void @"??1T@@QEAA@XZ"(ptr %m32)
  %t150 = getelementptr inbounds i8, ptr %v50, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t150)
  call void @"??1T@@QEAA@XZ"(ptr %v50)
  ret i32 %t147
L42:
  %t151 = load ptr, ptr %m34, align 8
  %t152 = getelementptr inbounds i8, ptr %t151, i64 4
  store ptr %t152, ptr %m34, align 8
  br label %L40
L43:
  %t153 = getelementptr inbounds i8, ptr %m33, i64 8
  call void @"??1T@@QEAA@XZ"(ptr %t153)
  %t154 = getelementptr inbounds i8, ptr %m33, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t154)
  call void @"??1T@@QEAA@XZ"(ptr %m33)
  call void @"??1T@@QEAA@XZ"(ptr %m32)
  %t155 = getelementptr inbounds i8, ptr %v50, i64 4
  call void @"??1T@@QEAA@XZ"(ptr %t155)
  call void @"??1T@@QEAA@XZ"(ptr %v50)
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v61 = alloca i32, align 4
  %v62 = alloca i64, align 8
  %v63 = alloca i64, align 8
  %t0 = call i32 @"?loops@@YAHXZ"()
  store i32 %t0, ptr %v61, align 4
  store i64 5, ptr %v62, align 8
  store i64 3, ptr %v63, align 8
  %t1 = load i32, ptr %v61, align 4
  %t2 = mul nsw i32 %t1, 31
  %t3 = load i32, ptr @"?h@@3IA", align 4
  %t4 = mul nsw i32 %t3, 7
  %t5 = add nsw i32 %t2, %t4
  %t6 = load i32, ptr @"?n@@3HA", align 4
  %t7 = add nsw i32 %t5, %t6
  %t8 = load i64, ptr %v62, align 8
  %t9 = load i64, ptr %v63, align 8
  %t10 = sub i64 %t8, %t9
  %t11 = trunc i64 %t10 to i32
  %t12 = add nsw i32 %t7, %t11
  %t13 = sext i32 8 to i64
  %t14 = icmp eq i64 8, %t13
  br i1 %t14, label %L1, label %L2
L1:
  br label %L2
L2:
  %t15 = phi i1 [ false, %L0 ], [ true, %L1 ]
  br i1 %t15, label %L3, label %L4
L3:
  br label %L4
L4:
  %t16 = phi i1 [ false, %L2 ], [ true, %L3 ]
  %t17 = zext i1 %t16 to i32
  %t18 = add nsw i32 %t12, %t17
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??0T@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v25 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v25, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v25, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?n@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?n@@3HA", align 4
  %t5 = load i32, ptr @"?h@@3IA", align 4
  %t6 = mul i32 %t5, 31
  %t7 = load ptr, ptr %this.addr, align 8
  %t8 = load i32, ptr %t7, align 4
  %t9 = add i32 %t6, %t8
  store i32 %t9, ptr @"?h@@3IA", align 4
  %t10 = load ptr, ptr %this.addr, align 8
  ret ptr %t10
}

$"??0T@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"?get@Hold@@QEBAAEBURange@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?get@Hold@@QEBAAEBURange@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?begin@Range@@QEBAPEBUT@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?begin@Range@@QEBAPEBUT@@XZ" = comdat any

define linkonce_odr dso_local ptr @"?end@Range@@QEBAPEBUT@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = sext i32 2 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  ret ptr %t3
}

$"?end@Range@@QEBAPEBUT@@XZ" = comdat any

define linkonce_odr dso_local i32 @"??BT@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"??BT@@QEBAHXZ" = comdat any

define linkonce_odr dso_local void @"??1T@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?n@@3HA", align 4
  %t1 = add nsw i32 %t0, -1
  store i32 %t1, ptr @"?n@@3HA", align 4
  %t2 = load i32, ptr @"?h@@3IA", align 4
  %t3 = mul i32 %t2, 31
  %t4 = load ptr, ptr %this.addr, align 8
  %t5 = load i32, ptr %t4, align 4
  %t6 = add i32 %t3, %t5
  %t7 = add i32 %t6, 200
  store i32 %t7, ptr @"?h@@3IA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  store i32 500, ptr %t8, align 4
  br label %L1
L1:
  %t9 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1T@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0T@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v27, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v27, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?n@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?n@@3HA", align 4
  %t6 = load i32, ptr @"?h@@3IA", align 4
  %t7 = mul i32 %t6, 31
  %t8 = load ptr, ptr %this.addr, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = add i32 %t7, %t9
  %t11 = add i32 %t10, 100
  store i32 %t11, ptr @"?h@@3IA", align 4
  %t12 = load ptr, ptr %this.addr, align 8
  ret ptr %t12
}

$"??0T@@QEAA@AEBU0@@Z" = comdat any

define linkonce_odr dso_local ptr @"?ptr@Hold@@QEBAPEBURange@@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  ret ptr %t0
}

$"?ptr@Hold@@QEBAPEBURange@@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

