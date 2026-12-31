target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?log@@3HA" = internal global i32 0, align 4

define dso_local i32 @"?lists@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [4 x i8], align 4
  %v40 = alloca [20 x i8], align 4
  %v41 = alloca i32, align 4
  %v42 = alloca [8 x i8], align 4
  %v43 = alloca [3 x [4 x i8]], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v40, i8 0, i64 20, i1 false)
  %t0 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m0, i32 1)
  %t1 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m0)
  %t2 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m1, i32 2)
  %t3 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m1)
  %t4 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %v40, i32 %t1, i32 %t3)
  %t5 = getelementptr inbounds i8, ptr %v40, i64 4
  %t6 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m2, i32 1)
  %t7 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m2)
  %t8 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m3, i32 2)
  %t9 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m3)
  %t10 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %t5, i32 %t7, i32 %t9)
  %t11 = getelementptr inbounds i8, ptr %v40, i64 8
  %t12 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m4, i32 1)
  %t13 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m4)
  %t14 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m5, i32 2)
  %t15 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m5)
  %t16 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %t11, i32 %t13, i32 %t15)
  call void @"??1Temp@@QEAA@XZ"(ptr %m5)
  call void @"??1Temp@@QEAA@XZ"(ptr %m4)
  %t17 = getelementptr inbounds i8, ptr %t11, i64 4
  %t18 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m6, i32 1)
  %t19 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m6)
  %t20 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m7, i32 2)
  %t21 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m7)
  %t22 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %t17, i32 %t19, i32 %t21)
  call void @"??1Temp@@QEAA@XZ"(ptr %m7)
  call void @"??1Temp@@QEAA@XZ"(ptr %m6)
  call void @"??1Temp@@QEAA@XZ"(ptr %m3)
  call void @"??1Temp@@QEAA@XZ"(ptr %m2)
  call void @"??1Temp@@QEAA@XZ"(ptr %m1)
  call void @"??1Temp@@QEAA@XZ"(ptr %m0)
  %t23 = call i32 @"?take@@YAHXZ"()
  store i32 %t23, ptr %v41, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v42, i8 0, i64 8, i1 false)
  store i32 1, ptr %v42, align 4
  %t24 = getelementptr inbounds i8, ptr %v42, i64 4
  %t25 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m8, i32 1)
  %t26 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m8)
  %t27 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m9, i32 2)
  %t28 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m9)
  %t29 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %t24, i32 %t26, i32 %t28)
  call void @"??1Temp@@QEAA@XZ"(ptr %m9)
  call void @"??1Temp@@QEAA@XZ"(ptr %m8)
  %t30 = load i32, ptr %v41, align 4
  %t31 = mul nsw i32 %t30, 3
  %t32 = call i32 @"?take@@YAHXZ"()
  %t33 = add nsw i32 %t31, %t32
  store i32 %t33, ptr %v41, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v43, i8 0, i64 12, i1 false)
  %t34 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m10, i32 2)
  %t35 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m10)
  %t36 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %v43, i32 4, i32 %t35)
  %t37 = getelementptr inbounds i8, ptr %v43, i64 4
  %t38 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m11, i32 1)
  %t39 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m11)
  %t40 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m12, i32 2)
  %t41 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m12)
  %t42 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %t37, i32 %t39, i32 %t41)
  call void @"??1Temp@@QEAA@XZ"(ptr %m12)
  call void @"??1Temp@@QEAA@XZ"(ptr %m11)
  %t43 = getelementptr inbounds i8, ptr %t37, i64 4
  %t44 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m13, i32 1)
  %t45 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m13)
  %t46 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m14, i32 2)
  %t47 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m14)
  %t48 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %t43, i32 %t45, i32 %t47)
  call void @"??1Temp@@QEAA@XZ"(ptr %m14)
  call void @"??1Temp@@QEAA@XZ"(ptr %m13)
  call void @"??1Temp@@QEAA@XZ"(ptr %m10)
  %t49 = load i32, ptr %v41, align 4
  %t50 = mul nsw i32 %t49, 3
  %t51 = call i32 @"?take@@YAHXZ"()
  %t52 = add nsw i32 %t50, %t51
  %t53 = getelementptr inbounds i8, ptr %v40, i64 8
  %t54 = sext i32 1 to i64
  %t55 = mul i64 %t54, 4
  %t56 = getelementptr inbounds i8, ptr %t53, i64 %t55
  %t57 = load i32, ptr %t56, align 4
  %t58 = add nsw i32 %t52, %t57
  %t59 = getelementptr inbounds i8, ptr %v42, i64 4
  %t60 = load i32, ptr %t59, align 4
  %t61 = add nsw i32 %t58, %t60
  %t62 = sext i32 2 to i64
  %t63 = mul i64 %t62, 4
  %t64 = getelementptr inbounds i8, ptr %v43, i64 %t63
  %t65 = load i32, ptr %t64, align 4
  %t66 = add nsw i32 %t61, %t65
  ret i32 %t66
}

