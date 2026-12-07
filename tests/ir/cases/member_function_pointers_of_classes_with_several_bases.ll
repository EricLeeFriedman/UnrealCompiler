target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local void @"?pick@@YAP8MpC@@EAAHXZH@Z"(ptr sret([16 x i8]) align 8 %ret, i32 %a0) {
L0:
  %v25 = alloca i32, align 4
  store i32 %a0, ptr %v25, align 4
  %t0 = load i32, ptr %v25, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %L1, label %L2
L1:
  store { ptr, i32 } { ptr @"?fc@MpC@@QEAAHXZ", i32 0 }, ptr %ret, align 8
  ret void
L2:
  %t2 = load i32, ptr %v25, align 4
  %t3 = icmp eq i32 %t2, 1
  br i1 %t3, label %L3, label %L4
L3:
  %t4 = insertvalue { ptr, i32 } zeroinitializer, ptr @"?fb@MpB@@QEAAHXZ", 0
  %t5 = extractvalue { ptr, i32 } %t4, 0
  %t6 = extractvalue { ptr, i32 } %t4, 1
  %t7 = add i32 %t6, 16
  %t8 = insertvalue { ptr, i32 } %t4, i32 %t7, 1
  %t9 = icmp eq ptr %t5, null
  %t10 = select i1 %t9, { ptr, i32 } zeroinitializer, { ptr, i32 } %t8
  store { ptr, i32 } %t10, ptr %ret, align 8
  ret void
L4:
  %t11 = insertvalue { ptr, i32 } zeroinitializer, ptr @"?fa@MpA@@QEAAHXZ", 0
  store { ptr, i32 } %t11, ptr %ret, align 8
  ret void
}

define dso_local i32 @"?call@@YAHPEAUMpC@@P81@EAAHXZ@Z"(ptr %a0, ptr %a1) {
L0:
  %v27 = alloca ptr, align 8
  %v28 = alloca ptr, align 8
  store ptr %a0, ptr %v27, align 8
  store ptr %a1, ptr %v28, align 8
  %t0 = load ptr, ptr %v27, align 8
  %t1 = load ptr, ptr %v28, align 8
  %t2 = load { ptr, i32 }, ptr %t1, align 8
  %t3 = extractvalue { ptr, i32 } %t2, 0
  %t4 = extractvalue { ptr, i32 } %t2, 1
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  %t7 = call i32 %t3(ptr %t6)
  ret i32 %t7
}

define dso_local i32 @"?callr@@YAHAEAUMpC@@P81@EAAHXZ@Z"(ptr %a0, ptr %a1) {
L0:
  %v30 = alloca ptr, align 8
  %v31 = alloca ptr, align 8
  store ptr %a0, ptr %v30, align 8
  store ptr %a1, ptr %v31, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load ptr, ptr %v31, align 8
  %t2 = load { ptr, i32 }, ptr %t1, align 8
  %t3 = extractvalue { ptr, i32 } %t2, 0
  %t4 = extractvalue { ptr, i32 } %t2, 1
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  %t7 = call i32 %t3(ptr %t6)
  ret i32 %t7
}

define dso_local zeroext i1 @"?same@@YA_NP8MpC@@EAAHXZ0@Z"(ptr %a0, ptr %a1) {
L0:
  %v33 = alloca ptr, align 8
  %v34 = alloca ptr, align 8
  store ptr %a0, ptr %v33, align 8
  store ptr %a1, ptr %v34, align 8
  %t0 = load ptr, ptr %v33, align 8
  %t1 = load { ptr, i32 }, ptr %t0, align 8
  %t2 = load ptr, ptr %v34, align 8
  %t3 = load { ptr, i32 }, ptr %t2, align 8
  %t4 = extractvalue { ptr, i32 } %t1, 0
  %t5 = extractvalue { ptr, i32 } %t3, 0
  %t6 = extractvalue { ptr, i32 } %t1, 1
  %t7 = extractvalue { ptr, i32 } %t3, 1
  %t8 = icmp eq ptr %t4, %t5
  %t9 = icmp eq ptr %t4, null
  %t10 = icmp eq i32 %t6, %t7
  %t11 = or i1 %t9, %t10
  %t12 = and i1 %t8, %t11
  ret i1 %t12
}

