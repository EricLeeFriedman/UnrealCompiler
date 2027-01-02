target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = internal global i32 0, align 4

@"?ended@@3HA" = internal global i32 0, align 4

@"?own@@3HA" = internal global i32 0, align 4

@"?room@@3PADA" = internal global [256 x i8] zeroinitializer, align 16

@"?empty@@3_NA" = internal global i8 0, align 1

define dso_local ptr @"??2@YAPEAX_KAEBURoom@@@Z"(i64 %a0, ptr %a1) {
L0:
  %v23 = alloca i64, align 8
  %v24 = alloca ptr, align 8
  store i64 %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load i8, ptr @"?empty@@3_NA", align 1
  %t1 = trunc i8 %t0 to i1
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi ptr [ null, %L1 ], [ @"?room@@3PADA", %L2 ]
  ret ptr %t2
}

define dso_local void @"??3@YAXPEAXAEBURoom@@@Z"(ptr %a0, ptr %a1) {
L0:
  %v26 = alloca ptr, align 8
  %v27 = alloca ptr, align 8
  store ptr %a0, ptr %v26, align 8
  store ptr %a1, ptr %v27, align 8
  ret void
}

define dso_local ptr @"??_U@YAPEAX_KAEBURoom@@H@Z"(i64 %a0, ptr %a1, i32 %a2) {
L0:
  %v29 = alloca i64, align 8
  %v30 = alloca ptr, align 8
  %v31 = alloca i32, align 4
  store i64 %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  store i32 %a2, ptr %v31, align 4
  %t0 = load i8, ptr @"?empty@@3_NA", align 1
  %t1 = trunc i8 %t0 to i1
  br i1 %t1, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t2 = phi ptr [ null, %L1 ], [ @"?room@@3PADA", %L2 ]
  ret ptr %t2
}

