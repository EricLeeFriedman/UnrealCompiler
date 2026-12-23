target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?made@@3HA" = internal global i32 0, align 4

@"?ended@@3HA" = internal global i32 0, align 4

@"?own@@3HA" = internal global i32 0, align 4

@"?room@@3PADA" = internal global [256 x i8] zeroinitializer, align 1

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
  %t20 = call ptr @"??_U@YAPEAX_KAEBURoom@@H@Z"(i64 %t19, ptr %v83, i32 1)
  %t21 = icmp ne ptr %t20, null
  br i1 %t21, label %L9, label %L10
L9:
  store i64 0, ptr %m2, align 8
  br label %L11
L11:
  %t22 = load i64, ptr %m2, align 8
  %t23 = icmp ult i64 %t22, %t18
  br i1 %t23, label %L12, label %L13
L12:
  %t24 = getelementptr inbounds [4 x i8], ptr %t20, i64 %t22
  %t25 = call ptr @"??0Thing@@QEAA@XZ"(ptr %t24)
  %t26 = add i64 %t22, 1
  store i64 %t26, ptr %m2, align 8
  br label %L11
L13:
  br label %L10
L10:
  store ptr %t20, ptr %v87, align 8
  %t27 = call ptr @"??2Owned@@SAPEAX_K@Z"(i64 4)
  %t28 = icmp ne ptr %t27, null
  br i1 %t28, label %L14, label %L15
L14:
  %t29 = call ptr @"??0Owned@@QEAA@H@Z"(ptr %t27, i32 6)
  br label %L15
L15:
  store ptr %t27, ptr %v88, align 8
  %t30 = load ptr, ptr %v84, align 8
  %t31 = icmp ne ptr %t30, null
  %t32 = load ptr, ptr %v85, align 8
  %t33 = icmp ne ptr %t32, null
  %t34 = zext i1 %t33 to i32
  %t35 = mul nsw i32 %t34, 2
  %t36 = zext i1 %t31 to i32
  %t37 = add nsw i32 %t36, %t35
  %t38 = load ptr, ptr %v86, align 8
  %t39 = icmp ne ptr %t38, null
  %t40 = zext i1 %t39 to i32
  %t41 = mul nsw i32 %t40, 4
  %t42 = add nsw i32 %t37, %t41
  %t43 = load ptr, ptr %v87, align 8
  %t44 = icmp ne ptr %t43, null
  %t45 = zext i1 %t44 to i32
  %t46 = mul nsw i32 %t45, 8
  %t47 = add nsw i32 %t42, %t46
  %t48 = load ptr, ptr %v88, align 8
  %t49 = icmp ne ptr %t48, null
  %t50 = zext i1 %t49 to i32
  %t51 = mul nsw i32 %t50, 16
  %t52 = add nsw i32 %t47, %t51
  store i32 %t52, ptr %v89, align 4
  %t53 = load i32, ptr %v89, align 4
  %t54 = mul nsw i32 %t53, 10000
  %t55 = load i32, ptr @"?made@@3HA", align 4
  %t56 = mul nsw i32 %t55, 1000
  %t57 = add nsw i32 %t54, %t56
  %t58 = load i32, ptr @"?ended@@3HA", align 4
  %t59 = mul nsw i32 %t58, 100
  %t60 = add nsw i32 %t57, %t59
  %t61 = load i32, ptr @"?own@@3HA", align 4
  %t62 = add nsw i32 %t60, %t61
  ret i32 %t62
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
  call void @"??3@YAXPEAX@Z"(ptr %t16)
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
  %m3 = alloca [8 x i8], align 8
  %v96 = alloca i32, align 4
  %v97 = alloca ptr, align 8
  %v98 = alloca ptr, align 8
  %v99 = alloca ptr, align 8
  store i32 0, ptr @"?ended@@3HA", align 4
  %t0 = load i32, ptr @"?ended@@3HA", align 4
  store i32 %t0, ptr @"?made@@3HA", align 4
  store i32 0, ptr %v96, align 4
  %t1 = sext i32 3 to i64
  %t2 = mul i64 %t1, 4
  %t3 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t2)
  call void @llvm.memset.p0.i64(ptr align 4 %t3, i8 0, i64 8, i1 false)
  %t4 = call ptr @"??0Thing@@QEAA@H@Z"(ptr %t3, i32 1)
  %t5 = getelementptr inbounds i8, ptr %t3, i64 4
  %t6 = call ptr @"??0Thing@@QEAA@H@Z"(ptr %t5, i32 2)
  store i64 2, ptr %m0, align 8
  br label %L1
