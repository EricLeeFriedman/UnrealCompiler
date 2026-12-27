target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = dso_local global i32 0, align 4

define dso_local i32 @"?sum@@YAHTU@@@Z"(i64 %a0) {
L0:
  %v65 = alloca [8 x i8], align 8
  store i64 %a0, ptr %v65, align 8
  %t0 = load i8, ptr %v65, align 1
  %t1 = trunc i8 %t0 to i4
  %t2 = zext i4 %t1 to i32
  %t3 = load i16, ptr %v65, align 1
  %t4 = lshr i16 %t3, 4
  %t5 = trunc i16 %t4 to i8
  %t6 = zext i8 %t5 to i32
  %t7 = mul nsw i32 %t6, 2
  %t8 = add nsw i32 %t2, %t7
  %t9 = getelementptr inbounds i8, ptr %v65, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = mul i32 %t10, 3
  %t12 = add i32 %t8, %t11
  ret i32 %t12
}

define dso_local i32 @"?fields@@YAHH@Z"(i32 %a0) {
L0:
  %v67 = alloca i32, align 4
  %v69 = alloca [20 x i8], align 4
  %v70 = alloca [20 x i8], align 4
  %v71 = alloca [8 x i8], align 4
  %v72 = alloca [8 x i8], align 8
  %v73 = alloca [8 x i8], align 8
  store i32 %a0, ptr %v67, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v69, i8 0, i64 20, i1 false)
  store i32 1, ptr %v69, align 4
  %t0 = getelementptr inbounds i8, ptr %v69, i64 4
  %t1 = load i32, ptr %v67, align 4
  store i32 %t1, ptr %t0, align 4
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  store i32 3, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %t0, i64 8
  %t4 = trunc i32 100 to i16
  %t5 = load i16, ptr %t3, align 1
  %t6 = and i16 %t5, -1017
  %t7 = and i16 %t4, 127
  %t8 = shl i16 %t7, 3
  %t9 = or i16 %t6, %t8
  store i16 %t9, ptr %t3, align 1
  %t10 = getelementptr inbounds i8, ptr %v69, i64 16
  store i32 9, ptr %t10, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 20, i1 false)
  %t11 = getelementptr inbounds i8, ptr %v70, i64 4
  %t12 = getelementptr inbounds i8, ptr %t11, i64 4
  store i32 4, ptr %t12, align 4
  %t13 = getelementptr inbounds i8, ptr %v70, i64 16
  store i32 2, ptr %t13, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v71, i8 0, i64 8, i1 false)
  store i32 1, ptr %v71, align 4
  %t14 = getelementptr inbounds i8, ptr %v71, i64 4
  store i32 3, ptr %t14, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v72, i8 0, i64 8, i1 false)
  %t15 = trunc i32 3 to i8
  %t16 = load i8, ptr %v72, align 1
  %t17 = and i8 %t16, -32
  %t18 = and i8 %t15, 31
  %t19 = shl i8 %t18, 0
  %t20 = or i8 %t17, %t19
  store i8 %t20, ptr %v72, align 1
  %t21 = sub nsw i32 0, 4
  %t22 = trunc i32 %t21 to i16
  %t23 = load i16, ptr %v72, align 1
  %t24 = and i16 %t23, -16353
  %t25 = and i16 %t22, 511
  %t26 = shl i16 %t25, 5
  %t27 = or i16 %t24, %t26
  store i16 %t27, ptr %v72, align 1
  %t28 = getelementptr inbounds i8, ptr %v72, i64 4
  store i32 6, ptr %t28, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v73, i8 0, i64 8, i1 false)
  %t29 = getelementptr inbounds i8, ptr %v73, i64 4
  store i32 2, ptr %t29, align 4
  %t30 = load i32, ptr %v69, align 4
  %t31 = getelementptr inbounds i8, ptr %v69, i64 4
  %t32 = load i32, ptr %t31, align 4
  %t33 = mul nsw i32 %t32, 2
  %t34 = add nsw i32 %t30, %t33
  %t35 = getelementptr inbounds i8, ptr %v69, i64 8
  %t36 = load i32, ptr %t35, align 4
  %t37 = mul nsw i32 %t36, 3
  %t38 = add nsw i32 %t34, %t37
  %t39 = getelementptr inbounds i8, ptr %v69, i64 12
  %t40 = load i8, ptr %t39, align 1
  %t41 = trunc i8 %t40 to i3
  %t42 = zext i3 %t41 to i32
  %t43 = mul nsw i32 %t42, 4
  %t44 = add nsw i32 %t38, %t43
  %t45 = getelementptr inbounds i8, ptr %v69, i64 12
  %t46 = load i16, ptr %t45, align 1
  %t47 = lshr i16 %t46, 3
  %t48 = trunc i16 %t47 to i7
  %t49 = zext i7 %t48 to i32
  %t50 = mul nsw i32 %t49, 5
  %t51 = add nsw i32 %t44, %t50
  %t52 = getelementptr inbounds i8, ptr %v69, i64 16
  %t53 = load i32, ptr %t52, align 4
  %t54 = mul nsw i32 %t53, 6
  %t55 = add nsw i32 %t51, %t54
  %t56 = load i32, ptr %v70, align 4
  %t57 = add nsw i32 %t55, %t56
  %t58 = getelementptr inbounds i8, ptr %v70, i64 4
  %t59 = load i32, ptr %t58, align 4
  %t60 = add nsw i32 %t57, %t59
  %t61 = getelementptr inbounds i8, ptr %v70, i64 8
  %t62 = load i32, ptr %t61, align 4
  %t63 = mul nsw i32 %t62, 7
  %t64 = add nsw i32 %t60, %t63
  %t65 = getelementptr inbounds i8, ptr %v70, i64 16
  %t66 = load i32, ptr %t65, align 4
  %t67 = mul nsw i32 %t66, 8
  %t68 = add nsw i32 %t64, %t67
  %t69 = load i32, ptr %v71, align 4
  %t70 = mul nsw i32 %t69, 9
  %t71 = add nsw i32 %t68, %t70
  %t72 = getelementptr inbounds i8, ptr %v71, i64 4
  %t73 = load i32, ptr %t72, align 4
  %t74 = mul nsw i32 %t73, 10
  %t75 = add nsw i32 %t71, %t74
  %t76 = load i8, ptr %v72, align 1
  %t77 = trunc i8 %t76 to i5
  %t78 = sext i5 %t77 to i32
  %t79 = mul nsw i32 %t78, 11
  %t80 = add nsw i32 %t75, %t79
  %t81 = load i16, ptr %v72, align 1
  %t82 = lshr i16 %t81, 5
  %t83 = trunc i16 %t82 to i9
  %t84 = sext i9 %t83 to i32
  %t85 = mul nsw i32 %t84, 12
  %t86 = add nsw i32 %t80, %t85
  %t87 = getelementptr inbounds i8, ptr %v72, i64 4
  %t88 = load i32, ptr %t87, align 4
  %t89 = mul nsw i32 %t88, 13
  %t90 = add nsw i32 %t86, %t89
  %t91 = load i8, ptr %v73, align 1
  %t92 = trunc i8 %t91 to i5
  %t93 = sext i5 %t92 to i32
  %t94 = add nsw i32 %t90, %t93
  %t95 = load i16, ptr %v73, align 1
  %t96 = lshr i16 %t95, 5
  %t97 = trunc i16 %t96 to i9
  %t98 = sext i9 %t97 to i32
  %t99 = add nsw i32 %t94, %t98
  %t100 = getelementptr inbounds i8, ptr %v73, i64 4
  %t101 = load i32, ptr %t100, align 4
  %t102 = mul nsw i32 %t101, 14
  %t103 = add nsw i32 %t99, %t102
  ret i32 %t103
}