define dso_local i32 @"?constructors@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [4 x i8], align 4
  %m3 = alloca [4 x i8], align 4
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %m6 = alloca [4 x i8], align 4
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [4 x i8], align 4
  %m10 = alloca [4 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %m12 = alloca [4 x i8], align 4
  %m13 = alloca [4 x i8], align 4
  %m14 = alloca [4 x i8], align 4
  %m15 = alloca [4 x i8], align 4
  %m16 = alloca [4 x i8], align 4
  %m17 = alloca [4 x i8], align 4
  %m18 = alloca [4 x i8], align 4
  %m19 = alloca [4 x i8], align 4
  %v45 = alloca [20 x i8], align 4
  %v46 = alloca i32, align 4
  %v47 = alloca [20 x i8], align 4
  %t0 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m0, i32 2)
  %t1 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m0)
  %t2 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m1, i32 1)
  %t3 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m1)
  %t4 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %v45, i32 %t3, i32 %t1)
  call void @"??1Temp@@QEAA@XZ"(ptr %m1)
  call void @"??1Temp@@QEAA@XZ"(ptr %m0)
  %t5 = getelementptr inbounds i8, ptr %v45, i64 4
  %t6 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m2, i32 2)
  %t7 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m2)
  %t8 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m3, i32 1)
  %t9 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m3)
  %t10 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %t5, i32 %t9, i32 %t7)
  call void @"??1Temp@@QEAA@XZ"(ptr %m3)
  call void @"??1Temp@@QEAA@XZ"(ptr %m2)
  %t11 = getelementptr inbounds i8, ptr %v45, i64 8
  %t12 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m4, i32 2)
  %t13 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m4)
  %t14 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m5, i32 1)
  %t15 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m5)
  %t16 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %t11, i32 %t15, i32 %t13)
  call void @"??1Temp@@QEAA@XZ"(ptr %m5)
  call void @"??1Temp@@QEAA@XZ"(ptr %m4)
  %t17 = getelementptr inbounds i8, ptr %t11, i64 4
  %t18 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m6, i32 2)
  %t19 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m6)
  %t20 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m7, i32 1)
  %t21 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m7)
  %t22 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %t17, i32 %t21, i32 %t19)
  call void @"??1Temp@@QEAA@XZ"(ptr %m7)
  call void @"??1Temp@@QEAA@XZ"(ptr %m6)
  %t23 = call i32 @"?take@@YAHXZ"()
  store i32 %t23, ptr %v46, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v47, i8 0, i64 20, i1 false)
  %t24 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m8, i32 2)
  %t25 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m8)
  %t26 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m9, i32 1)
  %t27 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m9)
  %t28 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %v47, i32 %t27, i32 %t25)
  call void @"??1Temp@@QEAA@XZ"(ptr %m9)
  call void @"??1Temp@@QEAA@XZ"(ptr %m8)
  %t29 = getelementptr inbounds i8, ptr %v47, i64 4
  %t30 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m10, i32 2)
  %t31 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m10)
  %t32 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m11, i32 1)
  %t33 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m11)
  %t34 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %t29, i32 %t33, i32 %t31)
  call void @"??1Temp@@QEAA@XZ"(ptr %m11)
  call void @"??1Temp@@QEAA@XZ"(ptr %m10)
  %t35 = getelementptr inbounds i8, ptr %v47, i64 8
  %t36 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m12, i32 2)
  %t37 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m12)
  %t38 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m13, i32 1)
  %t39 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m13)
  %t40 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %t35, i32 %t39, i32 %t37)
  call void @"??1Temp@@QEAA@XZ"(ptr %m13)
  call void @"??1Temp@@QEAA@XZ"(ptr %m12)
  %t41 = getelementptr inbounds i8, ptr %t35, i64 4
  %t42 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m14, i32 2)
  %t43 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m14)
  %t44 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m15, i32 1)
  %t45 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m15)
  %t46 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %t41, i32 %t45, i32 %t43)
  call void @"??1Temp@@QEAA@XZ"(ptr %m15)
  call void @"??1Temp@@QEAA@XZ"(ptr %m14)
  %t47 = load i32, ptr %v46, align 4
  %t48 = mul nsw i32 %t47, 3
  %t49 = call i32 @"?take@@YAHXZ"()
  %t50 = add nsw i32 %t48, %t49
  store i32 %t50, ptr %v46, align 4
  %t51 = load atomic i32, ptr @"static.48.0.guard" unordered, align 4
  %t52 = call align 4 ptr @llvm.threadlocal.address.p0(ptr align 4 @_Init_thread_epoch)
  %t53 = load i32, ptr %t52, align 4
  %t54 = icmp sgt i32 %t51, %t53
  br i1 %t54, label %L1, label %L3, !prof !{!"branch_weights", i32 1, i32 2000}