L1:
  %t7 = load i64, ptr %m0, align 8
  %t8 = icmp ult i64 %t7, %t1
  br i1 %t8, label %L2, label %L3
L2:
  %t9 = getelementptr inbounds [4 x i8], ptr %t3, i64 %t7
  call void @llvm.memset.p0.i64(ptr align 1 %t9, i8 0, i64 4, i1 false)
  %t10 = call ptr @"??0Thing@@QEAA@XZ"(ptr %t9)
  %t11 = add i64 %t7, 1
  store i64 %t11, ptr %m0, align 8
  br label %L1
L3:
  store ptr %t3, ptr %v97, align 8
  %t12 = load i32, ptr %v96, align 4
  %t13 = mul nsw i32 %t12, 10
  %t14 = load ptr, ptr %v97, align 8
  %t15 = sext i32 0 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr %t14, i64 %t16
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t13, %t18
  store i32 %t19, ptr %v96, align 4
  %t20 = load i32, ptr %v96, align 4
  %t21 = mul nsw i32 %t20, 10
  %t22 = load ptr, ptr %v97, align 8
  %t23 = sext i32 1 to i64
  %t24 = mul i64 %t23, 4
  %t25 = getelementptr inbounds i8, ptr %t22, i64 %t24
  %t26 = load i32, ptr %t25, align 4
  %t27 = add nsw i32 %t21, %t26
  store i32 %t27, ptr %v96, align 4
  %t28 = load i32, ptr %v96, align 4
  %t29 = mul nsw i32 %t28, 10
  %t30 = load ptr, ptr %v97, align 8
  %t31 = sext i32 2 to i64
  %t32 = mul i64 %t31, 4
  %t33 = getelementptr inbounds i8, ptr %t30, i64 %t32
  %t34 = load i32, ptr %t33, align 4
  %t35 = add nsw i32 %t29, %t34
  store i32 %t35, ptr %v96, align 4
  %t36 = call i32 @"?count@@YAHH@Z"(i32 4)
  %t37 = sext i32 %t36 to i64
  %t38 = mul i64 %t37, 4
  %t39 = icmp ult i64 %t37, 2
  %t40 = select i1 %t39, i64 -1, i64 %t38
  %t41 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t40)
  call void @llvm.memset.p0.i64(ptr align 4 %t41, i8 0, i64 8, i1 false)
  %t42 = call ptr @"??0Thing@@QEAA@H@Z"(ptr %t41, i32 3)
  %t43 = getelementptr inbounds i8, ptr %t41, i64 4
  %t44 = call ptr @"??0Thing@@QEAA@H@Z"(ptr %t43, i32 4)
  store i64 2, ptr %m1, align 8
  br label %L4
L4:
  %t45 = load i64, ptr %m1, align 8
  %t46 = icmp ult i64 %t45, %t37
  br i1 %t46, label %L5, label %L6
L5:
  %t47 = getelementptr inbounds [4 x i8], ptr %t41, i64 %t45
  call void @llvm.memset.p0.i64(ptr align 1 %t47, i8 0, i64 4, i1 false)
  %t48 = call ptr @"??0Thing@@QEAA@XZ"(ptr %t47)
  %t49 = add i64 %t45, 1
  store i64 %t49, ptr %m1, align 8
  br label %L4