define dso_local zeroext i1 @"?isnull@@YA_NP8MpC@@EAAHXZ@Z"(ptr %a0) {
L0:
  %v36 = alloca ptr, align 8
  store ptr %a0, ptr %v36, align 8
  %t0 = load ptr, ptr %v36, align 8
  %t1 = load { ptr, i32 }, ptr %t0, align 8
  %t2 = extractvalue { ptr, i32 } %t1, 0
  %t3 = icmp ne ptr %t2, null
  %t4 = xor i1 %t3, true
  ret i1 %t4
}

define dso_local void @"?nul@@YAP8MpC@@EAAHXZXZ"(ptr sret([16 x i8]) align 8 %ret) {
L0:
  store { ptr, i32 } zeroinitializer, ptr %ret, align 8
  ret void
}

define dso_local i32 @"?simple@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %m6 = alloca [16 x i8], align 8
  %m7 = alloca [16 x i8], align 8
  %m8 = alloca [16 x i8], align 8
  %m9 = alloca [16 x i8], align 8
  %m10 = alloca [16 x i8], align 8
  %m11 = alloca [16 x i8], align 8
  %m12 = alloca [16 x i8], align 8
  %m13 = alloca [16 x i8], align 8
  %v40 = alloca [24 x i8], align 8
  %v41 = alloca { ptr, i32 }, align 8
  %v42 = alloca i32, align 4
  %v43 = alloca [2 x { ptr, i32 }], align 8
  store ptr @"??_7MpA@@6B@", ptr %v40, align 8
  %t0 = getelementptr inbounds i8, ptr %v40, i64 16
  store ptr @"??_7MpC@@6B@", ptr %v40, align 8
  %t1 = getelementptr inbounds i8, ptr %v40, i64 8
  store i32 1, ptr %t1, align 4
  %t2 = getelementptr inbounds i8, ptr %v40, i64 16
  store i32 2, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v40, i64 20
  store i32 3, ptr %t3, align 4
  call void @"?pick@@YAP8MpC@@EAAHXZH@Z"(ptr sret([16 x i8]) align 8 %m0, i32 1)
  %t4 = load { ptr, i32 }, ptr %m0, align 8
  store { ptr, i32 } %t4, ptr %v41, align 8
  call void @"?pick@@YAP8MpC@@EAAHXZH@Z"(ptr sret([16 x i8]) align 8 %m2, i32 0)
  %t5 = load { ptr, i32 }, ptr %m2, align 8
  store { ptr, i32 } %t5, ptr %m1, align 8
  %t6 = call i32 @"?call@@YAHPEAUMpC@@P81@EAAHXZ@Z"(ptr %v40, ptr %m1)
  %t7 = load { ptr, i32 }, ptr %v41, align 8
  store { ptr, i32 } %t7, ptr %m3, align 8
  %t8 = call i32 @"?call@@YAHPEAUMpC@@P81@EAAHXZ@Z"(ptr %v40, ptr %m3)
  %t9 = mul nsw i32 %t8, 10
  %t10 = add nsw i32 %t6, %t9
  call void @"?pick@@YAP8MpC@@EAAHXZH@Z"(ptr sret([16 x i8]) align 8 %m5, i32 2)
  %t11 = load { ptr, i32 }, ptr %m5, align 8
  store { ptr, i32 } %t11, ptr %m4, align 8
  %t12 = call i32 @"?callr@@YAHAEAUMpC@@P81@EAAHXZ@Z"(ptr %v40, ptr %m4)
  %t13 = mul nsw i32 %t12, 1000
  %t14 = add nsw i32 %t10, %t13
  store i32 %t14, ptr %v42, align 4
  call void @"?pick@@YAP8MpC@@EAAHXZH@Z"(ptr sret([16 x i8]) align 8 %m7, i32 1)
  %t15 = load { ptr, i32 }, ptr %m7, align 8
  store { ptr, i32 } %t15, ptr %m6, align 8
  %t16 = load { ptr, i32 }, ptr %v41, align 8
  store { ptr, i32 } %t16, ptr %m8, align 8
  %t17 = call zeroext i1 @"?same@@YA_NP8MpC@@EAAHXZ0@Z"(ptr %m6, ptr %m8)
  %t18 = zext i1 %t17 to i32
  %t19 = mul nsw i32 %t18, 10000
  call void @"?pick@@YAP8MpC@@EAAHXZH@Z"(ptr sret([16 x i8]) align 8 %m10, i32 0)
  %t20 = load { ptr, i32 }, ptr %m10, align 8
  store { ptr, i32 } %t20, ptr %m9, align 8
  %t21 = load { ptr, i32 }, ptr %v41, align 8
  store { ptr, i32 } %t21, ptr %m11, align 8
  %t22 = call zeroext i1 @"?same@@YA_NP8MpC@@EAAHXZ0@Z"(ptr %m9, ptr %m11)
  %t23 = zext i1 %t22 to i32
  %t24 = mul nsw i32 %t23, 100000
  %t25 = add nsw i32 %t19, %t24
  call void @"?nul@@YAP8MpC@@EAAHXZXZ"(ptr sret([16 x i8]) align 8 %m13)
  %t26 = load { ptr, i32 }, ptr %m13, align 8
  store { ptr, i32 } %t26, ptr %m12, align 8
  %t27 = call zeroext i1 @"?isnull@@YA_NP8MpC@@EAAHXZ@Z"(ptr %m12)
  %t28 = zext i1 %t27 to i32
  %t29 = mul nsw i32 %t28, 1000000
  %t30 = add nsw i32 %t25, %t29
  %t31 = load { ptr, i32 }, ptr %v41, align 8
  %t32 = extractvalue { ptr, i32 } %t31, 0
  %t33 = extractvalue { ptr, i32 } zeroinitializer, 0
  %t34 = extractvalue { ptr, i32 } %t31, 1
  %t35 = extractvalue { ptr, i32 } zeroinitializer, 1
  %t36 = icmp eq ptr %t32, %t33
  %t37 = icmp eq ptr %t32, null
  %t38 = icmp eq i32 %t34, %t35
  %t39 = or i1 %t37, %t38
  %t40 = and i1 %t36, %t39
  %t41 = xor i1 %t40, true
  %t42 = zext i1 %t41 to i32
  %t43 = mul nsw i32 %t42, 10000000
  %t44 = add nsw i32 %t30, %t43
  %t45 = load i32, ptr %v42, align 4
  %t46 = add nsw i32 %t45, %t44
  store i32 %t46, ptr %v42, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v43, i8 0, i64 32, i1 false)
  store { ptr, i32 } { ptr @"?fc@MpC@@QEAAHXZ", i32 0 }, ptr %v43, align 8
  %t47 = getelementptr inbounds i8, ptr %v43, i64 16
  %t48 = insertvalue { ptr, i32 } zeroinitializer, ptr @"?fb@MpB@@QEAAHXZ", 0
  %t49 = extractvalue { ptr, i32 } %t48, 0
  %t50 = extractvalue { ptr, i32 } %t48, 1
  %t51 = add i32 %t50, 16
  %t52 = insertvalue { ptr, i32 } %t48, i32 %t51, 1
  %t53 = icmp eq ptr %t49, null
  %t54 = select i1 %t53, { ptr, i32 } zeroinitializer, { ptr, i32 } %t52
  store { ptr, i32 } %t54, ptr %t47, align 8
  %t55 = sext i32 1 to i64
  %t56 = mul i64 %t55, 16
  %t57 = getelementptr inbounds i8, ptr %v43, i64 %t56
  %t58 = load { ptr, i32 }, ptr %t57, align 8
  %t59 = extractvalue { ptr, i32 } %t58, 0
  %t60 = extractvalue { ptr, i32 } %t58, 1
  %t61 = sext i32 %t60 to i64
  %t62 = getelementptr inbounds i8, ptr %v40, i64 %t61
  %t63 = call i32 %t59(ptr %t62)
  %t64 = icmp eq i32 %t63, 102
  br i1 %t64, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t65 = phi i32 [ 100000000, %L1 ], [ 0, %L2 ]
  %t66 = load i32, ptr %v42, align 4
  %t67 = add nsw i32 %t66, %t65
  store i32 %t67, ptr %v42, align 4
  %t68 = load i32, ptr %v42, align 4
  %t69 = getelementptr inbounds i8, ptr %v40, i64 16
  call void @"??1MpA@@UEAA@XZ"(ptr %v40)
  ret i32 %t68
}