define dso_local i32 @"?placed@@YAH_N@Z"(i1 zeroext %a0) {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [1 x i8], align 1
  store i8 0, ptr %m1, align 1
  %m2 = alloca [8 x i8], align 8
  %v81 = alloca i8, align 1
  %v83 = alloca [1 x i8], align 1
  %v84 = alloca ptr, align 8
  %v85 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  %v87 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %v89 = alloca i32, align 4
  %t0 = zext i1 %a0 to i8
  store i8 %t0, ptr %v81, align 1
  %t1 = load i8, ptr %v81, align 1
  %t2 = trunc i8 %t1 to i1
  %t3 = zext i1 %t2 to i8
  store i8 %t3, ptr @"?empty@@3_NA", align 1
  store i32 0, ptr @"?own@@3HA", align 4
  %t4 = load i32, ptr @"?own@@3HA", align 4
  store i32 %t4, ptr @"?ended@@3HA", align 4
  %t5 = load i32, ptr @"?ended@@3HA", align 4
  store i32 %t5, ptr @"?made@@3HA", align 4
  %t6 = call ptr @"??2@YAPEAX_KAEBURoom@@@Z"(i64 4, ptr %v83)
  %t7 = icmp ne ptr %t6, null
  br i1 %t7, label %L1, label %L2
L1:
  %t8 = call ptr @"??0Thing@@QEAA@H@Z"(ptr %t6, i32 3)
  br label %L2
L2:
  store ptr %t6, ptr %v84, align 8
  %t9 = call ptr @"??2@YAPEAX_KAEBURoom@@@Z"(i64 4, ptr %v83)
  %t10 = icmp ne ptr %t9, null
  br i1 %t10, label %L3, label %L4
L3:
  %t11 = call ptr @"??0Text@@QEAA@H@Z"(ptr %m0, i32 4)
  store i8 1, ptr %m1, align 1
  %t12 = call ptr @"??0Thing@@QEAA@AEBUText@@@Z"(ptr %t9, ptr %m0)
  br label %L4
L4:
  store ptr %t9, ptr %v85, align 8
  %t13 = load i8, ptr %m1, align 1
  %t14 = icmp ne i8 %t13, 0
  br i1 %t14, label %L5, label %L6
L5:
  call void @"??1Text@@QEAA@XZ"(ptr %m0)
  store i8 0, ptr %m1, align 1
  br label %L6
L6:
  %t15 = call ptr @"??2@YAPEAX_KAEBURoom@@@Z"(i64 4, ptr %v83)
  %t16 = icmp ne ptr %t15, null
  br i1 %t16, label %L7, label %L8
L7:
  store i32 5, ptr %t15, align 4
  br label %L8
L8:
  store ptr %t15, ptr %v86, align 8
  %t17 = call i32 @"?count@@YAHH@Z"(i32 3)
  %t18 = sext i32 %t17 to i64
  %t19 = mul i64 %t18, 4
  %t20 = icmp ugt i64 %t18, 4611686018427387903
  %t21 = select i1 %t20, i64 -1, i64 %t19
  %t22 = call ptr @"??_U@YAPEAX_KAEBURoom@@H@Z"(i64 %t21, ptr %v83, i32 1)
  %t23 = icmp ne ptr %t22, null
  br i1 %t23, label %L9, label %L10
L9:
  store i64 0, ptr %m2, align 8
  br label %L11
L11:
  %t24 = load i64, ptr %m2, align 8
  %t25 = icmp ult i64 %t24, %t18
  br i1 %t25, label %L12, label %L13
L12:
  %t26 = getelementptr inbounds [4 x i8], ptr %t22, i64 %t24
  %t27 = call ptr @"??0Thing@@QEAA@XZ"(ptr %t26)
  %t28 = add i64 %t24, 1
  store i64 %t28, ptr %m2, align 8
  br label %L11
L13:
  br label %L10
L10:
  store ptr %t22, ptr %v87, align 8
  %t29 = call ptr @"??2Owned@@SAPEAX_K@Z"(i64 4)
  %t30 = icmp ne ptr %t29, null
  br i1 %t30, label %L14, label %L15
L14:
  %t31 = call ptr @"??0Owned@@QEAA@H@Z"(ptr %t29, i32 6)
  br label %L15
L15:
  store ptr %t29, ptr %v88, align 8
  %t32 = load ptr, ptr %v84, align 8
  %t33 = icmp ne ptr %t32, null
  %t34 = load ptr, ptr %v85, align 8
  %t35 = icmp ne ptr %t34, null
  %t36 = zext i1 %t35 to i32
  %t37 = mul nsw i32 %t36, 2
  %t38 = zext i1 %t33 to i32
  %t39 = add nsw i32 %t38, %t37
  %t40 = load ptr, ptr %v86, align 8
  %t41 = icmp ne ptr %t40, null
  %t42 = zext i1 %t41 to i32
  %t43 = mul nsw i32 %t42, 4
  %t44 = add nsw i32 %t39, %t43
  %t45 = load ptr, ptr %v87, align 8
  %t46 = icmp ne ptr %t45, null
  %t47 = zext i1 %t46 to i32
  %t48 = mul nsw i32 %t47, 8
  %t49 = add nsw i32 %t44, %t48
  %t50 = load ptr, ptr %v88, align 8
  %t51 = icmp ne ptr %t50, null
  %t52 = zext i1 %t51 to i32
  %t53 = mul nsw i32 %t52, 16
  %t54 = add nsw i32 %t49, %t53
  store i32 %t54, ptr %v89, align 4
  %t55 = load i32, ptr %v89, align 4
  %t56 = mul nsw i32 %t55, 10000
  %t57 = load i32, ptr @"?made@@3HA", align 4
  %t58 = mul nsw i32 %t57, 1000
  %t59 = add nsw i32 %t56, %t58
  %t60 = load i32, ptr @"?ended@@3HA", align 4
  %t61 = mul nsw i32 %t60, 100
  %t62 = add nsw i32 %t59, %t61
  %t63 = load i32, ptr @"?own@@3HA", align 4
  %t64 = add nsw i32 %t62, %t63
  ret i32 %t64
}

define dso_local i32 @"?whole@@YAHXZ"() {
L0:
  %v91 = alloca ptr, align 8
  %v92 = alloca i32, align 4
  %v93 = alloca ptr, align 8
  %v94 = alloca ptr, align 8
  %t0 = zext i1 false to i8
  store i8 %t0, ptr @"?empty@@3_NA", align 1
  store i32 0, ptr @"?own@@3HA", align 4
  %t1 = load i32, ptr @"?own@@3HA", align 4
  store i32 %t1, ptr @"?ended@@3HA", align 4
  %t2 = load i32, ptr @"?ended@@3HA", align 4
  store i32 %t2, ptr @"?made@@3HA", align 4
  %t3 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 4)
  %t4 = call ptr @"??0Owned@@QEAA@H@Z"(ptr %t3, i32 1)
  store ptr %t3, ptr %v91, align 8
  %t5 = load ptr, ptr %v91, align 8
  %t6 = load i32, ptr %t5, align 4
  store i32 %t6, ptr %v92, align 4
  %t7 = load ptr, ptr %v91, align 8
  %t8 = icmp ne ptr %t7, null
  br i1 %t8, label %L1, label %L2
