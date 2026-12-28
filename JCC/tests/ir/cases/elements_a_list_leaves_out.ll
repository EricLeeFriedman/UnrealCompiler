target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

@"?gone@@3HA" = dso_local global i32 0, align 4

define internal void @"global.init.0"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 4 @"?outside@@3PAUValues@@A", i8 0, i64 16, i1 false)
  store double 0x3FF0000000000000, ptr %m1, align 8
  store ptr %m1, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t1, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr @"?outside@@3PAUValues@@A", ptr %m2)
  %t3 = getelementptr inbounds i8, ptr @"?outside@@3PAUValues@@A", i64 4
  store ptr null, ptr %m3, align 8
  %t4 = getelementptr inbounds i8, ptr %m3, i64 8
  store ptr null, ptr %t4, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m4, ptr align 8 %m3, i64 16, i1 false)
  %t5 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %t3, ptr %m4)
  %t6 = getelementptr inbounds i8, ptr %t3, i64 4
  store ptr null, ptr %m5, align 8
  %t7 = getelementptr inbounds i8, ptr %m5, i64 8
  store ptr null, ptr %t7, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m6, ptr align 8 %m5, i64 16, i1 false)
  %t8 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %t6, ptr %m6)
  %t9 = getelementptr inbounds i8, ptr %t3, i64 8
  store ptr null, ptr %m7, align 8
  %t10 = getelementptr inbounds i8, ptr %m7, i64 8
  store ptr null, ptr %t10, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m8, ptr align 8 %m7, i64 16, i1 false)
  %t11 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %t9, ptr %m8)
  %t12 = call i32 @atexit(ptr @"static.end.0")
  ret void
}

@"?outside@@3PAUValues@@A" = dso_local global [16 x i8] zeroinitializer, align 16

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [12 x i8], align 4
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [8 x i8], align 8
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [8 x i8], align 8
  %m12 = alloca [8 x i8], align 8
  %m13 = alloca [16 x i8], align 8
  %m14 = alloca [16 x i8], align 8
  %m15 = alloca [16 x i8], align 8
  %m16 = alloca [16 x i8], align 8
  %m17 = alloca [16 x i8], align 8
  %m18 = alloca [16 x i8], align 8
  %m19 = alloca [8 x i8], align 8
  %m20 = alloca [8 x i8], align 8
  %m21 = alloca [16 x i8], align 8
  %m22 = alloca [8 x i8], align 8
  %m23 = alloca [16 x i8], align 8
  %m24 = alloca [8 x i8], align 8
  %m25 = alloca [16 x i8], align 8
  %m26 = alloca [16 x i8], align 8
  %m27 = alloca [8 x i8], align 8
  %m28 = alloca [8 x i8], align 8
  %m29 = alloca [8 x i8], align 8
  %m30 = alloca [16 x i8], align 8
  %m31 = alloca [16 x i8], align 8
  %m32 = alloca [8 x i8], align 8
  %m33 = alloca [16 x i8], align 8
  %m34 = alloca [16 x i8], align 8
  %m35 = alloca [8 x i8], align 8
  %m36 = alloca [8 x i8], align 8
  %m37 = alloca [16 x i8], align 8
  %m38 = alloca [16 x i8], align 8
  %m39 = alloca [16 x i8], align 8
  %m40 = alloca [16 x i8], align 8
  %m41 = alloca [16 x i8], align 8
  %m42 = alloca [16 x i8], align 8
  %m43 = alloca [8 x i8], align 8
  %m44 = alloca [16 x i8], align 8
  %m45 = alloca [16 x i8], align 8
  %m46 = alloca [8 x i8], align 8
  %m47 = alloca [8 x i8], align 8
  %m48 = alloca [8 x i8], align 8
  %v65 = alloca [4 x i8], align 4
  %v66 = alloca [70 x [4 x i8]], align 4
  %v67 = alloca i32, align 4
  %v68 = alloca [16 x i8], align 4
  %v69 = alloca [8 x i8], align 4
  %v70 = alloca i32, align 4
  %v71 = alloca ptr, align 8
  %v72 = alloca [8 x i8], align 4
  %v73 = alloca [8 x i8], align 4
  %v74 = alloca [2 x [2 x [4 x i8]]], align 4
  %v75 = alloca [24 x i8], align 8
  store double 0x4014000000000000, ptr %m1, align 8
  store ptr %m1, ptr %m0, align 8
  %t0 = getelementptr inbounds i8, ptr %m0, i64 8
  %t1 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr %t1, ptr %t0, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m2, ptr align 8 %m0, i64 16, i1 false)
  %t2 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %v65, ptr %m2)
  store i32 0, ptr @"?made@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m3, i8 0, i64 12, i1 false)
  %t3 = call ptr @"??0Values@@QEAA@AEBU0@@Z"(ptr %m3, ptr %v65)
  %t4 = getelementptr inbounds i8, ptr %m3, i64 4
  store ptr null, ptr %m4, align 8
  %t5 = getelementptr inbounds i8, ptr %m4, i64 8
  store ptr null, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m5, ptr align 8 %m4, i64 16, i1 false)
  %t6 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %t4, ptr %m5)
  %t7 = getelementptr inbounds i8, ptr %t4, i64 4
  store ptr null, ptr %m6, align 8
  %t8 = getelementptr inbounds i8, ptr %m6, i64 8
  store ptr null, ptr %t8, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m7, ptr align 8 %m6, i64 16, i1 false)
  %t9 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %t7, ptr %m7)
  %t10 = call i32 @"?sum_of@@YAHAEAY02$$CBUValues@@@Z"(ptr %m3)
  %t11 = mul nsw i32 105, 10000
  %t12 = mul nsw i32 100, 100
  %t13 = add nsw i32 %t11, %t12
  %t14 = add nsw i32 %t13, 100
  %t15 = icmp ne i32 %t10, %t14
  br i1 %t15, label %L2, label %L1