define dso_local void @"?conv@@YAP8MvC@@EAAHXZP8MvB@@EAAHXZ@Z"(ptr sret([16 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v63 = alloca ptr, align 8
  store ptr %a0, ptr %v63, align 8
  %t0 = load ptr, ptr %v63, align 8
  %t1 = insertvalue { ptr, i32 } zeroinitializer, ptr %t0, 0
  %t2 = extractvalue { ptr, i32 } %t1, 0
  %t3 = extractvalue { ptr, i32 } %t1, 1
  %t4 = add i32 %t3, 16
  %t5 = insertvalue { ptr, i32 } %t1, i32 %t4, 1
  %t6 = icmp eq ptr %t2, null
  %t7 = select i1 %t6, { ptr, i32 } zeroinitializer, { ptr, i32 } %t5
  store { ptr, i32 } %t7, ptr %ret, align 8
  ret void
}

define dso_local ptr @"?back@@YAP8MvB@@EAAHXZP8MvC@@EAAHXZ@Z"(ptr %a0) {
L0:
  %v65 = alloca ptr, align 8
  store ptr %a0, ptr %v65, align 8
  %t0 = load ptr, ptr %v65, align 8
  %t1 = load { ptr, i32 }, ptr %t0, align 8
  %t2 = extractvalue { ptr, i32 } %t1, 0
  ret ptr %t2
}

define dso_local void @"?make@@YA?AUMvHolder@@P8MvC@@EAAHXZ@Z"(ptr sret([24 x i8]) align 8 %ret, ptr %a0) {
L0:
  %v77 = alloca ptr, align 8
  %v79 = alloca [24 x i8], align 8
  store ptr %a0, ptr %v77, align 8
  %t0 = load ptr, ptr %v77, align 8
  %t1 = load { ptr, i32 }, ptr %t0, align 8
  store { ptr, i32 } %t1, ptr %v79, align 8
  %t2 = getelementptr inbounds i8, ptr %v79, i64 16
  store i32 5, ptr %t2, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v79, i64 24, i1 false)
  ret void
}

define dso_local i32 @"?virtuals@@YAHXZ"() {
L0:
  %m0 = alloca [16 x i8], align 8
  %m1 = alloca [16 x i8], align 8
  %m2 = alloca [16 x i8], align 8
  %m3 = alloca [16 x i8], align 8
  %m4 = alloca [16 x i8], align 8
  %m5 = alloca [16 x i8], align 8
  %v81 = alloca [40 x i8], align 8
  %v82 = alloca { ptr, i32 }, align 8
  %v83 = alloca { ptr, i32 }, align 8
  %v84 = alloca ptr, align 8
  %v85 = alloca i32, align 4
  %v86 = alloca [24 x i8], align 8
  %v87 = alloca { ptr, i32 }, align 8
  %v88 = alloca ptr, align 8
  store ptr @"??_7MvA@@6B@", ptr %v81, align 8
  %t0 = getelementptr inbounds i8, ptr %v81, i64 16
  store ptr @"??_7MvB@@6B@", ptr %t0, align 8
  store ptr @"??_7MvC@@6BMvA@@@", ptr %v81, align 8
  %t1 = getelementptr inbounds i8, ptr %v81, i64 16
  store ptr @"??_7MvC@@6BMvB@@@", ptr %t1, align 8
  %t2 = getelementptr inbounds i8, ptr %v81, i64 8
  store i32 1, ptr %t2, align 4
  %t3 = getelementptr inbounds i8, ptr %v81, i64 24
  store i32 2, ptr %t3, align 4
  %t4 = getelementptr inbounds i8, ptr %v81, i64 32
  store i32 3, ptr %t4, align 4
  store { ptr, i32 } { ptr @"??_9MvC@@$BA@AA", i32 16 }, ptr %v82, align 8
  call void @"?conv@@YAP8MvC@@EAAHXZP8MvB@@EAAHXZ@Z"(ptr sret([16 x i8]) align 8 %m0, ptr @"?fb@MvB@@QEAAHXZ")
  %t5 = load { ptr, i32 }, ptr %m0, align 8
  store { ptr, i32 } %t5, ptr %v83, align 8
  store ptr null, ptr %v84, align 8
  %t6 = load { ptr, i32 }, ptr %v82, align 8
  %t7 = extractvalue { ptr, i32 } %t6, 0
  %t8 = extractvalue { ptr, i32 } %t6, 1
  %t9 = sext i32 %t8 to i64
  %t10 = getelementptr inbounds i8, ptr %v81, i64 %t9
  %t11 = call i32 %t7(ptr %t10)
  %t12 = load { ptr, i32 }, ptr %v83, align 8
  %t13 = extractvalue { ptr, i32 } %t12, 0
  %t14 = extractvalue { ptr, i32 } %t12, 1
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds i8, ptr %v81, i64 %t15
  %t17 = call i32 %t13(ptr %t16)
  %t18 = mul nsw i32 %t17, 1000
  %t19 = add nsw i32 %t11, %t18
  store i32 %t19, ptr %v85, align 4
  call void @"?conv@@YAP8MvC@@EAAHXZP8MvB@@EAAHXZ@Z"(ptr sret([16 x i8]) align 8 %m2, ptr @"??_9MvB@@$BA@AA")
  %t20 = load { ptr, i32 }, ptr %m2, align 8
  store { ptr, i32 } %t20, ptr %m1, align 8
  %t21 = call i32 @"??$invoke@UMvC@@P81@EAAHXZ@@YAHPEAUMvC@@P80@EAAHXZ@Z"(ptr %v81, ptr %m1)
  %t22 = mul nsw i32 %t21, 1000000
  %t23 = load i32, ptr %v85, align 4
  %t24 = add nsw i32 %t23, %t22
  store i32 %t24, ptr %v85, align 4
  %t25 = insertvalue { ptr, i32 } zeroinitializer, ptr @"??_9MvA@@$BA@AA", 0
  store { ptr, i32 } %t25, ptr %m3, align 8
  call void @"?make@@YA?AUMvHolder@@P8MvC@@EAAHXZ@Z"(ptr sret([24 x i8]) align 8 %v86, ptr %m3)
  %t26 = load { ptr, i32 }, ptr %v86, align 8
  %t27 = extractvalue { ptr, i32 } %t26, 0
  %t28 = extractvalue { ptr, i32 } %t26, 1
  %t29 = sext i32 %t28 to i64
  %t30 = getelementptr inbounds i8, ptr %v81, i64 %t29
  %t31 = call i32 %t27(ptr %t30)
  %t32 = mul nsw i32 %t31, 10
  %t33 = srem i32 %t32, 100
  %t34 = getelementptr inbounds i8, ptr %v86, i64 16
  %t35 = load i32, ptr %t34, align 4
  %t36 = add nsw i32 %t33, %t35
  %t37 = load i32, ptr %v85, align 4
  %t38 = add nsw i32 %t37, %t36
  store i32 %t38, ptr %v85, align 4
  %t39 = load ptr, ptr %v84, align 8
  call void @"?conv@@YAP8MvC@@EAAHXZP8MvB@@EAAHXZ@Z"(ptr sret([16 x i8]) align 8 %m4, ptr %t39)
  %t40 = load { ptr, i32 }, ptr %m4, align 8
  %t41 = extractvalue { ptr, i32 } %t40, 0
  %t42 = extractvalue { ptr, i32 } zeroinitializer, 0
  %t43 = extractvalue { ptr, i32 } %t40, 1
  %t44 = extractvalue { ptr, i32 } zeroinitializer, 1
  %t45 = icmp eq ptr %t41, %t42
  %t46 = icmp eq ptr %t41, null
  %t47 = icmp eq i32 %t43, %t44
  %t48 = or i1 %t46, %t47
  %t49 = and i1 %t45, %t48
  br i1 %t49, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t50 = phi i32 [ 0, %L1 ], [ 5000000, %L2 ]
  %t51 = load i32, ptr %v85, align 4
  %t52 = add nsw i32 %t51, %t50
  store i32 %t52, ptr %v85, align 4
  store { ptr, i32 } { ptr @"?fc@MvC@@QEAAHH@Z", i32 0 }, ptr %v87, align 8
  %t53 = load { ptr, i32 }, ptr %v87, align 8
  %t54 = extractvalue { ptr, i32 } %t53, 0
  %t55 = extractvalue { ptr, i32 } %t53, 1
  %t56 = sext i32 %t55 to i64
  %t57 = getelementptr inbounds i8, ptr %v81, i64 %t56
  %t58 = call i32 %t54(ptr %t57, i32 4)
  %t59 = mul nsw i32 %t58, 100000000
  %t60 = sdiv i32 %t59, 10000000
  %t61 = load i32, ptr %v85, align 4
  %t62 = add nsw i32 %t61, %t60
  store i32 %t62, ptr %v85, align 4
  %t63 = icmp eq ptr %v81, null
  %t64 = getelementptr inbounds i8, ptr %v81, i64 16
  %t65 = select i1 %t63, ptr null, ptr %t64
  store ptr %t65, ptr %v88, align 8
  %t66 = load ptr, ptr %v88, align 8
  %t67 = load { ptr, i32 }, ptr %v83, align 8
  store { ptr, i32 } %t67, ptr %m5, align 8
  %t68 = call ptr @"?back@@YAP8MvB@@EAAHXZP8MvC@@EAAHXZ@Z"(ptr %m5)
  %t69 = call i32 %t68(ptr %t66)
  %t70 = icmp eq i32 %t69, 202
  br i1 %t70, label %L4, label %L5
L4:
  br label %L6
L5:
  br label %L6
L6:
  %t71 = phi i32 [ 0, %L4 ], [ 1, %L5 ]
  %t72 = load i32, ptr %v85, align 4
  %t73 = add nsw i32 %t72, %t71
  store i32 %t73, ptr %v85, align 4
  %t74 = load i32, ptr %v85, align 4
  ret i32 %t74
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?simple@@YAHXZ"()
  %t1 = call i32 @"?virtuals@@YAHXZ"()
  %t2 = sub nsw i32 %t0, %t1
  ret i32 %t2
}

define linkonce_odr dso_local i32 @"?fc@MpC@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 20
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?fc@MpC@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?fb@MpB@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 100
  ret i32 %t2
}

