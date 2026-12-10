target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [1 x i8], align 1
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [1 x i8], align 1
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [1 x i8], align 1
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [1 x i8], align 1
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [1 x i8], align 1
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [1 x i8], align 1
  %m17 = alloca [4 x i8], align 4
  %m18 = alloca [4 x i8], align 4
  %m19 = alloca [4 x i8], align 4
  %m20 = alloca [4 x i8], align 4
  %m21 = alloca [4 x i8], align 4
  %m22 = alloca [4 x i8], align 4
  %m23 = alloca [1 x i8], align 1
  %m24 = alloca [1 x i8], align 1
  %m25 = alloca [1 x i8], align 1
  %v87 = alloca [4 x i8], align 4
  %v88 = alloca [4 x i8], align 4
  %v89 = alloca [4 x i8], align 4
  %v90 = alloca [4 x i8], align 4
  %v91 = alloca [4 x i8], align 4
  %v92 = alloca [4 x i8], align 4
  %v93 = alloca [4 x i8], align 4
  %v94 = alloca [4 x i8], align 4
  %v95 = alloca i32, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v87, i8 0, i64 4, i1 false)
  store i32 1, ptr %v87, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v88, i8 0, i64 4, i1 false)
  store i32 2, ptr %v88, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v89, i8 0, i64 4, i1 false)
  store i32 2, ptr %v89, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v90, i8 0, i64 4, i1 false)
  store float 0x3FF8000000000000, ptr %v90, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v91, i8 0, i64 4, i1 false)
  store float 0x4004000000000000, ptr %v91, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v92, i8 0, i64 4, i1 false)
  %t0 = fdiv float 0x0000000000000000, 0x0000000000000000
  store float %t0, ptr %v92, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v93, i8 0, i64 4, i1 false)
  store i32 3, ptr %v93, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v94, i8 0, i64 4, i1 false)
  store i32 7, ptr %v94, align 4
  store i32 0, ptr %v95, align 4
  call void @"??__MKey@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %v87, ptr sret([1 x i8]) align 1 %m0, ptr %v88)
  %t2 = load i8, ptr %m0, align 1
  %t1 = icmp eq i8 %t2, -1
  %t3 = zext i1 %t1 to i32
  %t4 = shl i32 %t3, 0
  %t5 = load i32, ptr %v95, align 4
  %t6 = or i32 %t5, %t4
  store i32 %t6, ptr %v95, align 4
  call void @"??__MKey@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %v87, ptr sret([1 x i8]) align 1 %m1, ptr %v88)
  %t8 = load i8, ptr %m1, align 1
  %t7 = icmp eq i8 %t8, 1
  %t9 = zext i1 %t7 to i32
  %t10 = shl i32 %t9, 1
  %t11 = load i32, ptr %v95, align 4
  %t12 = or i32 %t11, %t10
  store i32 %t12, ptr %v95, align 4
  call void @"??__MKey@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %v88, ptr sret([1 x i8]) align 1 %m2, ptr %v89)
  %t14 = load i8, ptr %m2, align 1
  %t15 = add i8 %t14, 1
  %t13 = icmp ult i8 %t15, 2
  %t16 = zext i1 %t13 to i32
  %t17 = shl i32 %t16, 2
  %t18 = load i32, ptr %v95, align 4
  %t19 = or i32 %t18, %t17
  store i32 %t19, ptr %v95, align 4
  call void @"??__MKey@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %v88, ptr sret([1 x i8]) align 1 %m3, ptr %v89)
  %t21 = load i8, ptr %m3, align 1
  %t22 = add i8 %t21, 0
  %t20 = icmp ult i8 %t22, 2
  %t23 = zext i1 %t20 to i32
  %t24 = shl i32 %t23, 3
  %t25 = load i32, ptr %v95, align 4
  %t26 = or i32 %t25, %t24
  store i32 %t26, ptr %v95, align 4
  call void @"??__MKey@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %v89, ptr sret([1 x i8]) align 1 %m4, ptr %v87)
  %t28 = load i8, ptr %m4, align 1
  %t29 = add i8 %t28, 0
  %t27 = icmp ult i8 %t29, 2
  %t30 = zext i1 %t27 to i32
  %t31 = shl i32 %t30, 4
  %t32 = load i32, ptr %v95, align 4
  %t33 = or i32 %t32, %t31
  store i32 %t33, ptr %v95, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m5, ptr align 4 %v90, i64 4, i1 false)
  %t34 = load i32, ptr %m5, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m6, ptr align 4 %v91, i64 4, i1 false)
  %t35 = load i32, ptr %m6, align 4
  %t36 = call i8 @"??__M@YA?AUpartial_ordering@std@@UNum@@0@Z"(i32 %t34, i32 %t35)
  store i8 %t36, ptr %m7, align 1
  %t38 = load i8, ptr %m7, align 1
  %t37 = icmp eq i8 %t38, -1
  %t39 = zext i1 %t37 to i32
  %t40 = shl i32 %t39, 5
  %t41 = load i32, ptr %v95, align 4
  %t42 = or i32 %t41, %t40
  store i32 %t42, ptr %v95, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m8, ptr align 4 %v90, i64 4, i1 false)
  %t43 = load i32, ptr %m8, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m9, ptr align 4 %v92, i64 4, i1 false)
  %t44 = load i32, ptr %m9, align 4
  %t45 = call i8 @"??__M@YA?AUpartial_ordering@std@@UNum@@0@Z"(i32 %t43, i32 %t44)
  store i8 %t45, ptr %m10, align 1
  %t47 = load i8, ptr %m10, align 1
  %t48 = add i8 %t47, 1
  %t46 = icmp ult i8 %t48, 2
  %t49 = zext i1 %t46 to i32
  %t50 = shl i32 %t49, 6
  %t51 = load i32, ptr %v95, align 4
  %t52 = or i32 %t51, %t50
  store i32 %t52, ptr %v95, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m11, ptr align 4 %v92, i64 4, i1 false)
  %t53 = load i32, ptr %m11, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m12, ptr align 4 %v90, i64 4, i1 false)
  %t54 = load i32, ptr %m12, align 4
  %t55 = call i8 @"??__M@YA?AUpartial_ordering@std@@UNum@@0@Z"(i32 %t53, i32 %t54)
  store i8 %t55, ptr %m13, align 1
  %t57 = load i8, ptr %m13, align 1
  %t58 = add i8 %t57, 0
  %t56 = icmp ult i8 %t58, 2
  %t59 = zext i1 %t56 to i32
  %t60 = shl i32 %t59, 7
  %t61 = load i32, ptr %v95, align 4
  %t62 = or i32 %t61, %t60
  store i32 %t62, ptr %v95, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m14, ptr align 4 %v91, i64 4, i1 false)
  %t63 = load i32, ptr %m14, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m15, ptr align 4 %v90, i64 4, i1 false)
  %t64 = load i32, ptr %m15, align 4
  %t65 = call i8 @"??__M@YA?AUpartial_ordering@std@@UNum@@0@Z"(i32 %t63, i32 %t64)
  store i8 %t65, ptr %m16, align 1
  %t67 = load i8, ptr %m16, align 1
  %t68 = add i8 %t67, 0
  %t66 = icmp ult i8 %t68, 2
  %t69 = zext i1 %t66 to i32
  %t70 = shl i32 %t69, 8
  %t71 = load i32, ptr %v95, align 4
  %t72 = or i32 %t71, %t70
  store i32 %t72, ptr %v95, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m17, ptr align 4 %v93, i64 4, i1 false)
  %t73 = load i32, ptr %m17, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m18, ptr align 4 %v94, i64 4, i1 false)
  %t74 = load i32, ptr %m18, align 4
  %t75 = call i32 @"??__M@YAHURank@@0@Z"(i32 %t73, i32 %t74)
  %t76 = icmp slt i32 %t75, 0
  %t77 = zext i1 %t76 to i32
  %t78 = shl i32 %t77, 9
  %t79 = load i32, ptr %v95, align 4
  %t80 = or i32 %t79, %t78
  store i32 %t80, ptr %v95, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m19, ptr align 4 %v94, i64 4, i1 false)
  %t81 = load i32, ptr %m19, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m20, ptr align 4 %v93, i64 4, i1 false)
  %t82 = load i32, ptr %m20, align 4
  %t83 = call i32 @"??__M@YAHURank@@0@Z"(i32 %t81, i32 %t82)
  %t84 = icmp sle i32 %t83, 0
  %t85 = zext i1 %t84 to i32
  %t86 = shl i32 %t85, 10
  %t87 = load i32, ptr %v95, align 4
  %t88 = or i32 %t87, %t86
  store i32 %t88, ptr %v95, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m21, ptr align 4 %v94, i64 4, i1 false)
  %t89 = load i32, ptr %m21, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m22, ptr align 4 %v93, i64 4, i1 false)
  %t90 = load i32, ptr %m22, align 4
  %t91 = call i32 @"??__M@YAHURank@@0@Z"(i32 %t89, i32 %t90)
  %t92 = icmp sgt i32 %t91, 0
  %t93 = zext i1 %t92 to i32
  %t94 = shl i32 %t93, 11
  %t95 = load i32, ptr %v95, align 4
  %t96 = or i32 %t95, %t94
  store i32 %t96, ptr %v95, align 4
  %t97 = call i8 @"??__M@YA?AUstrong_ordering@std@@AEBUKey@@H@Z"(ptr %v87, i32 5)
  store i8 %t97, ptr %m23, align 1
  %t99 = load i8, ptr %m23, align 1
  %t98 = icmp eq i8 %t99, -1
  %t100 = zext i1 %t98 to i32
  %t101 = shl i32 %t100, 12
  %t102 = load i32, ptr %v95, align 4
  %t103 = or i32 %t102, %t101
  store i32 %t103, ptr %v95, align 4
  %t104 = call i8 @"??__M@YA?AUstrong_ordering@std@@AEBUKey@@H@Z"(ptr %v87, i32 0)
  store i8 %t104, ptr %m24, align 1
  %t106 = load i8, ptr %m24, align 1
  %t107 = add i8 %t106, 1
  %t105 = icmp ult i8 %t107, 2
  %t108 = zext i1 %t105 to i32
  %t109 = shl i32 %t108, 13
  %t110 = load i32, ptr %v95, align 4
  %t111 = or i32 %t110, %t109
  store i32 %t111, ptr %v95, align 4
  %t112 = call i8 @"??__M@YA?AUstrong_ordering@std@@AEBUKey@@H@Z"(ptr %v89, i32 2)
  store i8 %t112, ptr %m25, align 1
  %t114 = load i8, ptr %m25, align 1
  %t115 = add i8 %t114, 0
  %t113 = icmp ult i8 %t115, 2
  %t116 = zext i1 %t113 to i32
  %t117 = shl i32 %t116, 14
  %t118 = load i32, ptr %v95, align 4
  %t119 = or i32 %t118, %t117
  store i32 %t119, ptr %v95, align 4
  %t120 = load i32, ptr %v95, align 4
  ret i32 %t120
}