L1:
  call void @_Init_thread_header(ptr @"static.48.0.guard")
  %t55 = load atomic i32, ptr @"static.48.0.guard" unordered, align 4
  %t56 = icmp eq i32 %t55, -1
  br i1 %t56, label %L2, label %L3
L2:
  %v48 = getelementptr inbounds i8, ptr @"static.48.0", i64 0
  %t57 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m16, i32 2)
  %t58 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m16)
  %t59 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m17, i32 1)
  %t60 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m17)
  %t61 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %v48, i32 %t60, i32 %t58)
  call void @"??1Temp@@QEAA@XZ"(ptr %m17)
  call void @"??1Temp@@QEAA@XZ"(ptr %m16)
  %t62 = getelementptr inbounds i8, ptr %v48, i64 4
  %t63 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m18, i32 2)
  %t64 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m18)
  %t65 = call ptr @"??0Temp@@QEAA@H@Z"(ptr %m19, i32 1)
  %t66 = call i32 @"?get@Temp@@QEBAHXZ"(ptr %m19)
  %t67 = call ptr @"??0Made@@QEAA@HH@Z"(ptr %t62, i32 %t66, i32 %t64)
  call void @"??1Temp@@QEAA@XZ"(ptr %m19)
  call void @"??1Temp@@QEAA@XZ"(ptr %m18)
  call void @_Init_thread_footer(ptr @"static.48.0.guard")
  br label %L3
L3:
  %t68 = load i32, ptr %v46, align 4
  %t69 = mul nsw i32 %t68, 3
  %t70 = call i32 @"?take@@YAHXZ"()
  %t71 = add nsw i32 %t69, %t70
  %t72 = getelementptr inbounds i8, ptr %v45, i64 4
  %t73 = load i32, ptr %t72, align 4
  %t74 = add nsw i32 %t71, %t73
  %t75 = getelementptr inbounds i8, ptr %v47, i64 8
  %t76 = sext i32 0 to i64
  %t77 = mul i64 %t76, 4
  %t78 = getelementptr inbounds i8, ptr %t75, i64 %t77
  %t79 = load i32, ptr %t78, align 4
  %t80 = add nsw i32 %t74, %t79
  %t81 = sext i32 1 to i64
  %t82 = mul i64 %t81, 4
  %t83 = getelementptr inbounds i8, ptr @"static.48.0", i64 %t82
  %t84 = load i32, ptr %t83, align 4
  %t85 = add nsw i32 %t80, %t84
  ret i32 %t85
}