$"?fb@MpB@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?fa@MpA@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  ret i32 %t2
}

$"?fa@MpA@@QEAAHXZ" = comdat any

define linkonce_odr dso_local void @"??1MpA@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7MpA@@6B@", ptr %t0, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1MpA@@UEAA@XZ" = comdat any

define linkonce_odr dso_local i32 @"?fb@MvB@@QEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 200
  ret i32 %t3
}

$"?fb@MvB@@QEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"??$invoke@UMvC@@P81@EAAHXZ@@YAHPEAUMvC@@P80@EAAHXZ@Z"(ptr %a0, ptr %a1) comdat {
L0:
  %v69 = alloca ptr, align 8
  %v70 = alloca ptr, align 8
  store ptr %a0, ptr %v69, align 8
  store ptr %a1, ptr %v70, align 8
  %t0 = load ptr, ptr %v69, align 8
  %t1 = load ptr, ptr %v70, align 8
  %t2 = load { ptr, i32 }, ptr %t1, align 8
  %t3 = extractvalue { ptr, i32 } %t2, 0
  %t4 = extractvalue { ptr, i32 } %t2, 1
  %t5 = sext i32 %t4 to i64
  %t6 = getelementptr inbounds i8, ptr %t0, i64 %t5
  %t7 = call i32 %t3(ptr %t6)
  ret i32 %t7
}