define linkonce_odr dso_local void @"??__MKey@@QEBA?AUstrong_ordering@std@@AEBU0@@Z"(ptr %this, ptr sret([1 x i8]) align 1 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v69 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v69, align 8
  call void @llvm.memset.p0.i64(ptr align 1 %ret, i8 0, i64 1, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v69, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = sub nsw i32 0, 1
  br label %L3
L2:
  %t6 = load ptr, ptr %this.addr, align 8
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %v69, align 8
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp sgt i32 %t7, %t9
  br i1 %t10, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t11 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  br label %L3
L3:
  %t12 = phi i32 [ %t5, %L1 ], [ %t11, %L6 ]
  %t13 = trunc i32 %t12 to i8
  store i8 %t13, ptr %ret, align 1
  ret void
}

$"??__MKey@@QEBA?AUstrong_ordering@std@@AEBU0@@Z" = comdat any

define linkonce_odr dso_local i8 @"??__M@YA?AUpartial_ordering@std@@UNum@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v77, align 4
  store i32 %a1, ptr %v78, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load float, ptr %v77, align 4
  %t1 = load float, ptr %v78, align 4
  %t2 = fcmp olt float %t0, %t1
  br i1 %t2, label %L1, label %L2
L1:
  %t3 = sub nsw i32 0, 1
  br label %L3
L2:
  %t4 = load float, ptr %v77, align 4
  %t5 = load float, ptr %v78, align 4
  %t6 = fcmp ogt float %t4, %t5
  br i1 %t6, label %L4, label %L5
L4:
  br label %L6
L5:
  %t7 = load float, ptr %v77, align 4
  %t8 = load float, ptr %v78, align 4
  %t9 = fcmp oeq float %t7, %t8
  br i1 %t9, label %L7, label %L8
L7:
  br label %L9
L8:
  %t10 = sub nsw i32 0, 128
  br label %L9
L9:
  %t11 = phi i32 [ 0, %L7 ], [ %t10, %L8 ]
  br label %L6
L6:
  %t12 = phi i32 [ 1, %L4 ], [ %t11, %L9 ]
  br label %L3
L3:
  %t13 = phi i32 [ %t3, %L1 ], [ %t12, %L6 ]
  %t14 = trunc i32 %t13 to i8
  store i8 %t14, ptr %m0, align 1
  %t15 = load i8, ptr %m0, align 1
  ret i8 %t15
}