L1:
  %t16 = load i32, ptr @"?made@@3HA", align 4
  %t17 = icmp ne i32 %t16, 2
  br label %L2
L2:
  %t18 = phi i1 [ true, %L0 ], [ %t17, %L1 ]
  %t19 = getelementptr inbounds i8, ptr %m3, i64 8
  call void @"??1Values@@QEAA@XZ"(ptr %t19)
  %t20 = getelementptr inbounds i8, ptr %m3, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t20)
  call void @"??1Values@@QEAA@XZ"(ptr %m3)
  br i1 %t18, label %L3, label %L4
L3:
  call void @"??1Values@@QEAA@XZ"(ptr %v65)
  ret i32 1
L4:
  store i32 0, ptr @"?made@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v66, i8 0, i64 280, i1 false)
  %t21 = call ptr @"??0Values@@QEAA@AEBU0@@Z"(ptr %v66, ptr %v65)
  %t22 = getelementptr inbounds i8, ptr %v66, i64 4
  %t23 = call ptr @"??0Values@@QEAA@AEBU0@@Z"(ptr %t22, ptr %v65)
  %t24 = getelementptr inbounds i8, ptr %v66, i64 8
  store i64 0, ptr %m8, align 8
  br label %L5
L5:
  %t25 = load i64, ptr %m8, align 8
  %t26 = icmp ult i64 %t25, 68
  br i1 %t26, label %L6, label %L7
L6:
  %t27 = getelementptr inbounds [4 x i8], ptr %t24, i64 %t25
  store ptr null, ptr %m9, align 8
  %t28 = getelementptr inbounds i8, ptr %m9, i64 8
  store ptr null, ptr %t28, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m10, ptr align 8 %m9, i64 16, i1 false)
  %t29 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %t27, ptr %m10)
  %t30 = add i64 %t25, 1
  store i64 %t30, ptr %m8, align 8
  br label %L5
L7:
  %t31 = load i32, ptr @"?made@@3HA", align 4
  %t32 = icmp ne i32 %t31, 68
  br i1 %t32, label %L8, label %L9
L8:
  store i64 70, ptr %m11, align 8
  br label %L10
L10:
  %t33 = load i64, ptr %m11, align 8
  %t34 = icmp ne i64 %t33, 0
  br i1 %t34, label %L11, label %L12
L11:
  %t35 = sub i64 %t33, 1
  store i64 %t35, ptr %m11, align 8
  %t36 = mul i64 %t35, 4
  %t37 = getelementptr inbounds i8, ptr %v66, i64 %t36
  call void @"??1Values@@QEAA@XZ"(ptr %t37)
  br label %L10
L12:
  call void @"??1Values@@QEAA@XZ"(ptr %v65)
  ret i32 2
L9:
  store i32 2, ptr %v67, align 4
  br label %L13
L13:
  %t38 = load i32, ptr %v67, align 4
  %t39 = icmp slt i32 %t38, 70
  br i1 %t39, label %L14, label %L16
L14:
  %t40 = load i32, ptr %v67, align 4
  %t41 = sext i32 %t40 to i64
  %t42 = mul i64 %t41, 4
  %t43 = getelementptr inbounds i8, ptr %v66, i64 %t42
  %t44 = load i32, ptr %t43, align 4
  %t45 = icmp ne i32 %t44, 100
  br i1 %t45, label %L17, label %L18
L17:
  store i64 70, ptr %m12, align 8
  br label %L19
L19:
  %t46 = load i64, ptr %m12, align 8
  %t47 = icmp ne i64 %t46, 0
  br i1 %t47, label %L20, label %L21
L20:
  %t48 = sub i64 %t46, 1
  store i64 %t48, ptr %m12, align 8
  %t49 = mul i64 %t48, 4
  %t50 = getelementptr inbounds i8, ptr %v66, i64 %t49
  call void @"??1Values@@QEAA@XZ"(ptr %t50)
  br label %L19
L21:
  call void @"??1Values@@QEAA@XZ"(ptr %v65)
  ret i32 3
L18:
  br label %L15
L15:
  %t51 = load i32, ptr %v67, align 4
  %t52 = add nsw i32 %t51, 1
  store i32 %t52, ptr %v67, align 4
  br label %L13
L16:
  store i32 0, ptr @"?made@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 12, i1 false)
  %t53 = call ptr @"??0Values@@QEAA@AEBU0@@Z"(ptr %v68, ptr %v65)
  %t54 = getelementptr inbounds i8, ptr %v68, i64 4
  store ptr null, ptr %m13, align 8
  %t55 = getelementptr inbounds i8, ptr %m13, i64 8
  store ptr null, ptr %t55, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m14, ptr align 8 %m13, i64 16, i1 false)
  %t56 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %t54, ptr %m14)
  %t57 = getelementptr inbounds i8, ptr %t54, i64 4
  store ptr null, ptr %m15, align 8
  %t58 = getelementptr inbounds i8, ptr %m15, i64 8
  store ptr null, ptr %t58, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m16, ptr align 8 %m15, i64 16, i1 false)
  %t59 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %t57, ptr %m16)
  %t60 = getelementptr inbounds i8, ptr %v68, i64 12
  store ptr null, ptr %m17, align 8
  %t61 = getelementptr inbounds i8, ptr %m17, i64 8
  store ptr null, ptr %t61, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m18, ptr align 8 %m17, i64 16, i1 false)
  %t62 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %t60, ptr %m18)
  %t63 = load i32, ptr @"?made@@3HA", align 4
  %t64 = icmp ne i32 %t63, 3
  br i1 %t64, label %L23, label %L22
L22:
  %t65 = sext i32 1 to i64
  %t66 = mul i64 %t65, 4
  %t67 = getelementptr inbounds i8, ptr %v68, i64 %t66
  %t68 = load i32, ptr %t67, align 4
  %t69 = icmp ne i32 %t68, 100
  br label %L23
L23:
  %t70 = phi i1 [ true, %L16 ], [ %t69, %L22 ]
  br i1 %t70, label %L25, label %L24