$"??$invoke@UMvC@@P81@EAAHXZ@@YAHPEAUMvC@@P80@EAAHXZ@Z" = comdat any

define linkonce_odr dso_local i32 @"?fc@MvC@@QEAAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v57 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v57, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i32, ptr %t1, align 4
  %t3 = load i32, ptr %v57, align 4
  %t4 = add nsw i32 %t2, %t3
  ret i32 %t4
}

$"?fc@MvC@@QEAAHH@Z" = comdat any

@"??_7MpA@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GMpA@@UEAAPEAXI@Z"], comdat, align 8

$"??_7MpA@@6B@" = comdat any

@"??_7MpC@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GMpC@@UEAAPEAXI@Z"], comdat, align 8

$"??_7MpC@@6B@" = comdat any

@"??_7MvA@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?va@MvA@@UEAAHXZ"], comdat, align 8

$"??_7MvA@@6B@" = comdat any

@"??_7MvB@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?vb@MvB@@UEAAHXZ"], comdat, align 8

$"??_7MvB@@6B@" = comdat any

@"??_7MvC@@6BMvA@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?va@MvA@@UEAAHXZ"], comdat, align 8

$"??_7MvC@@6BMvA@@@" = comdat any

@"??_7MvC@@6BMvB@@@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"?vb@MvC@@UEAAHXZ"], comdat, align 8