L1:
  call void @"??1Owned@@QEAA@XZ"(ptr %t7)
  call void @"??3@YAXPEAX_K@Z"(ptr %t7, i64 4)
  br label %L2
L2:
  %t9 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 32)
  %t10 = call ptr @"??0Virtual@@QEAA@XZ"(ptr %t9)
  store ptr @"??_7Derived@@6B@", ptr %t9, align 8
  store ptr %t9, ptr %v93, align 8
  %t11 = load ptr, ptr %v93, align 8
  %t12 = icmp ne ptr %t11, null
  br i1 %t12, label %L3, label %L4
L3:
  %t13 = load ptr, ptr %t11, align 8
  %t14 = getelementptr inbounds ptr, ptr %t13, i64 0
  %t15 = load ptr, ptr %t14, align 8
  %t16 = call ptr %t15(ptr %t11, i32 0)
  call void @"??3@YAXPEAX_K@Z"(ptr %t16, i64 16)
  br label %L4
L4:
  %t17 = call noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64 32)
  %t18 = call ptr @"??0Virtual@@QEAA@XZ"(ptr %t17)
  store ptr @"??_7Derived@@6B@", ptr %t17, align 8
  store ptr %t17, ptr %v94, align 8
  %t19 = load ptr, ptr %v94, align 8
  %t20 = icmp ne ptr %t19, null
  br i1 %t20, label %L5, label %L6
L5:
  %t21 = load ptr, ptr %t19, align 8
  %t22 = getelementptr inbounds ptr, ptr %t21, i64 0
  %t23 = load ptr, ptr %t22, align 8
  %t24 = call ptr %t23(ptr %t19, i32 1)
  br label %L6
L6:
  %t25 = load i32, ptr %v92, align 4
  %t26 = mul nsw i32 %t25, 100000
  %t27 = load i32, ptr @"?ended@@3HA", align 4
  %t28 = mul nsw i32 %t27, 1000
  %t29 = add nsw i32 %t26, %t28
  %t30 = load i32, ptr @"?own@@3HA", align 4
  %t31 = add nsw i32 %t29, %t30
  ret i32 %t31
}

define dso_local i32 @"?arrays@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 8
  %m1 = alloca [8 x i8], align 8
  %m2 = alloca [8 x i8], align 8
  %v96 = alloca i32, align 4
  %v97 = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  %v99 = alloca ptr, align 8
  store i32 0, ptr @"?ended@@3HA", align 4
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  store i32 %t0, ptr @"?made@@3HA", align 4
  store i32 0, ptr %v96, align 4
  %t1 = sext i32 3 to i64
  %t2 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 12)
  call void @llvm.memset.p0.i64(ptr align 4 %t2, i8 0, i64 12, i1 false)
  %t3 = call ptr @"??0Thing@@QEAA@H@Z"(ptr %t2, i32 1)
  %t4 = getelementptr inbounds i8, ptr %t2, i64 4
  %t5 = call ptr @"??0Thing@@QEAA@H@Z"(ptr %t4, i32 2)
  %t6 = getelementptr inbounds i8, ptr %t2, i64 8
  %t7 = call ptr @"??0Thing@@QEAA@XZ"(ptr %t6)
  store ptr %t2, ptr %v97, align 8
  %t8 = load i32, ptr %v96, align 4
  %t9 = mul nsw i32 %t8, 10
  %t10 = load ptr, ptr %v97, align 8
  %t11 = sext i32 0 to i64
  %t12 = mul i64 %t11, 4
  %t13 = getelementptr inbounds i8, ptr %t10, i64 %t12
  %t14 = load i32, ptr %t13, align 4
  %t15 = add nsw i32 %t9, %t14
  store i32 %t15, ptr %v96, align 4
  %t16 = load i32, ptr %v96, align 4
  %t17 = mul nsw i32 %t16, 10
  %t18 = load ptr, ptr %v97, align 8
  %t19 = sext i32 1 to i64
  %t20 = mul i64 %t19, 4
  %t21 = getelementptr inbounds i8, ptr %t18, i64 %t20
  %t22 = load i32, ptr %t21, align 4
  %t23 = add nsw i32 %t17, %t22
  store i32 %t23, ptr %v96, align 4
  %t24 = load i32, ptr %v96, align 4
  %t25 = mul nsw i32 %t24, 10
  %t26 = load ptr, ptr %v97, align 8
  %t27 = sext i32 2 to i64
  %t28 = mul i64 %t27, 4
  %t29 = getelementptr inbounds i8, ptr %t26, i64 %t28
  %t30 = load i32, ptr %t29, align 4
  %t31 = add nsw i32 %t25, %t30
  store i32 %t31, ptr %v96, align 4
  %t32 = call i32 @"?count@@YAHH@Z"(i32 4)
  %t33 = sext i32 %t32 to i64
  %t34 = mul i64 %t33, 4
  %t35 = icmp ugt i64 %t33, 4611686018427387903
  %t36 = select i1 %t35, i64 -1, i64 %t34
  %t37 = icmp ult i64 %t33, 2
  %t38 = select i1 %t37, i64 -1, i64 %t36
  %t39 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t38)
  call void @llvm.memset.p0.i64(ptr align 4 %t39, i8 0, i64 8, i1 false)
  %t40 = call ptr @"??0Thing@@QEAA@H@Z"(ptr %t39, i32 3)
  %t41 = getelementptr inbounds i8, ptr %t39, i64 4
  %t42 = call ptr @"??0Thing@@QEAA@H@Z"(ptr %t41, i32 4)
  store i64 2, ptr %m0, align 8
  br label %L1