L24:
  %t71 = getelementptr inbounds i8, ptr %v68, i64 12
  %t72 = load i32, ptr %t71, align 4
  %t73 = icmp ne i32 %t72, 100
  br label %L25
L25:
  %t74 = phi i1 [ true, %L23 ], [ %t73, %L24 ]
  br i1 %t74, label %L26, label %L27
L26:
  %t75 = getelementptr inbounds i8, ptr %v68, i64 12
  call void @"??1Values@@QEAA@XZ"(ptr %t75)
  %t76 = getelementptr inbounds i8, ptr %v68, i64 8
  call void @"??1Values@@QEAA@XZ"(ptr %t76)
  %t77 = getelementptr inbounds i8, ptr %v68, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t77)
  call void @"??1Values@@QEAA@XZ"(ptr %v68)
  store i64 70, ptr %m19, align 8
  br label %L28
L28:
  %t78 = load i64, ptr %m19, align 8
  %t79 = icmp ne i64 %t78, 0
  br i1 %t79, label %L29, label %L30
L29:
  %t80 = sub i64 %t78, 1
  store i64 %t80, ptr %m19, align 8
  %t81 = mul i64 %t80, 4
  %t82 = getelementptr inbounds i8, ptr %v66, i64 %t81
  call void @"??1Values@@QEAA@XZ"(ptr %t82)
  br label %L28
L30:
  call void @"??1Values@@QEAA@XZ"(ptr %v65)
  ret i32 4
L27:
  store i32 0, ptr @"?made@@3HA", align 4
  %t83 = call ptr @"??0Class@@QEAA@AEBUValues@@@Z"(ptr %v69, ptr %v65)
  %t84 = load i32, ptr @"?made@@3HA", align 4
  %t85 = icmp ne i32 %t84, 1
  br i1 %t85, label %L32, label %L31
L31:
  %t86 = sext i32 0 to i64
  %t87 = mul i64 %t86, 4
  %t88 = getelementptr inbounds i8, ptr %v69, i64 %t87
  %t89 = load i32, ptr %t88, align 4
  %t90 = icmp ne i32 %t89, 105
  br label %L32
L32:
  %t91 = phi i1 [ true, %L27 ], [ %t90, %L31 ]
  br i1 %t91, label %L34, label %L33
L33:
  %t92 = sext i32 1 to i64
  %t93 = mul i64 %t92, 4
  %t94 = getelementptr inbounds i8, ptr %v69, i64 %t93
  %t95 = load i32, ptr %t94, align 4
  %t96 = icmp ne i32 %t95, 100
  br label %L34
L34:
  %t97 = phi i1 [ true, %L32 ], [ %t96, %L33 ]
  br i1 %t97, label %L35, label %L36
L35:
  %t98 = getelementptr inbounds i8, ptr %v69, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t98)
  call void @"??1Values@@QEAA@XZ"(ptr %v69)
  %t99 = getelementptr inbounds i8, ptr %v68, i64 12
  call void @"??1Values@@QEAA@XZ"(ptr %t99)
  %t100 = getelementptr inbounds i8, ptr %v68, i64 8
  call void @"??1Values@@QEAA@XZ"(ptr %t100)
  %t101 = getelementptr inbounds i8, ptr %v68, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t101)
  call void @"??1Values@@QEAA@XZ"(ptr %v68)
  store i64 70, ptr %m20, align 8
  br label %L37
L37:
  %t102 = load i64, ptr %m20, align 8
  %t103 = icmp ne i64 %t102, 0
  br i1 %t103, label %L38, label %L39
L38:
  %t104 = sub i64 %t102, 1
  store i64 %t104, ptr %m20, align 8
  %t105 = mul i64 %t104, 4
  %t106 = getelementptr inbounds i8, ptr %v66, i64 %t105
  call void @"??1Values@@QEAA@XZ"(ptr %t106)
  br label %L37
L39:
  call void @"??1Values@@QEAA@XZ"(ptr %v65)
  ret i32 5
L36:
  store i32 0, ptr @"?made@@3HA", align 4
  store i32 5, ptr %v70, align 4
  %t107 = load i32, ptr %v70, align 4
  %t108 = zext i32 %t107 to i64
  %t109 = mul i64 %t108, 4
  %t110 = add i64 %t109, 8
  %t111 = icmp ugt i64 %t108, 4611686018427387901
  %t112 = select i1 %t111, i64 -1, i64 %t110
  %t113 = icmp ult i64 %t108, 2
  %t114 = select i1 %t113, i64 -1, i64 %t112
  %t115 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t114)
  %t116 = getelementptr inbounds i8, ptr %t115, i64 8
  store i64 %t108, ptr %t115, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t116, i8 0, i64 8, i1 false)
  %t117 = call ptr @"??0Values@@QEAA@AEBU0@@Z"(ptr %t116, ptr %v65)
  %t118 = getelementptr inbounds i8, ptr %t116, i64 4
  store double 0x401C000000000000, ptr %m22, align 8
  store ptr %m22, ptr %m21, align 8
  %t119 = getelementptr inbounds i8, ptr %m21, i64 8
  %t120 = getelementptr inbounds i8, ptr %m22, i64 8
  store ptr %t120, ptr %t119, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m23, ptr align 8 %m21, i64 16, i1 false)
  %t121 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %t118, ptr %m23)
  store i64 2, ptr %m24, align 8
  br label %L40
L40:
  %t122 = load i64, ptr %m24, align 8
  %t123 = icmp ult i64 %t122, %t108
  br i1 %t123, label %L41, label %L42
L41:
  %t124 = getelementptr inbounds [4 x i8], ptr %t116, i64 %t122
  call void @llvm.memset.p0.i64(ptr align 1 %t124, i8 0, i64 4, i1 false)
  store ptr null, ptr %m25, align 8
  %t125 = getelementptr inbounds i8, ptr %m25, i64 8
  store ptr null, ptr %t125, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m26, ptr align 8 %m25, i64 16, i1 false)
  %t126 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %t124, ptr %m26)
  %t127 = add i64 %t122, 1
  store i64 %t127, ptr %m24, align 8
  br label %L40