$"??_7MvC@@6BMvB@@@" = comdat any

define linkonce_odr dso_local ptr @"??_GMpA@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1MpA@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 16)
  br label %L2
L2:
  ret ptr %this
}

$"??_GMpA@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GMpC@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  %t0 = getelementptr inbounds i8, ptr %this, i64 16
  call void @"??1MpA@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3@YAXPEAX_K@Z"(ptr %this, i64 24)
  br label %L2
L2:
  ret ptr %this
}

$"??_GMpC@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local i32 @"?va@MvA@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 7
  ret i32 %t3
}

$"?va@MvA@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?vb@MvB@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 100
  ret i32 %t3
}

$"?vb@MvB@@UEAAHXZ" = comdat any

define linkonce_odr dso_local i32 @"?vb@MvC@@UEAAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %this.start = getelementptr inbounds i8, ptr %this, i64 -16
  store ptr %this.start, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = getelementptr inbounds i8, ptr %t0, i64 32
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 300
  ret i32 %t3
}

$"?vb@MvC@@UEAAHXZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

$"??_9MvC@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9MvC@@$BA@AA"(ptr %this, ...) comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

$"??_9MvB@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9MvB@@$BA@AA"(ptr %this, ...) comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

$"??_9MvA@@$BA@AA" = comdat any

define linkonce_odr dso_local void @"??_9MvA@@$BA@AA"(ptr %this, ...) comdat {
L0:
  %table = load ptr, ptr %this, align 8
  %place = getelementptr inbounds ptr, ptr %table, i64 0
  %function = load ptr, ptr %place, align 8
  musttail call void (ptr, ...) %function(ptr %this, ...)
  ret void
}

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