$"??__M@YA?AUpartial_ordering@std@@UNum@@0@Z" = comdat any

define linkonce_odr dso_local i32 @"??__M@YAHURank@@0@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v83 = alloca [4 x i8], align 4
  %v84 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v83, align 4
  store i32 %a1, ptr %v84, align 4
  %t0 = load i32, ptr %v83, align 4
  %t1 = load i32, ptr %v84, align 4
  %t2 = sub nsw i32 %t0, %t1
  ret i32 %t2
}

$"??__M@YAHURank@@0@Z" = comdat any

define linkonce_odr dso_local i8 @"??__M@YA?AUstrong_ordering@std@@AEBUKey@@H@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %m0 = alloca [1 x i8], align 1
  %v71 = alloca ptr, align 8
  %v72 = alloca i32, align 4
  store ptr %a0, ptr %v71, align 8
  store i32 %a1, ptr %v72, align 4
  call void @llvm.memset.p0.i64(ptr align 1 %m0, i8 0, i64 1, i1 false)
  %t0 = load ptr, ptr %v71, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v72, align 4
  %t3 = icmp slt i32 %t1, %t2
  br i1 %t3, label %L1, label %L2
L1:
  %t4 = sub nsw i32 0, 1
  br label %L3
L2:
  %t5 = load ptr, ptr %v71, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = load i32, ptr %v72, align 4
  %t8 = icmp sgt i32 %t6, %t7
  br i1 %t8, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t9 = phi i32 [ 1, %L4 ], [ 0, %L5 ]
  br label %L3
L3:
  %t10 = phi i32 [ %t4, %L1 ], [ %t9, %L6 ]
  %t11 = trunc i32 %t10 to i8
  store i8 %t11, ptr %m0, align 1
  %t12 = load i8, ptr %m0, align 1
  ret i8 %t12
}

$"??__M@YA?AUstrong_ordering@std@@AEBUKey@@H@Z" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