L42:
  store ptr %t116, ptr %v71, align 8
  %t128 = load i32, ptr @"?made@@3HA", align 4
  %t129 = icmp ne i32 %t128, 4
  br i1 %t129, label %L44, label %L43
L43:
  %t130 = load ptr, ptr %v71, align 8
  %t131 = sext i32 1 to i64
  %t132 = mul i64 %t131, 4
  %t133 = getelementptr inbounds i8, ptr %t130, i64 %t132
  %t134 = load i32, ptr %t133, align 4
  %t135 = icmp ne i32 %t134, 107
  br label %L44
L44:
  %t136 = phi i1 [ true, %L42 ], [ %t135, %L43 ]
  br i1 %t136, label %L46, label %L45
L45:
  %t137 = load ptr, ptr %v71, align 8
  %t138 = sext i32 4 to i64
  %t139 = mul i64 %t138, 4
  %t140 = getelementptr inbounds i8, ptr %t137, i64 %t139
  %t141 = load i32, ptr %t140, align 4
  %t142 = icmp ne i32 %t141, 100
  br label %L46
L46:
  %t143 = phi i1 [ true, %L44 ], [ %t142, %L45 ]
  br i1 %t143, label %L47, label %L48
L47:
  %t144 = getelementptr inbounds i8, ptr %v69, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t144)
  call void @"??1Values@@QEAA@XZ"(ptr %v69)
  %t145 = getelementptr inbounds i8, ptr %v68, i64 12
  call void @"??1Values@@QEAA@XZ"(ptr %t145)
  %t146 = getelementptr inbounds i8, ptr %v68, i64 8
  call void @"??1Values@@QEAA@XZ"(ptr %t146)
  %t147 = getelementptr inbounds i8, ptr %v68, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t147)
  call void @"??1Values@@QEAA@XZ"(ptr %v68)
  store i64 70, ptr %m27, align 8
  br label %L49
L49:
  %t148 = load i64, ptr %m27, align 8
  %t149 = icmp ne i64 %t148, 0
  br i1 %t149, label %L50, label %L51
L50:
  %t150 = sub i64 %t148, 1
  store i64 %t150, ptr %m27, align 8
  %t151 = mul i64 %t150, 4
  %t152 = getelementptr inbounds i8, ptr %v66, i64 %t151
  call void @"??1Values@@QEAA@XZ"(ptr %t152)
  br label %L49
L51:
  call void @"??1Values@@QEAA@XZ"(ptr %v65)
  ret i32 6
L48:
  store i32 0, ptr @"?gone@@3HA", align 4
  %t153 = load ptr, ptr %v71, align 8
  %t154 = icmp ne ptr %t153, null
  br i1 %t154, label %L52, label %L53
L52:
  %t155 = getelementptr inbounds i8, ptr %t153, i64 -8
  %t156 = load i64, ptr %t155, align 8
  store i64 %t156, ptr %m28, align 8
  br label %L54
L54:
  %t157 = load i64, ptr %m28, align 8
  %t158 = icmp ne i64 %t157, 0
  br i1 %t158, label %L55, label %L56
L55:
  %t159 = sub i64 %t157, 1
  store i64 %t159, ptr %m28, align 8
  %t160 = getelementptr inbounds [4 x i8], ptr %t153, i64 %t159
  call void @"??1Values@@QEAA@XZ"(ptr %t160)
  br label %L54
L56:
  %t161 = mul i64 %t156, 4
  %t162 = add i64 %t161, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t155, i64 %t162)
  br label %L53
L53:
  %t163 = load i32, ptr @"?gone@@3HA", align 4
  %t164 = icmp ne i32 %t163, 5
  br i1 %t164, label %L57, label %L58
L57:
  %t165 = getelementptr inbounds i8, ptr %v69, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t165)
  call void @"??1Values@@QEAA@XZ"(ptr %v69)
  %t166 = getelementptr inbounds i8, ptr %v68, i64 12
  call void @"??1Values@@QEAA@XZ"(ptr %t166)
  %t167 = getelementptr inbounds i8, ptr %v68, i64 8
  call void @"??1Values@@QEAA@XZ"(ptr %t167)
  %t168 = getelementptr inbounds i8, ptr %v68, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t168)
  call void @"??1Values@@QEAA@XZ"(ptr %v68)
  store i64 70, ptr %m29, align 8
  br label %L59
L59:
  %t169 = load i64, ptr %m29, align 8
  %t170 = icmp ne i64 %t169, 0
  br i1 %t170, label %L60, label %L61
L60:
  %t171 = sub i64 %t169, 1
  store i64 %t171, ptr %m29, align 8
  %t172 = mul i64 %t171, 4
  %t173 = getelementptr inbounds i8, ptr %v66, i64 %t172
  call void @"??1Values@@QEAA@XZ"(ptr %t173)
  br label %L59
L61:
  call void @"??1Values@@QEAA@XZ"(ptr %v65)
  ret i32 7
L58:
  store i32 0, ptr @"?made@@3HA", align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v72, i8 0, i64 8, i1 false)
  store ptr null, ptr %m30, align 8
  %t174 = getelementptr inbounds i8, ptr %m30, i64 8
  store ptr null, ptr %t174, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m31, ptr align 8 %m30, i64 16, i1 false)
  %t175 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %v72, ptr %m31)
  %t176 = load i32, ptr @"?made@@3HA", align 4
  %t177 = icmp ne i32 %t176, 1
  br i1 %t177, label %L63, label %L62
L62:
  %t178 = load i32, ptr %v72, align 4
  %t179 = icmp ne i32 %t178, 100
  br label %L63
L63:
  %t180 = phi i1 [ true, %L58 ], [ %t179, %L62 ]
  br i1 %t180, label %L65, label %L64
