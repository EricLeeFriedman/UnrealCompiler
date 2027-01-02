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
  %t4 = load i32, ptr %t3, align 1
  %t5 = and i32 %t4, -1017
  %t6 = and i32 100, 127
  %t7 = shl i32 %t6, 3
  %t8 = or i32 %t5, %t7
  store i32 %t8, ptr %t3, align 1
  %t9 = getelementptr inbounds i8, ptr %v69, i64 16
  store i32 9, ptr %t9, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v70, i8 0, i64 20, i1 false)
  %t10 = getelementptr inbounds i8, ptr %v70, i64 4
  %t11 = getelementptr inbounds i8, ptr %t10, i64 4
  store i32 4, ptr %t11, align 4
  %t12 = getelementptr inbounds i8, ptr %v70, i64 16
  store i32 2, ptr %t12, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v71, i8 0, i64 8, i1 false)
  store i32 1, ptr %v71, align 4
  %t13 = getelementptr inbounds i8, ptr %v71, i64 4
  store i32 3, ptr %t13, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v72, i8 0, i64 8, i1 false)
  %t14 = load i32, ptr %v72, align 1
  %t15 = and i32 %t14, -32
  %t16 = and i32 3, 31
  %t17 = shl i32 %t16, 0
  %t18 = or i32 %t15, %t17
  store i32 %t18, ptr %v72, align 1
  %t19 = sub nsw i32 0, 4
  %t20 = load i32, ptr %v72, align 1
  %t21 = and i32 %t20, -16353
  %t22 = and i32 %t19, 511
  %t23 = shl i32 %t22, 5
  %t24 = or i32 %t21, %t23
  store i32 %t24, ptr %v72, align 1
  %t25 = getelementptr inbounds i8, ptr %v72, i64 4
  store i32 6, ptr %t25, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v73, i8 0, i64 8, i1 false)
  %t26 = getelementptr inbounds i8, ptr %v73, i64 4
  store i32 2, ptr %t26, align 4
  %t27 = load i32, ptr %v69, align 4
  %t28 = getelementptr inbounds i8, ptr %v69, i64 4
  %t29 = load i32, ptr %t28, align 4
  %t30 = mul nsw i32 %t29, 2
  %t31 = add nsw i32 %t27, %t30
  %t32 = getelementptr inbounds i8, ptr %v69, i64 8
  %t33 = load i32, ptr %t32, align 4
  %t34 = mul nsw i32 %t33, 3
  %t35 = add nsw i32 %t31, %t34
  %t36 = getelementptr inbounds i8, ptr %v69, i64 12
  %t37 = load i8, ptr %t36, align 1
  %t38 = trunc i8 %t37 to i3
  %t39 = zext i3 %t38 to i32
  %t40 = mul nsw i32 %t39, 4
  %t41 = add nsw i32 %t35, %t40
  %t42 = getelementptr inbounds i8, ptr %v69, i64 12
  %t43 = load i16, ptr %t42, align 1
  %t44 = lshr i16 %t43, 3
  %t45 = trunc i16 %t44 to i7
  %t46 = zext i7 %t45 to i32
  %t47 = mul nsw i32 %t46, 5
  %t48 = add nsw i32 %t41, %t47
  %t49 = getelementptr inbounds i8, ptr %v69, i64 16
  %t50 = load i32, ptr %t49, align 4
  %t51 = mul nsw i32 %t50, 6
  %t52 = add nsw i32 %t48, %t51
  %t53 = load i32, ptr %v70, align 4
  %t54 = add nsw i32 %t52, %t53
  %t55 = getelementptr inbounds i8, ptr %v70, i64 4
  %t56 = load i32, ptr %t55, align 4
  %t57 = add nsw i32 %t54, %t56
  %t58 = getelementptr inbounds i8, ptr %v70, i64 8
  %t59 = load i32, ptr %t58, align 4
  %t60 = mul nsw i32 %t59, 7
  %t61 = add nsw i32 %t57, %t60
  %t62 = getelementptr inbounds i8, ptr %v70, i64 16
  %t63 = load i32, ptr %t62, align 4
  %t64 = mul nsw i32 %t63, 8
  %t65 = add nsw i32 %t61, %t64
  %t66 = load i32, ptr %v71, align 4
  %t67 = mul nsw i32 %t66, 9
  %t68 = add nsw i32 %t65, %t67
  %t69 = getelementptr inbounds i8, ptr %v71, i64 4
  %t70 = load i32, ptr %t69, align 4
  %t71 = mul nsw i32 %t70, 10
  %t72 = add nsw i32 %t68, %t71
  %t73 = load i8, ptr %v72, align 1
  %t74 = trunc i8 %t73 to i5
  %t75 = sext i5 %t74 to i32
  %t76 = mul nsw i32 %t75, 11
  %t77 = add nsw i32 %t72, %t76
  %t78 = load i16, ptr %v72, align 1
  %t79 = lshr i16 %t78, 5
  %t80 = trunc i16 %t79 to i9
  %t81 = sext i9 %t80 to i32
  %t82 = mul nsw i32 %t81, 12
  %t83 = add nsw i32 %t77, %t82
  %t84 = getelementptr inbounds i8, ptr %v72, i64 4
  %t85 = load i32, ptr %t84, align 4
  %t86 = mul nsw i32 %t85, 13
  %t87 = add nsw i32 %t83, %t86
  %t88 = load i8, ptr %v73, align 1
  %t89 = trunc i8 %t88 to i5
  %t90 = sext i5 %t89 to i32
  %t91 = add nsw i32 %t87, %t90
  %t92 = load i16, ptr %v73, align 1
  %t93 = lshr i16 %t92, 5
  %t94 = trunc i16 %t93 to i9
  %t95 = sext i9 %t94 to i32
  %t96 = add nsw i32 %t91, %t95
  %t97 = getelementptr inbounds i8, ptr %v73, i64 4
  %t98 = load i32, ptr %t97, align 4
  %t99 = mul nsw i32 %t98, 14
  %t100 = add nsw i32 %t96, %t99
  ret i32 %t100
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
  %t0 = load i32, ptr %m0, align 1
  %t1 = and i32 %t0, -16
  %t2 = and i32 3, 15
  %t3 = shl i32 %t2, 0
  %t4 = or i32 %t1, %t3
  store i32 %t4, ptr %m0, align 1
  %t5 = load i32, ptr @"?made@@3HA", align 4
  %t6 = add nsw i32 %t5, 6
  %t7 = load i32, ptr %m0, align 1
  %t8 = and i32 %t7, -4081
  %t9 = and i32 %t6, 255
  %t10 = shl i32 %t9, 4
  %t11 = or i32 %t8, %t10
  store i32 %t11, ptr %m0, align 1
  %t12 = load i64, ptr %m0, align 8
  %t13 = call i32 @"?sum@@YAHTU@@@Z"(i64 %t12)
  call void @llvm.memset.p0.i64(ptr align 8 %m1, i8 0, i64 8, i1 false)
  %t14 = load i32, ptr %m1, align 1
  %t15 = and i32 %t14, -4081
  %t16 = and i32 255, 255
  %t17 = shl i32 %t16, 4
  %t18 = or i32 %t15, %t17
  store i32 %t18, ptr %m1, align 1
  %t19 = getelementptr inbounds i8, ptr %m1, i64 4
  store i32 7, ptr %t19, align 4
  %t20 = load i64, ptr %m1, align 8
  %t21 = call i32 @"?sum@@YAHTU@@@Z"(i64 %t20)
  %t22 = add nsw i32 %t13, %t21
  call void @llvm.memset.p0.i64(ptr align 8 %m2, i8 0, i64 8, i1 false)
  %t23 = getelementptr inbounds i8, ptr %m2, i64 4
  store i32 1, ptr %t23, align 4
  %t24 = load i64, ptr %m2, align 8
  %t25 = call i32 @"?sum@@YAHTU@@@Z"(i64 %t24)
  %t26 = add nsw i32 %t22, %t25
  %t27 = call i32 @"?fields@@YAHH@Z"(i32 5)
  %t28 = mul nsw i32 %t27, 3
  %t29 = add nsw i32 %t26, %t28
  %t30 = call i32 @"?objects@@YAHXZ"()
  %t31 = add nsw i32 %t29, %t30
  ret i32 %t31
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