L6:
  store ptr %t41, ptr %v98, align 8
  %t50 = load i32, ptr %v96, align 4
  %t51 = mul nsw i32 %t50, 10
  %t52 = load ptr, ptr %v98, align 8
  %t53 = sext i32 0 to i64
  %t54 = mul i64 %t53, 4
  %t55 = getelementptr inbounds i8, ptr %t52, i64 %t54
  %t56 = load i32, ptr %t55, align 4
  %t57 = add nsw i32 %t51, %t56
  store i32 %t57, ptr %v96, align 4
  %t58 = load i32, ptr %v96, align 4
  %t59 = mul nsw i32 %t58, 10
  %t60 = load ptr, ptr %v98, align 8
  %t61 = sext i32 1 to i64
  %t62 = mul i64 %t61, 4
  %t63 = getelementptr inbounds i8, ptr %t60, i64 %t62
  %t64 = load i32, ptr %t63, align 4
  %t65 = add nsw i32 %t59, %t64
  store i32 %t65, ptr %v96, align 4
  %t66 = load i32, ptr %v96, align 4
  %t67 = mul nsw i32 %t66, 10
  %t68 = load ptr, ptr %v98, align 8
  %t69 = sext i32 3 to i64
  %t70 = mul i64 %t69, 4
  %t71 = getelementptr inbounds i8, ptr %t68, i64 %t70
  %t72 = load i32, ptr %t71, align 4
  %t73 = add nsw i32 %t67, %t72
  store i32 %t73, ptr %v96, align 4
  %t74 = call i32 @"?count@@YAHH@Z"(i32 3)
  %t75 = sext i32 %t74 to i64
  %t76 = mul i64 %t75, 4
  %t77 = add i64 %t76, 8
  %t78 = icmp ult i64 %t75, 1
  %t79 = select i1 %t78, i64 -1, i64 %t77
  %t80 = call noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64 %t79)
  store i64 %t75, ptr %t80, align 8
  %t81 = getelementptr inbounds i8, ptr %t80, i64 8
  call void @llvm.memset.p0.i64(ptr align 4 %t81, i8 0, i64 4, i1 false)
  %t82 = call ptr @"??0Counted@@QEAA@H@Z"(ptr %t81, i32 1)
  store i64 1, ptr %m2, align 8
  br label %L7
L7:
  %t83 = load i64, ptr %m2, align 8
  %t84 = icmp ult i64 %t83, %t75
  br i1 %t84, label %L8, label %L9
L8:
  %t85 = getelementptr inbounds [4 x i8], ptr %t81, i64 %t83
  call void @llvm.memset.p0.i64(ptr align 1 %t85, i8 0, i64 4, i1 false)
  %t86 = call ptr @"??0Counted@@QEAA@XZ"(ptr %t85)
  %t87 = add i64 %t83, 1
  store i64 %t87, ptr %m2, align 8
  br label %L7
L9:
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
  br i1 %t105, label %L10, label %L11
L10:
  %t106 = getelementptr inbounds i8, ptr %t104, i64 -8
  %t107 = load i64, ptr %t106, align 8
  store i64 %t107, ptr %m3, align 8
  br label %L12
L12:
  %t108 = load i64, ptr %m3, align 8
  %t109 = icmp ne i64 %t108, 0
  br i1 %t109, label %L13, label %L14
L13:
  %t110 = sub i64 %t108, 1
  store i64 %t110, ptr %m3, align 8
  %t111 = getelementptr inbounds [4 x i8], ptr %t104, i64 %t110
  call void @"??1Counted@@QEAA@XZ"(ptr %t111)
  br label %L12
L14:
  %t112 = mul i64 %t107, 4
  %t113 = add i64 %t112, 8
  call void @"??_V@YAXPEAX_K@Z"(ptr %t106, i64 %t113)
  br label %L11
L11:
  %t114 = load ptr, ptr %v98, align 8
  %t115 = icmp ne ptr %t114, null
  br i1 %t115, label %L15, label %L16
L15:
  call void @"??_V@YAXPEAX@Z"(ptr %t114)
  br label %L16
L16:
  %t116 = load ptr, ptr %v97, align 8
  %t117 = icmp ne ptr %t116, null
  br i1 %t117, label %L17, label %L18
L17:
  call void @"??_V@YAXPEAX@Z"(ptr %t116)
  br label %L18
L18:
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

declare dso_local void @"??3@YAXPEAX@Z"(ptr)

declare dso_local noundef nonnull ptr @"??2@YAPEAX_K@Z"(i64)

declare dso_local noundef nonnull ptr @"??_U@YAPEAX_K@Z"(i64)

declare dso_local void @"??_V@YAXPEAX@Z"(ptr)

declare dso_local void @"??_V@YAXPEAX_K@Z"(ptr, i64)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