define dso_local i32 @"?sizes@@YAHHH@Z"(i32 %a0, i32 %a1) {
L0:
  %v56 = alloca i32, align 4
  %v57 = alloca i32, align 4
  store i32 %a0, ptr %v56, align 4
  store i32 %a1, ptr %v57, align 4
  %t0 = load i32, ptr %v56, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v57, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

define internal i32 @"lambda.1"(ptr %closure, i8 %a0) {
L0:
  %v58 = alloca i8, align 1
  %v59 = alloca i8, align 1
  store i8 %a0, ptr %v58, align 1
  %t0 = load i8, ptr %v58, align 1
  store i8 %t0, ptr %v59, align 1
  ret i32 6
}

define internal i16 @"lambda.3"(ptr %closure, i32 %a0) {
L0:
  %v65 = alloca i32, align 4
  %v66 = alloca i16, align 2
  store i32 %a0, ptr %v65, align 4
  %t0 = trunc i32 9 to i16
  store i16 %t0, ptr %v66, align 2
  %t1 = load i16, ptr %v66, align 2
  ret i16 %t1
}

define internal i32 @"lambda.4"(ptr %closure, i32 %a0) {
L0:
  %v74 = alloca [4 x i8], align 4
  store i32 %a0, ptr %v74, align 4
  %t0 = call i32 @"?get@Which@@QEGBAHXZ"(ptr %v74)
  ret i32 %t0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [1 x i8], align 1
  %m1 = alloca [4 x i8], align 4
  %m2 = alloca [1 x i8], align 1
  %m3 = alloca [1 x i8], align 1
  %m4 = alloca [4 x i8], align 4
  %m5 = alloca [4 x i8], align 4
  %v77 = alloca i32, align 4
  %t0 = call i32 @"?lists@@YAHXZ"()
  store i32 %t0, ptr %v77, align 4
  %t1 = load i32, ptr %v77, align 4
  %t2 = mul nsw i32 %t1, 3
  %t3 = call i32 @"?constructors@@YAHXZ"()
  %t4 = add nsw i32 %t2, %t3
  store i32 %t4, ptr %v77, align 4
  %t5 = load i32, ptr %v77, align 4
  %t6 = mul nsw i32 %t5, 3
  %t7 = call i32 @"lambda.1"(ptr %m0, i8 97)
  %t8 = call i32 @"?sizes@@YAHHH@Z"(i32 10, i32 %t7)
  %t9 = add nsw i32 %t6, %t8
  call void @llvm.memset.p0.i64(ptr align 4 %m1, i8 0, i64 4, i1 false)
  %t10 = call i16 @"lambda.3"(ptr %m2, i32 3)
  %t11 = sext i16 %t10 to i32
  store i32 %t11, ptr %m1, align 4
  %t12 = load i32, ptr %m1, align 4
  %t13 = add nsw i32 %t9, %t12
  call void @llvm.memset.p0.i64(ptr align 4 %m4, i8 0, i64 4, i1 false)
  store i32 2, ptr %m4, align 4
  %t14 = load i32, ptr %m4, align 4
  %t15 = call i32 @"lambda.4"(ptr %m3, i32 %t14)
  call void @llvm.memset.p0.i64(ptr align 4 %m5, i8 0, i64 4, i1 false)
  store i32 1, ptr %m5, align 4
  %t16 = call i32 @"?get@Which@@QEHAAHXZ"(ptr %m5)
  %t17 = call i32 @"?constant@@YAHHH@Z"(i32 %t16, i32 %t15)
  %t18 = add nsw i32 %t13, %t17
  ret i32 %t18
}

define linkonce_odr dso_local ptr @"??0Temp@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v15 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v15, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v15, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?log@@3HA", align 4
  %t4 = mul nsw i32 %t3, 7
  %t5 = load ptr, ptr %this.addr, align 8
  %t6 = load i32, ptr %t5, align 4
  %t7 = add nsw i32 %t4, %t6
  store i32 %t7, ptr @"?log@@3HA", align 4
  %t8 = load ptr, ptr %this.addr, align 8
  ret ptr %t8
}

$"??0Temp@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local i32 @"?get@Temp@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@Temp@@QEBAHXZ" = comdat any

define linkonce_odr dso_local ptr @"??0Made@@QEAA@HH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v22 = alloca i32, align 4
  %v23 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v22, align 4
  store i32 %a1, ptr %v23, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v22, align 4
  %t3 = mul nsw i32 %t2, 3
  %t4 = load i32, ptr %v23, align 4
  %t5 = add nsw i32 %t3, %t4
  store i32 %t5, ptr %t1, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Made@@QEAA@HH@Z" = comdat any

define linkonce_odr dso_local void @"??1Temp@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?log@@3HA", align 4
  %t1 = mul nsw i32 %t0, 5
  %t2 = load ptr, ptr %this.addr, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr @"?log@@3HA", align 4
  br label %L1
L1:
  %t5 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Temp@@QEAA@XZ" = comdat any

define internal i32 @"?take@@YAHXZ"() {
L0:
  %v38 = alloca i32, align 4
  %t0 = load i32, ptr @"?log@@3HA", align 4
  store i32 %t0, ptr %v38, align 4
  store i32 0, ptr @"?log@@3HA", align 4
  %t1 = load i32, ptr %v38, align 4
  ret i32 %t1
}

define linkonce_odr dso_local i32 @"?get@Which@@QEGBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  ret i32 %t1
}

$"?get@Which@@QEGBAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?get@Which@@QEHAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  ret i32 %t2
}

$"?get@Which@@QEHAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?constant@@YAHHH@Z"(i32 %a0, i32 %a1) comdat {
L0:
  %v72 = alloca i32, align 4
  %v73 = alloca i32, align 4
  store i32 %a0, ptr %v72, align 4
  store i32 %a1, ptr %v73, align 4
  %t0 = load i32, ptr %v72, align 4
  %t1 = mul nsw i32 %t0, 10
  %t2 = load i32, ptr %v73, align 4
  %t3 = add nsw i32 %t1, %t2
  ret i32 %t3
}

$"?constant@@YAHHH@Z" = comdat any

@_Init_thread_epoch = external thread_local global i32, align 4

declare dso_local void @_Init_thread_header(ptr)

declare dso_local void @_Init_thread_footer(ptr)

declare nonnull ptr @llvm.threadlocal.address.p0(ptr nonnull)

@"static.48.0" = internal global [8 x i8] zeroinitializer, align 4

@"static.48.0.guard" = internal global i32 0, align 4

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