L1:
  %t43 = load i64, ptr %m0, align 8
  %t44 = icmp ult i64 %t43, %t33
  br i1 %t44, label %L2, label %L3
L2:
  %t45 = getelementptr inbounds [4 x i8], ptr %t39, i64 %t43
  call void @llvm.memset.p0.i64(ptr align 1 %t45, i8 0, i64 4, i1 false)
  %t46 = call ptr @"??0Thing@@QEAA@XZ"(ptr %t45)
  %t47 = add i64 %t43, 1
  store i64 %t47, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t39, ptr %v98, align 8
  %t48 = load i32, ptr %v96, align 4
  %t49 = mul nsw i32 %t48, 10
  %t50 = load ptr, ptr %v98, align 8
  %t51 = sext i32 0 to i64
  %t52 = mul i64 %t51, 4
  %t53 = getelementptr inbounds i8, ptr %t50, i64 %t52
  %t54 = load i32, ptr %t53, align 4
  %t55 = add nsw i32 %t49, %t54
  store i32 %t55, ptr %v96, align 4
  %t56 = load i32, ptr %v96, align 4
  %t57 = mul nsw i32 %t56, 10
  %t58 = load ptr, ptr %v98, align 8
  %t59 = sext i32 1 to i64
  %t60 = mul i64 %t59, 4
  %t61 = getelementptr inbounds i8, ptr %t58, i64 %t60
  %t62 = load i32, ptr %t61, align 4
  %t63 = add nsw i32 %t57, %t62
  store i32 %t63, ptr %v96, align 4
  %t64 = load i32, ptr %v96, align 4
  %t65 = mul nsw i32 %t64, 10
  %t66 = load ptr, ptr %v98, align 8
  %t67 = sext i32 3 to i64
  %t68 = mul i64 %t67, 4
  %t69 = getelementptr inbounds i8, ptr %t66, i64 %t68
  %t70 = load i32, ptr %t69, align 4
  %t71 = add nsw i32 %t65, %t70
  store i32 %t71, ptr %v96, align 4
  %t72 = call i32 @"?count@@YAHH@Z"(i32 3)
  %t73 = sext i32 %t72 to i64
  %t74 = mul i64 %t73, 4
  %t75 = add i64 %t74, 8
  %t76 = icmp ugt i64 %t73, 4611686018427387901
  %t77 = select i1 %t76, i64 -1, i64 %t75
  %t78 = icmp ult i64 %t73, 1
  %t79 = select i1 %t78, i64 -1, i64 %t77
  %t80 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t79)
  %t81 = getelementptr inbounds i8, ptr %t80, i64 8
  store i64 %t73, ptr %t80, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %t81, i8 0, i64 4, i1 false)
  %t82 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %t81, i32 1)
  store i64 1, ptr %m1, align 8
  br label %L4
L4:
  %t83 = load i64, ptr %m1, align 8
  %t84 = icmp ult i64 %t83, %t73
  br i1 %t84, label %L5, label %L6