L64:
  %t181 = getelementptr inbounds i8, ptr %v72, i64 4
  %t182 = load i32, ptr %t181, align 4
  %t183 = icmp ne i32 %t182, 0
  br label %L65
L65:
  %t184 = phi i1 [ true, %L63 ], [ %t183, %L64 ]
  br i1 %t184, label %L66, label %L67
L66:
  call void @"??1Values@@QEAA@XZ"(ptr %v72)
  %t185 = getelementptr inbounds i8, ptr %v69, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t185)
  call void @"??1Values@@QEAA@XZ"(ptr %v69)
  %t186 = getelementptr inbounds i8, ptr %v68, i64 12
  call void @"??1Values@@QEAA@XZ"(ptr %t186)
  %t187 = getelementptr inbounds i8, ptr %v68, i64 8
  call void @"??1Values@@QEAA@XZ"(ptr %t187)
  %t188 = getelementptr inbounds i8, ptr %v68, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t188)
  call void @"??1Values@@QEAA@XZ"(ptr %v68)
  store i64 70, ptr %m32, align 8
  br label %L68
L68:
  %t189 = load i64, ptr %m32, align 8
  %t190 = icmp ne i64 %t189, 0
  br i1 %t190, label %L69, label %L70
L69:
  %t191 = sub i64 %t189, 1
  store i64 %t191, ptr %m32, align 8
  %t192 = mul i64 %t191, 4
  %t193 = getelementptr inbounds i8, ptr %v66, i64 %t192
  call void @"??1Values@@QEAA@XZ"(ptr %t193)
  br label %L68
L70:
  call void @"??1Values@@QEAA@XZ"(ptr %v65)
  ret i32 8
L67:
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 8, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v73, i8 0, i64 8, i1 false)
  %t194 = call ptr @"??0Values@@QEAA@AEBU0@@Z"(ptr %v73, ptr %v65)
  %t195 = getelementptr inbounds i8, ptr %v73, i64 4
  store ptr null, ptr %m33, align 8
  %t196 = getelementptr inbounds i8, ptr %m33, i64 8
  store ptr null, ptr %t196, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m34, ptr align 8 %m33, i64 16, i1 false)
  %t197 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %t195, ptr %m34)
  %t198 = sext i32 1 to i64
  %t199 = mul i64 %t198, 4
  %t200 = getelementptr inbounds i8, ptr %v73, i64 %t199
  %t201 = load i32, ptr %t200, align 4
  %t202 = icmp ne i32 %t201, 100
  br i1 %t202, label %L71, label %L72
L71:
  %t203 = getelementptr inbounds i8, ptr %v73, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t203)
  call void @"??1Values@@QEAA@XZ"(ptr %v73)
  call void @"??1Values@@QEAA@XZ"(ptr %v72)
  %t204 = getelementptr inbounds i8, ptr %v69, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t204)
  call void @"??1Values@@QEAA@XZ"(ptr %v69)
  %t205 = getelementptr inbounds i8, ptr %v68, i64 12
  call void @"??1Values@@QEAA@XZ"(ptr %t205)
  %t206 = getelementptr inbounds i8, ptr %v68, i64 8
  call void @"??1Values@@QEAA@XZ"(ptr %t206)
  %t207 = getelementptr inbounds i8, ptr %v68, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t207)
  call void @"??1Values@@QEAA@XZ"(ptr %v68)
  store i64 70, ptr %m35, align 8
  br label %L73
L73:
  %t208 = load i64, ptr %m35, align 8
  %t209 = icmp ne i64 %t208, 0
  br i1 %t209, label %L74, label %L75
L74:
  %t210 = sub i64 %t208, 1
  store i64 %t210, ptr %m35, align 8
  %t211 = mul i64 %t210, 4
  %t212 = getelementptr inbounds i8, ptr %v66, i64 %t211
  call void @"??1Values@@QEAA@XZ"(ptr %t212)
  br label %L73
L75:
  call void @"??1Values@@QEAA@XZ"(ptr %v65)
  ret i32 9
L72:
  %t213 = sext i32 0 to i64
  %t214 = mul i64 %t213, 4
  %t215 = getelementptr inbounds i8, ptr @"?outside@@3PAUValues@@A", i64 %t214
  %t216 = load i32, ptr %t215, align 4
  %t217 = icmp ne i32 %t216, 101
  br i1 %t217, label %L77, label %L76
L76:
  %t218 = sext i32 3 to i64
  %t219 = mul i64 %t218, 4
  %t220 = getelementptr inbounds i8, ptr @"?outside@@3PAUValues@@A", i64 %t219
  %t221 = load i32, ptr %t220, align 4
  %t222 = icmp ne i32 %t221, 100
  br label %L77
L77:
  %t223 = phi i1 [ true, %L72 ], [ %t222, %L76 ]
  br i1 %t223, label %L78, label %L79
L78:
  %t224 = getelementptr inbounds i8, ptr %v73, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t224)
  call void @"??1Values@@QEAA@XZ"(ptr %v73)
  call void @"??1Values@@QEAA@XZ"(ptr %v72)
  %t225 = getelementptr inbounds i8, ptr %v69, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t225)
  call void @"??1Values@@QEAA@XZ"(ptr %v69)
  %t226 = getelementptr inbounds i8, ptr %v68, i64 12
  call void @"??1Values@@QEAA@XZ"(ptr %t226)
  %t227 = getelementptr inbounds i8, ptr %v68, i64 8
  call void @"??1Values@@QEAA@XZ"(ptr %t227)
  %t228 = getelementptr inbounds i8, ptr %v68, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t228)
  call void @"??1Values@@QEAA@XZ"(ptr %v68)
  store i64 70, ptr %m36, align 8
  br label %L80
L80:
  %t229 = load i64, ptr %m36, align 8
  %t230 = icmp ne i64 %t229, 0
  br i1 %t230, label %L81, label %L82