define dso_local i32 @"?objects@@YAHXZ"() {
L0:
  %v75 = alloca i32, align 4
  %v76 = alloca [48 x i8], align 8
  %v77 = alloca [48 x i8], align 8
  store i32 0, ptr %v75, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v76, i8 0, i64 48, i1 false)
  store i32 1, ptr %v76, align 4
  %t0 = getelementptr inbounds i8, ptr %v76, i64 4
  %t1 = call ptr @"??0L@@QEAA@XZ"(ptr %t0)
  %t2 = getelementptr inbounds i8, ptr %t0, i64 4
  %t3 = call ptr @"??0L@@QEAA@H@Z"(ptr %t2, i32 4)
  %t4 = getelementptr inbounds i8, ptr %t0, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t4, i8 0, i64 16, i1 false)
  store i32 5, ptr %t4, align 4
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  call void @llvm.memset.p0.i64(ptr align 4 %t5, i8 0, i64 12, i1 false)
  store i32 6, ptr %t5, align 4
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  store i32 7, ptr %t6, align 4
  %t7 = getelementptr inbounds i8, ptr %v76, i64 32
  %t8 = getelementptr inbounds i8, ptr %t7, i64 4
  store i32 3, ptr %t8, align 4
  %t9 = getelementptr inbounds i8, ptr %v76, i64 40
  %t10 = call ptr @"??0L@@QEAA@XZ"(ptr %t9)
  %t11 = load i32, ptr %v76, align 4
  %t12 = getelementptr inbounds i8, ptr %v76, i64 4
  %t13 = load i32, ptr %t12, align 4
  %t14 = mul nsw i32 %t13, 2
  %t15 = add nsw i32 %t11, %t14
  %t16 = getelementptr inbounds i8, ptr %v76, i64 8
  %t17 = load i32, ptr %t16, align 4
  %t18 = mul nsw i32 %t17, 3
  %t19 = add nsw i32 %t15, %t18
  %t20 = getelementptr inbounds i8, ptr %v76, i64 12
  %t21 = load i32, ptr %t20, align 4
  %t22 = mul nsw i32 %t21, 4
  %t23 = add nsw i32 %t19, %t22
  %t24 = getelementptr inbounds i8, ptr %v76, i64 12
  %t25 = getelementptr inbounds i8, ptr %t24, i64 4
  %t26 = sext i32 1 to i64
  %t27 = mul i64 %t26, 4
  %t28 = getelementptr inbounds i8, ptr %t25, i64 %t27
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 %t29, 5
  %t31 = add nsw i32 %t23, %t30
  %t32 = getelementptr inbounds i8, ptr %v76, i64 12
  %t33 = getelementptr inbounds i8, ptr %t32, i64 4
  %t34 = sext i32 2 to i64
  %t35 = mul i64 %t34, 4
  %t36 = getelementptr inbounds i8, ptr %t33, i64 %t35
  %t37 = load i32, ptr %t36, align 4
  %t38 = add nsw i32 %t31, %t37
  %t39 = getelementptr inbounds i8, ptr %v76, i64 32
  %t40 = load i32, ptr %t39, align 4
  %t41 = add nsw i32 %t38, %t40
  %t42 = getelementptr inbounds i8, ptr %v76, i64 36
  %t43 = load i32, ptr %t42, align 4
  %t44 = mul nsw i32 %t43, 6
  %t45 = add nsw i32 %t41, %t44
  %t46 = getelementptr inbounds i8, ptr %v76, i64 40
  %t47 = load i32, ptr %t46, align 4
  %t48 = mul nsw i32 %t47, 7
  %t49 = add nsw i32 %t45, %t48
  %t50 = load i32, ptr %v75, align 4
  %t51 = add nsw i32 %t50, %t49
  store i32 %t51, ptr %v75, align 4
  %t52 = getelementptr inbounds i8, ptr %v76, i64 40
  call void @"??1L@@QEAA@XZ"(ptr %t52)
  %t53 = getelementptr inbounds i8, ptr %v76, i64 4
  %t54 = getelementptr inbounds i8, ptr %t53, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t54)
  call void @"??1L@@QEAA@XZ"(ptr %t53)
  call void @llvm.memset.p0.i64(ptr align 8 %v77, i8 0, i64 48, i1 false)
  %t55 = getelementptr inbounds i8, ptr %v77, i64 4
  %t56 = call ptr @"??0L@@QEAA@H@Z"(ptr %t55, i32 2)
  %t57 = getelementptr inbounds i8, ptr %t55, i64 4
  %t58 = call ptr @"??0L@@QEAA@H@Z"(ptr %t57, i32 7)
  %t59 = getelementptr inbounds i8, ptr %t55, i64 8
  %t60 = getelementptr inbounds i8, ptr %v77, i64 40
  %t61 = call ptr @"??0L@@QEAA@H@Z"(ptr %t60, i32 8)
  %t62 = getelementptr inbounds i8, ptr %v77, i64 4
  %t63 = load i32, ptr %t62, align 4
  %t64 = mul nsw i32 %t63, 8
  %t65 = getelementptr inbounds i8, ptr %v77, i64 8
  %t66 = load i32, ptr %t65, align 4
  %t67 = mul nsw i32 %t66, 9
  %t68 = add nsw i32 %t64, %t67
  %t69 = getelementptr inbounds i8, ptr %v77, i64 40
  %t70 = load i32, ptr %t69, align 4
  %t71 = mul nsw i32 %t70, 10
  %t72 = add nsw i32 %t68, %t71
  %t73 = load i32, ptr %v75, align 4
  %t74 = add nsw i32 %t73, %t72
  store i32 %t74, ptr %v75, align 4
  %t75 = getelementptr inbounds i8, ptr %v77, i64 40
  call void @"??1L@@QEAA@XZ"(ptr %t75)
  %t76 = getelementptr inbounds i8, ptr %v77, i64 4
  %t77 = getelementptr inbounds i8, ptr %t76, i64 4
  call void @"??1L@@QEAA@XZ"(ptr %t77)
  call void @"??1L@@QEAA@XZ"(ptr %t76)
  %t78 = load i32, ptr %v75, align 4
  %t79 = mul nsw i32 %t78, 7
  %t80 = load i32, ptr @"?made@@3HA", align 4
  %t81 = add nsw i32 %t79, %t80
  ret i32 %t81
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  call void @llvm.memset.p0.i64(ptr align 8 %m0, i8 0, i64 8, i1 false)
  %t0 = trunc i32 3 to i8
  %t1 = load i8, ptr %m0, align 1
  %t2 = and i8 %t1, -16
  %t3 = and i8 %t0, 15
  %t4 = shl i8 %t3, 0
  %t5 = or i8 %t2, %t4
  store i8 %t5, ptr %m0, align 1
  %t6 = load i32, ptr @"?made@@3HA", align 4
  %t7 = add nsw i32 %t6, 6
  %t8 = trunc i32 %t7 to i16
  %t9 = load i16, ptr %m0, align 1
  %t10 = and i16 %t9, -4081
  %t11 = and i16 %t8, 255
  %t12 = shl i16 %t11, 4
  %t13 = or i16 %t10, %t12
  store i16 %t13, ptr %m0, align 1
  %t14 = load i64, ptr %m0, align 8
  %t15 = call i32 @"?sum@@YAHTU@@@Z"(i64 %t14)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 8, i1 false)
  %t16 = trunc i32 255 to i16
  %t17 = load i16, ptr %m1, align 1
  %t18 = and i16 %t17, -4081
  %t19 = and i16 %t16, 255
  %t20 = shl i16 %t19, 4
  %t21 = or i16 %t18, %t20
  store i16 %t21, ptr %m1, align 1
  %t22 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 7, ptr %t22, align 4
  %t23 = load i64, ptr %m1, align 8
  %t24 = call i32 @"?sum@@YAHTU@@@Z"(i64 %t23)
  %t25 = add nsw i32 %t15, %t24
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 8, i1 false)
  %t26 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 1, ptr %t26, align 4
  %t27 = load i64, ptr %m2, align 8
  %t28 = call i32 @"?sum@@YAHTU@@@Z"(i64 %t27)
  %t29 = add nsw i32 %t25, %t28
  %t30 = call i32 @"?fields@@YAHH@Z"(i32 5)
  %t31 = mul nsw i32 %t30, 3
  %t32 = add nsw i32 %t29, %t31
  %t33 = call i32 @"?objects@@YAHXZ"()
  %t34 = add nsw i32 %t32, %t33
  ret i32 %t34
}

define linkonce_odr dso_local ptr @"??0L@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = call ptr @"??0L@@QEAA@H@Z"(ptr %t0, i32 9)
  %t2 = load ptr, ptr %this.addr, align 8
  ret ptr %t2
}

$"??0L@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0L@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = mul nsw i32 %t3, 10
  %t5 = load i32, ptr %v15, align 4
  %t6 = add nsw i32 %t4, %t5
  store i32 %t6, ptr @"?made@@3HA", align 4
  %t7 = load ptr, ptr %this.addr, align 8
  ret ptr %t7
}

$"??0L@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1L@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, %t1
  store i32 %t3, ptr @"?made@@3HA", align 4
  br label %L1
L1:
  %t4 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1L@@QEAA@XZ" = comdat any

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