L5:
  %t85 = getelementptr inbounds [4 x i8], ptr %t81, i64 %t83
  call void @llvm.memset.p0.i64(ptr align 1 %t85, i8 0, i64 4, i1 false)
  %t86 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t85)
  %t87 = add i64 %t83, 1
  store i64 %t87, ptr %m1, align 8
  br label %L4
L6:
  store ptr %t81, ptr %v99, align 8
  %t88 = load i32, ptr %v96, align 4
  %t89 = mul nsw i32 %t88, 10
  %t90 = load ptr, ptr %v99, align 8
  %t91 = sext i32 0 to i64
  %t92 = mul i64 %t91, 4
  %t93 = getelementptr inbounds i8, ptr %t90, i64 %t92
  %t94 = load i32, ptr %t93, align 4
  %t95 = add nsw i32 %t89, %t94
  store i32 %t95, ptr %v96, align 4
  %t96 = load i32, ptr %v96, align 4
  %t97 = mul nsw i32 %t96, 10
  %t98 = load ptr, ptr %v99, align 8
  %t99 = sext i32 2 to i64
  %t100 = mul i64 %t99, 4
  %t101 = getelementptr inbounds i8, ptr %t98, i64 %t100
  %t102 = load i32, ptr %t101, align 4
  %t103 = add nsw i32 %t97, %t102
  store i32 %t103, ptr %v96, align 4
  %t104 = load ptr, ptr %v99, align 8
  %t105 = icmp ne ptr %t104, null
  br i1 %t105, label %L7, label %L8
L7:
  %t106 = getelementptr inbounds i8, ptr %t104, i64 -8
  %t107 = load i64, ptr %t106, align 8
  store i64 %t107, ptr %m2, align 8
  br label %L9
L9:
  %t108 = load i64, ptr %m2, align 8
  %t109 = icmp ne i64 %t108, 0
  br i1 %t109, label %L10, label %L11
L10:
  %t110 = sub i64 %t108, 1
  store i64 %t110, ptr %m2, align 8
  %t111 = getelementptr inbounds [4 x i8], ptr %t104, i64 %t110
  call void @"??1Counted@@QEAA@XZ"(ptr %t111)
  br label %L9
L11:
  %t112 = mul i64 %t107, 4
  %t113 = add i64 %t112, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t106, i64 %t113)
  br label %L8
L8:
  %t114 = load ptr, ptr %v98, align 8
  %t115 = icmp ne ptr %t114, null
  br i1 %t115, label %L12, label %L13
L12:
  call void @"??_V@YAXPEAX@Z"(ptr %t114)
  br label %L13
L13:
  %t116 = load ptr, ptr %v97, align 8
  %t117 = icmp ne ptr %t116, null
  br i1 %t117, label %L14, label %L15
L14:
  call void @"??_V@YAXPEAX@Z"(ptr %t116)
  br label %L15
L15:
  %t118 = load i32, ptr %v96, align 4
  %t119 = load i32, ptr @"?made@@3HA", align 4
  %t120 = mul nsw i32 %t119, 3
  %t121 = add nsw i32 %t118, %t120
  %t122 = load i32, ptr @"?ended@@3HA", align 4
  %t123 = add nsw i32 %t121, %t122
  ret i32 %t123
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %t0 = call i32 @"?placed@@YAH_N@Z"(i1 zeroext false)
  %t1 = mul nsw i32 %t0, 3
  %t2 = call i32 @"?placed@@YAH_N@Z"(i1 zeroext true)
  %t3 = mul nsw i32 %t2, 7
  %t4 = add nsw i32 %t1, %t3
  %t5 = call i32 @"?whole@@YAHXZ"()
  %t6 = mul nsw i32 %t5, 11
  %t7 = add nsw i32 %t4, %t6
  %t8 = call i32 @"?arrays@@YAHXZ"()
  %t9 = add nsw i32 %t7, %t8
  ret i32 %t9
}

define linkonce_odr dso_local ptr @"??0Thing@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v45 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v45, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v45, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?made@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Thing@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Text@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v36 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v36, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v36, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?made@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Text@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Thing@@QEAA@AEBUText@@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v47 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v47, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load ptr, ptr %v47, align 8
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %t1, align 4
  %t4 = load i32, ptr @"?made@@3HA", align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @"?made@@3HA", align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??0Thing@@QEAA@AEBUText@@@Z" = comdat any