L81:
  %t231 = sub i64 %t229, 1
  store i64 %t231, ptr %m36, align 8
  %t232 = mul i64 %t231, 4
  %t233 = getelementptr inbounds i8, ptr %v66, i64 %t232
  call void @"??1Values@@QEAA@XZ"(ptr %t233)
  br label %L80
L82:
  call void @"??1Values@@QEAA@XZ"(ptr %v65)
  ret i32 10
L79:
  call void @llvm.memset.p0.i64(ptr align 4 %v74, i8 0, i64 16, i1 false)
  call void @llvm.memset.p0.i64(ptr align 4 %v74, i8 0, i64 8, i1 false)
  %t234 = call ptr @"??0Values@@QEAA@AEBU0@@Z"(ptr %v74, ptr %v65)
  %t235 = getelementptr inbounds i8, ptr %v74, i64 4
  store ptr null, ptr %m37, align 8
  %t236 = getelementptr inbounds i8, ptr %m37, i64 8
  store ptr null, ptr %t236, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m38, ptr align 8 %m37, i64 16, i1 false)
  %t237 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %t235, ptr %m38)
  %t238 = getelementptr inbounds i8, ptr %v74, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t238, i8 0, i64 8, i1 false)
  store ptr null, ptr %m39, align 8
  %t239 = getelementptr inbounds i8, ptr %m39, i64 8
  store ptr null, ptr %t239, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m40, ptr align 8 %m39, i64 16, i1 false)
  %t240 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %t238, ptr %m40)
  %t241 = getelementptr inbounds i8, ptr %t238, i64 4
  store ptr null, ptr %m41, align 8
  %t242 = getelementptr inbounds i8, ptr %m41, i64 8
  store ptr null, ptr %t242, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m42, ptr align 8 %m41, i64 16, i1 false)
  %t243 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %t241, ptr %m42)
  %t244 = sext i32 0 to i64
  %t245 = mul i64 %t244, 8
  %t246 = getelementptr inbounds i8, ptr %v74, i64 %t245
  %t247 = sext i32 1 to i64
  %t248 = mul i64 %t247, 4
  %t249 = getelementptr inbounds i8, ptr %t246, i64 %t248
  %t250 = load i32, ptr %t249, align 4
  %t251 = icmp ne i32 %t250, 100
  br i1 %t251, label %L84, label %L83
L83:
  %t252 = sext i32 1 to i64
  %t253 = mul i64 %t252, 8
  %t254 = getelementptr inbounds i8, ptr %v74, i64 %t253
  %t255 = sext i32 1 to i64
  %t256 = mul i64 %t255, 4
  %t257 = getelementptr inbounds i8, ptr %t254, i64 %t256
  %t258 = load i32, ptr %t257, align 4
  %t259 = icmp ne i32 %t258, 100
  br label %L84
L84:
  %t260 = phi i1 [ true, %L79 ], [ %t259, %L83 ]
  br i1 %t260, label %L85, label %L86
L85:
  %t261 = getelementptr inbounds i8, ptr %v74, i64 8
  %t262 = getelementptr inbounds i8, ptr %t261, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t262)
  call void @"??1Values@@QEAA@XZ"(ptr %t261)
  %t263 = getelementptr inbounds i8, ptr %v74, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t263)
  call void @"??1Values@@QEAA@XZ"(ptr %v74)
  %t264 = getelementptr inbounds i8, ptr %v73, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t264)
  call void @"??1Values@@QEAA@XZ"(ptr %v73)
  call void @"??1Values@@QEAA@XZ"(ptr %v72)
  %t265 = getelementptr inbounds i8, ptr %v69, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t265)
  call void @"??1Values@@QEAA@XZ"(ptr %v69)
  %t266 = getelementptr inbounds i8, ptr %v68, i64 12
  call void @"??1Values@@QEAA@XZ"(ptr %t266)
  %t267 = getelementptr inbounds i8, ptr %v68, i64 8
  call void @"??1Values@@QEAA@XZ"(ptr %t267)
  %t268 = getelementptr inbounds i8, ptr %v68, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t268)
  call void @"??1Values@@QEAA@XZ"(ptr %v68)
  store i64 70, ptr %m43, align 8
  br label %L87
L87:
  %t269 = load i64, ptr %m43, align 8
  %t270 = icmp ne i64 %t269, 0
  br i1 %t270, label %L88, label %L89
L88:
  %t271 = sub i64 %t269, 1
  store i64 %t271, ptr %m43, align 8
  %t272 = mul i64 %t271, 4
  %t273 = getelementptr inbounds i8, ptr %v66, i64 %t272
  call void @"??1Values@@QEAA@XZ"(ptr %t273)
  br label %L87
L89:
  call void @"??1Values@@QEAA@XZ"(ptr %v65)
  ret i32 11
L86:
  call void @llvm.memset.p0.i64(ptr align 8 %m44, i8 0, i64 16, i1 false)
  %t274 = load i32, ptr %v70, align 4
  store i32 %t274, ptr %m44, align 4
  %t275 = call i32 @"?number@@YAHAEBUNumber@@@Z"(ptr %m44)
  %t276 = icmp ne i32 %t275, 5
  br i1 %t276, label %L91, label %L90
L90:
  call void @llvm.memset.p0.i64(ptr align 8 %m45, i8 0, i64 16, i1 false)
  store i32 zeroinitializer, ptr %m45, align 4
  %t277 = call i32 @"?number@@YAHAEBUNumber@@@Z"(ptr %m45)
  %t278 = icmp ne i32 %t277, 0
  br label %L91
L91:
  %t279 = phi i1 [ true, %L86 ], [ %t278, %L90 ]
  br i1 %t279, label %L92, label %L93