define linkonce_odr dso_local void @"??1Text@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Text@@QEAA@XZ" = comdat any

define internal i32 @"?count@@YAHH@Z"(i32 %a0) {
L0:
  %v79 = alloca i32, align 4
  store i32 %a0, ptr %v79, align 4
  %t0 = load i32, ptr %v79, align 4
  ret i32 %t0
}

define linkonce_odr dso_local ptr @"??0Thing@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 7, ptr %t1, align 4
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Thing@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??2Owned@@SAPEAX_K@Z"(i64 %a0) comdat {
L0:
  %v62 = alloca i64, align 8
  store i64 %a0, ptr %v62, align 8
  %t0 = load i32, ptr @"?own@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?own@@3HA", align 4
  %t2 = load i8, ptr @"?empty@@3_NA", align 1
  %t3 = trunc i8 %t2 to i1
  br i1 %t3, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t4 = phi ptr [ null, %L1 ], [ @"?room@@3PADA", %L2 ]
  ret ptr %t4
}

$"??2Owned@@SAPEAX_K@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Owned@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v59 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v59, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v59, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Owned@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local void @"??1Owned@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Owned@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Virtual@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Virtual@@6B@", ptr %t0, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t1, i64 8
  store i32 3, ptr %t2, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??0Virtual@@QEAA@XZ" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v53, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %v53, align 4
  store i32 %t2, ptr %t1, align 4
  %t3 = load i32, ptr @"?made@@3HA", align 4
  %t4 = add nsw i32 %t3, 1
  store i32 %t4, ptr @"?made@@3HA", align 4
  %t5 = load ptr, ptr %this.addr, align 8
  ret ptr %t5
}

$"??0Counted@@QEAA@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??0Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load ptr, ptr %this.addr, align 8
  store i32 5, ptr %t1, align 4
  %t2 = load i32, ptr @"?made@@3HA", align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @"?made@@3HA", align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??0Counted@@QEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??1Counted@@QEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  %t1 = add nsw i32 %t0, 1
  store i32 %t1, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t2 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Counted@@QEAA@XZ" = comdat any

@"??_7Derived@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GDerived@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Derived@@6B@" = comdat any

@"??_7Virtual@@6B@" = linkonce_odr dso_local unnamed_addr constant [1 x ptr] [ptr @"??_GVirtual@@UEAAPEAXI@Z"], comdat, align 8

$"??_7Virtual@@6B@" = comdat any

define linkonce_odr dso_local ptr @"??_GDerived@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Derived@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3Virtual@@SAXPEAX@Z"(ptr %this)
  br label %L2
L2:
  ret ptr %this
}

$"??_GDerived@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local ptr @"??_GVirtual@@UEAAPEAXI@Z"(ptr %this, i32 %flags) comdat {
L0:
  call void @"??1Virtual@@UEAA@XZ"(ptr %this)
  %keep = icmp eq i32 %flags, 0
  br i1 %keep, label %L2, label %L1
L1:
  call void @"??3Virtual@@SAXPEAX@Z"(ptr %this)
  br label %L2
L2:
  ret ptr %this
}

$"??_GVirtual@@UEAAPEAXI@Z" = comdat any

define linkonce_odr dso_local void @"??1Derived@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Derived@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?ended@@3HA", align 4
  %t2 = add nsw i32 %t1, 10
  store i32 %t2, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  call void @"??1Virtual@@UEAA@XZ"(ptr %t3)
  ret void
}

$"??1Derived@@UEAA@XZ" = comdat any

define linkonce_odr dso_local void @"??3Virtual@@SAXPEAX@Z"(ptr %a0) comdat {
L0:
  %v73 = alloca ptr, align 8
  store ptr %a0, ptr %v73, align 8
  %t0 = load i32, ptr @"?own@@3HA", align 4
  %t1 = add nsw i32 %t0, 1000
  store i32 %t1, ptr @"?own@@3HA", align 4
  ret void
}

$"??3Virtual@@SAXPEAX@Z" = comdat any

define linkonce_odr dso_local void @"??1Virtual@@UEAA@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  store ptr @"??_7Virtual@@6B@", ptr %t0, align 8
  %t1 = load i32, ptr @"?ended@@3HA", align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr @"?ended@@3HA", align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %this.addr, align 8
  ret void
}

$"??1Virtual@@UEAA@XZ" = comdat any

declare dso_local void @"??3@YAXPEAX_K@Z"(ptr, i64)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