L92:
  %t280 = getelementptr inbounds i8, ptr %v74, i64 8
  %t281 = getelementptr inbounds i8, ptr %t280, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t281)
  call void @"??1Values@@QEAA@XZ"(ptr %t280)
  %t282 = getelementptr inbounds i8, ptr %v74, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t282)
  call void @"??1Values@@QEAA@XZ"(ptr %v74)
  %t283 = getelementptr inbounds i8, ptr %v73, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t283)
  call void @"??1Values@@QEAA@XZ"(ptr %v73)
  call void @"??1Values@@QEAA@XZ"(ptr %v72)
  %t284 = getelementptr inbounds i8, ptr %v69, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t284)
  call void @"??1Values@@QEAA@XZ"(ptr %v69)
  %t285 = getelementptr inbounds i8, ptr %v68, i64 12
  call void @"??1Values@@QEAA@XZ"(ptr %t285)
  %t286 = getelementptr inbounds i8, ptr %v68, i64 8
  call void @"??1Values@@QEAA@XZ"(ptr %t286)
  %t287 = getelementptr inbounds i8, ptr %v68, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t287)
  call void @"??1Values@@QEAA@XZ"(ptr %v68)
  store i64 70, ptr %m46, align 8
  br label %L94
L94:
  %t288 = load i64, ptr %m46, align 8
  %t289 = icmp ne i64 %t288, 0
  br i1 %t289, label %L95, label %L96
L95:
  %t290 = sub i64 %t288, 1
  store i64 %t290, ptr %m46, align 8
  %t291 = mul i64 %t290, 4
  %t292 = getelementptr inbounds i8, ptr %v66, i64 %t291
  call void @"??1Values@@QEAA@XZ"(ptr %t292)
  br label %L94
L96:
  call void @"??1Values@@QEAA@XZ"(ptr %v65)
  ret i32 12
L93:
  call void @llvm.memset.p0.i64(ptr align 8 %v75, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v75, i8 0, i64 16, i1 false)
  %t293 = load i32, ptr %v70, align 4
  store i32 %t293, ptr %v75, align 4
  %t294 = getelementptr inbounds i8, ptr %v75, i64 8
  store ptr %v70, ptr %t294, align 8
  %t295 = getelementptr inbounds i8, ptr %v75, i64 16
  %t296 = load i32, ptr %v70, align 4
  store i32 %t296, ptr %t295, align 4
  %t297 = call i32 @"?number@@YAHAEBUNumber@@@Z"(ptr %v75)
  %t298 = icmp ne i32 %t297, 10
  br i1 %t298, label %L98, label %L97
L97:
  %t299 = getelementptr inbounds i8, ptr %v75, i64 16
  %t300 = load i32, ptr %t299, align 4
  %t301 = icmp ne i32 %t300, 5
  br label %L98
L98:
  %t302 = phi i1 [ true, %L93 ], [ %t301, %L97 ]
  br i1 %t302, label %L99, label %L100
L99:
  %t303 = getelementptr inbounds i8, ptr %v74, i64 8
  %t304 = getelementptr inbounds i8, ptr %t303, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t304)
  call void @"??1Values@@QEAA@XZ"(ptr %t303)
  %t305 = getelementptr inbounds i8, ptr %v74, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t305)
  call void @"??1Values@@QEAA@XZ"(ptr %v74)
  %t306 = getelementptr inbounds i8, ptr %v73, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t306)
  call void @"??1Values@@QEAA@XZ"(ptr %v73)
  call void @"??1Values@@QEAA@XZ"(ptr %v72)
  %t307 = getelementptr inbounds i8, ptr %v69, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t307)
  call void @"??1Values@@QEAA@XZ"(ptr %v69)
  %t308 = getelementptr inbounds i8, ptr %v68, i64 12
  call void @"??1Values@@QEAA@XZ"(ptr %t308)
  %t309 = getelementptr inbounds i8, ptr %v68, i64 8
  call void @"??1Values@@QEAA@XZ"(ptr %t309)
  %t310 = getelementptr inbounds i8, ptr %v68, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t310)
  call void @"??1Values@@QEAA@XZ"(ptr %v68)
  store i64 70, ptr %m47, align 8
  br label %L101
L101:
  %t311 = load i64, ptr %m47, align 8
  %t312 = icmp ne i64 %t311, 0
  br i1 %t312, label %L102, label %L103
L102:
  %t313 = sub i64 %t311, 1
  store i64 %t313, ptr %m47, align 8
  %t314 = mul i64 %t313, 4
  %t315 = getelementptr inbounds i8, ptr %v66, i64 %t314
  call void @"??1Values@@QEAA@XZ"(ptr %t315)
  br label %L101
L103:
  call void @"??1Values@@QEAA@XZ"(ptr %v65)
  ret i32 13
L100:
  %t316 = getelementptr inbounds i8, ptr %v74, i64 8
  %t317 = getelementptr inbounds i8, ptr %t316, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t317)
  call void @"??1Values@@QEAA@XZ"(ptr %t316)
  %t318 = getelementptr inbounds i8, ptr %v74, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t318)
  call void @"??1Values@@QEAA@XZ"(ptr %v74)
  %t319 = getelementptr inbounds i8, ptr %v73, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t319)
  call void @"??1Values@@QEAA@XZ"(ptr %v73)
  call void @"??1Values@@QEAA@XZ"(ptr %v72)
  %t320 = getelementptr inbounds i8, ptr %v69, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t320)
  call void @"??1Values@@QEAA@XZ"(ptr %v69)
  %t321 = getelementptr inbounds i8, ptr %v68, i64 12
  call void @"??1Values@@QEAA@XZ"(ptr %t321)
  %t322 = getelementptr inbounds i8, ptr %v68, i64 8
  call void @"??1Values@@QEAA@XZ"(ptr %t322)
  %t323 = getelementptr inbounds i8, ptr %v68, i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t323)
  call void @"??1Values@@QEAA@XZ"(ptr %v68)
  store i64 70, ptr %m48, align 8
  br label %L104
L104:
  %t324 = load i64, ptr %m48, align 8
  %t325 = icmp ne i64 %t324, 0
  br i1 %t325, label %L105, label %L106
L105:
  %t326 = sub i64 %t324, 1
  store i64 %t326, ptr %m48, align 8
  %t327 = mul i64 %t326, 4
  %t328 = getelementptr inbounds i8, ptr %v66, i64 %t327
  call void @"??1Values@@QEAA@XZ"(ptr %t328)
  br label %L104
L106:
  call void @"??1Values@@QEAA@XZ"(ptr %v65)
  ret i32 0
}

define internal void @"static.end.0"() {
L0:
  %t0 = getelementptr inbounds i8, ptr @"?outside@@3PAUValues@@A", i64 12
  call void @"??1Values@@QEAA@XZ"(ptr %t0)
  %t1 = getelementptr inbounds i8, ptr @"?outside@@3PAUValues@@A", i64 8
  call void @"??1Values@@QEAA@XZ"(ptr %t1)
  %t2 = getelementptr inbounds i8, ptr @"?outside@@3PAUValues@@A", i64 4
  call void @"??1Values@@QEAA@XZ"(ptr %t2)
  call void @"??1Values@@QEAA@XZ"(ptr @"?outside@@3PAUValues@@A")
  ret void
}

define linkonce_odr dso_local ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  %v33 = alloca double, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v28, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 100, ptr %t1, align 4
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load ptr, ptr %v28, align 8
  %t5 = call ptr @"?begin@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %t4)
  store ptr %t5, ptr %m0, align 8
  %t6 = call ptr @"?end@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %t4)
  store ptr %t6, ptr %m1, align 8
  br label %L1
L1:
  %t7 = load ptr, ptr %m0, align 8
  %t8 = load ptr, ptr %m1, align 8
  %t9 = icmp ne ptr %t7, %t8
  br i1 %t9, label %L2, label %L4
L2:
  %t10 = load ptr, ptr %m0, align 8
  %t11 = load double, ptr %t10, align 8
  store double %t11, ptr %v33, align 8
  %t12 = load double, ptr %v33, align 8
  %t13 = fptosi double %t12 to i32
  %t14 = load ptr, ptr %this.addr, align 8
  %t15 = load i32, ptr %t14, align 4
  %t16 = add nsw i32 %t15, %t13
  store i32 %t16, ptr %t14, align 4
  br label %L3
L3:
  %t17 = load ptr, ptr %m0, align 8
  %t18 = getelementptr inbounds i8, ptr %t17, i64 8
  store ptr %t18, ptr %m0, align 8
  br label %L1
L4:
  %t19 = load ptr, ptr %this.addr, align 8
  ret ptr %t19
}

$"??0Values@@QEAA@V?$initializer_list@N@std@@@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Values@@QEAA@AEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v30, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v30, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Values@@QEAA@AEBU0@@Z" = comdat any

define internal i32 @"?sum_of@@YAHAEAY02$$CBUValues@@@Z"(ptr %a0) {
L0:
  %v51 = alloca ptr, align 8
  store ptr %a0, ptr %v51, align 8
  %t0 = load ptr, ptr %v51, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i32, ptr %t3, align 4
  %t5 = mul nsw i32 %t4, 10000
  %t6 = load ptr, ptr %v51, align 8
  %t7 = sext i32 1 to i64
  %t8 = mul i64 %t7, 4
  %t9 = getelementptr inbounds i8, ptr %t6, i64 %t8
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul nsw i32 %t10, 100
  %t12 = add nsw i32 %t5, %t11
  %t13 = load ptr, ptr %v51, align 8
  %t14 = sext i32 2 to i64
  %t15 = mul i64 %t14, 4
  %t16 = getelementptr inbounds i8, ptr %t13, i64 %t15
  %t17 = load i32, ptr %t16, align 4
  %t18 = add nsw i32 %t12, %t17
  ret i32 %t18
}

define linkonce_odr dso_local void @"??1Values@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?gone@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?gone@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Values@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Class@@QEAA@AEBUValues@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %this.addr = alloca ptr, align 8
  %v41 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v41, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t1, i8 0, i64 8, i1 false)
  %t2 = load ptr, ptr %v41, align 8
  %t3 = call ptr @"??0Values@@QEAA@AEBU0@@Z"(ptr %t1, ptr %t2)
  %t4 = getelementptr inbounds i8, ptr %t1, i64 4
  store ptr null, ptr %m0, align 8
  %t5 = getelementptr inbounds i8, ptr %m0, i64 8
  store ptr null, ptr %t5, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %m1, ptr align 8 %m0, i64 16, i1 false)
  %t6 = call ptr @"??0Values@@QEAA@V?$initializer_list@N@std@@@Z"(ptr %t4, ptr %m1)
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0Class@@QEAA@AEBUValues@@@Z" = comdat any

define internal i32 @"?number@@YAHAEBUNumber@@@Z"(ptr %a0) {
L0:
  %v61 = alloca ptr, align 8
  store ptr %a0, ptr %v61, align 8
  %t0 = load ptr, ptr %v61, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v61, align 8
  %t3 = getelementptr inbounds i8, ptr %t2, i64 8
  %t4 = load ptr, ptr %t3, align 8
  %t5 = icmp eq ptr %t4, null
  br i1 %t5, label %L1, label %L2
L1:
  br label %L3
L2:
  %t6 = load ptr, ptr %v61, align 8
  %t7 = getelementptr inbounds i8, ptr %t6, i64 8
  %t8 = load ptr, ptr %t7, align 8
  %t9 = load i32, ptr %t8, align 4
  br label %L3
L3:
  %t10 = phi i32 [ 0, %L1 ], [ %t9, %L2 ]
  %t11 = add nsw i32 %t1, %t10
  ret i32 %t11
}

define linkonce_odr dso_local ptr @"?begin@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %t0, align 8
  ret ptr %t1
}

$"?begin@?$initializer_list@N@std@@QEBAPEBNXZ" = comdat any

define linkonce_odr dso_local ptr @"?end@?$initializer_list@N@std@@QEBAPEBNXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load ptr, ptr %t1, align 8
  ret ptr %t2
}

$"?end@?$initializer_list@N@std@@QEBAPEBNXZ" = comdat any

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

declare dso_local i32 @atexit(ptr)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

