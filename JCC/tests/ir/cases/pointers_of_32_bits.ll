target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

@"?said@n5@@3IA" = internal global i32 0, align 4

@"?g@n5@@3PAHEA" = dso_local global ptr addrspace(270) null, align 4

@"?h@n5@@3PAHEA" = dso_local global ptr addrspace(270) null, align 4

define internal void @"global.init.0"() {
L0:
  %t0 = sext i32 4660 to i64
  %t1 = inttoptr i64 %t0 to ptr
  %t2 = addrspacecast ptr %t1 to ptr addrspace(270)
  store ptr addrspace(270) %t2, ptr @"?k@n5@@3PAXEA", align 4
  ret void
}

@"?k@n5@@3PAXEA" = dso_local global [4 x i8] zeroinitializer, align 4

@"?a@n5@@3PAPAHA" = dso_local global [3 x ptr addrspace(270)] zeroinitializer, align 4

@"?b@n5@@3PAPAHA" = dso_local global [2 x ptr addrspace(270)] [ptr addrspace(270) null, ptr addrspace(270) null], align 4

@"?G@n5@@3HA" = dso_local global i32 0, align 4

@"?m@n5@@3UM@1@A" = dso_local global <{ [8 x i8], ptr, [8 x i8] }> <{ [8 x i8] c"\01\00\00\00\00\00\00\00", ptr @"?G@n5@@3HA", [8 x i8] c"\05\00\00\00\00\00\00\00" }>, align 8

@"?n@n5@@3QBUM@1@B" = internal constant <{ [32 x i8], ptr, [8 x i8] }> <{ [32 x i8] c"\01\00\00\00\00\00\00\00\00\00\00\00\00\00\00\00\03\00\00\00\00\00\00\00\02\00\00\00\00\00\00\00", ptr @"?G@n5@@3HA", [8 x i8] c"\04\00\00\00\00\00\00\00" }>, align 16

@"?said@n6@@3IA" = internal global i32 0, align 4

@"?said@n8@@3IA" = internal global i32 0, align 4

@"?said@n9@@3IA" = internal global i32 0, align 4

@"?said@n10@@3IA" = internal global i32 0, align 4

@"?said@n11@@3IA" = internal global i32 0, align 4

@"?said@n12@@3IA" = internal global i32 0, align 4

@"?said@n13@@3IA" = internal global i32 0, align 4

@"?said@n14@@3IA" = internal global i32 0, align 4

define dso_local i32 @"?run@n0@@YAHXZ"() {
L0:
  %t0 = sext i32 100 to i64
  %t1 = mul i64 12, %t0
  %t2 = add i64 8, %t1
  %t3 = trunc i64 %t2 to i32
  ret i32 %t3
}

define dso_local i32 @"?run@n1@@YAHXZ"() {
L0:
  %v24 = alloca ptr addrspace(270), align 4
  %v25 = alloca i32, align 4
  %v26 = alloca ptr, align 8
  %t0 = addrspacecast ptr null to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v24, align 4
  store i32 5, ptr %v25, align 4
  %t1 = load ptr addrspace(270), ptr %v24, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  store ptr %t2, ptr %v26, align 8
  %t3 = load ptr, ptr %v26, align 8
  %t4 = icmp eq ptr %t3, null
  %t5 = load ptr addrspace(270), ptr %v24, align 4
  %t6 = addrspacecast ptr addrspace(270) %t5 to ptr
  %t7 = icmp eq ptr %t6, null
  %t8 = zext i1 %t7 to i32
  %t9 = mul nsw i32 %t8, 2
  %t10 = zext i1 %t4 to i32
  %t11 = add nsw i32 %t10, %t9
  %t12 = load ptr addrspace(270), ptr %v24, align 4
  %t13 = addrspacecast ptr addrspace(270) %t12 to ptr
  %t14 = icmp ne ptr %t13, null
  br i1 %t14, label %L1, label %L2
L1:
  br label %L3
L2:
  br label %L3
L3:
  %t15 = phi i32 [ 4, %L1 ], [ 8, %L2 ]
  %t16 = add nsw i32 %t11, %t15
  ret i32 %t16
}

define dso_local i32 @"?run@n2@@YAHXZ"() {
L0:
  %t0 = mul nsw i32 2, 10
  %t1 = add nsw i32 1, %t0
  %t2 = zext i1 false to i32
  %t3 = mul nsw i32 %t2, 100
  %t4 = add nsw i32 %t1, %t3
  ret i32 %t4
}

define dso_local i32 @"?f@n3@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v43 = alloca ptr, align 8
  store ptr %a0, ptr %v43, align 8
  ret i32 1
}

define dso_local i32 @"?f@n3@@YAHPEAD@Z"(ptr %a0) {
L0:
  %v45 = alloca ptr, align 8
  store ptr %a0, ptr %v45, align 8
  ret i32 2
}

define dso_local i32 @"?run@n3@@YAHXZ"() {
L0:
  %v48 = alloca ptr, align 8
  %v49 = alloca ptr addrspace(270), align 4
  store ptr null, ptr %v48, align 8
  %t0 = addrspacecast ptr null to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v49, align 4
  %t1 = load ptr, ptr %v48, align 8
  %t2 = call i32 @"?f@n3@@YAHPEAH@Z"(ptr %t1)
  %t3 = mul nsw i32 %t2, 10
  %t4 = load ptr addrspace(270), ptr %v49, align 4
  %t5 = addrspacecast ptr addrspace(270) %t4 to ptr
  %t6 = call i32 @"?f@n3@@YAHPEAH@Z"(ptr %t5)
  %t7 = add nsw i32 %t3, %t6
  ret i32 %t7
}

define dso_local i32 @"?run@n4@@YAHXZ"() {
L0:
  %v52 = alloca i32, align 4
  %v53 = alloca ptr addrspace(270), align 4
  %v54 = alloca ptr addrspace(271), align 4
  %v55 = alloca i64, align 8
  %v56 = alloca i64, align 8
  store i32 2147487744, ptr %v52, align 4
  %t0 = load i32, ptr %v52, align 4
  %t1 = sext i32 %t0 to i64
  %t2 = inttoptr i64 %t1 to ptr
  %t3 = addrspacecast ptr %t2 to ptr addrspace(270)
  store ptr addrspace(270) %t3, ptr %v53, align 4
  %t4 = load i32, ptr %v52, align 4
  %t5 = zext i32 %t4 to i64
  %t6 = inttoptr i64 %t5 to ptr
  %t7 = addrspacecast ptr %t6 to ptr addrspace(271)
  store ptr addrspace(271) %t7, ptr %v54, align 4
  %t8 = load ptr addrspace(270), ptr %v53, align 4
  %t9 = addrspacecast ptr addrspace(270) %t8 to ptr
  %t10 = ptrtoint ptr %t9 to i64
  store i64 %t10, ptr %v55, align 8
  %t11 = load ptr addrspace(271), ptr %v54, align 4
  %t12 = addrspacecast ptr addrspace(271) %t11 to ptr
  %t13 = ptrtoint ptr %t12 to i64
  store i64 %t13, ptr %v56, align 8
  %t14 = load i64, ptr %v55, align 8
  %t15 = sext i32 32 to i64
  %t16 = lshr i64 %t14, %t15
  %t17 = sext i32 0 to i64
  %t18 = icmp ne i64 %t16, %t17
  %t19 = load i64, ptr %v56, align 8
  %t20 = sext i32 32 to i64
  %t21 = lshr i64 %t19, %t20
  %t22 = sext i32 0 to i64
  %t23 = icmp ne i64 %t21, %t22
  %t24 = zext i1 %t23 to i32
  %t25 = mul nsw i32 %t24, 2
  %t26 = zext i1 %t18 to i32
  %t27 = add nsw i32 %t26, %t25
  ret i32 %t27
}

define internal zeroext i1 @"lambda.0"(ptr %closure, ptr %a0) {
L0:
  %v82 = alloca ptr, align 8
  %v83 = alloca ptr addrspace(270), align 4
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v82, align 8
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v83, align 4
  %t1 = load ptr addrspace(270), ptr %v83, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  %t3 = load ptr, ptr %v82, align 8
  %t4 = load ptr addrspace(270), ptr %t3, align 4
  %t5 = addrspacecast ptr addrspace(270) %t4 to ptr
  %t6 = addrspacecast ptr %t2 to ptr addrspace(270)
  %t7 = addrspacecast ptr %t5 to ptr addrspace(270)
  %t8 = icmp eq ptr addrspace(270) %t6, %t7
  ret i1 %t8
}

define internal i64 @"lambda.1"(ptr %closure) {
L0:
  %v84 = alloca ptr, align 8
  %v86 = alloca ptr, align 8
  %c0 = getelementptr inbounds i8, ptr %closure, i64 0
  store ptr %c0, ptr %v84, align 8
  %c1 = getelementptr inbounds i8, ptr %closure, i64 8
  %r1 = load ptr, ptr %c1, align 8
  store ptr %r1, ptr %v86, align 8
  %t0 = load ptr, ptr %v84, align 8
  %t1 = load ptr addrspace(270), ptr %t0, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  %t3 = load ptr addrspace(270), ptr @"?k@n5@@3PAXEA", align 4
  %t4 = addrspacecast ptr addrspace(270) %t3 to ptr
  %t5 = addrspacecast ptr %t2 to ptr addrspace(270)
  %t6 = addrspacecast ptr %t4 to ptr addrspace(270)
  %t7 = icmp eq ptr addrspace(270) %t5, %t6
  %t8 = zext i1 %t7 to i64
  %t9 = add i64 12, %t8
  ret i64 %t9
}

define dso_local i32 @"?run@n5@@YAHXZ"() {
L0:
  %m0 = alloca [4 x i8], align 4
  %m1 = alloca [16 x i8], align 8
  %v81 = alloca [4 x i8], align 4
  %v84 = alloca ptr addrspace(270), align 4
  %v85 = alloca [16 x i8], align 8
  %v87 = alloca ptr, align 8
  %v88 = alloca ptr, align 8
  %t0 = sext i32 1 to i64
  %t1 = mul i64 %t0, 24
  %t2 = getelementptr inbounds i8, ptr @"?n@n5@@3QBUM@1@B", i64 %t1
  %t3 = getelementptr inbounds i8, ptr %t2, i64 16
  %t4 = load i32, ptr %t3, align 4
  %t5 = sext i32 1 to i64
  %t6 = mul i64 %t5, 24
  %t7 = getelementptr inbounds i8, ptr @"?n@n5@@3QBUM@1@B", i64 %t6
  %t8 = getelementptr inbounds i8, ptr %t7, i64 8
  %t9 = load ptr, ptr %t8, align 8
  %t10 = icmp eq ptr %t9, @"?G@n5@@3HA"
  %t11 = zext i1 %t10 to i32
  %t12 = add nsw i32 %t4, %t11
  %t13 = getelementptr inbounds i8, ptr @"?m@n5@@3UM@1@A", i64 16
  %t14 = load i32, ptr %t13, align 4
  %t15 = sext i32 1 to i64
  %t16 = mul i64 %t15, 4
  %t17 = getelementptr inbounds i8, ptr @"?b@n5@@3PAPAHA", i64 %t16
  %t18 = load ptr addrspace(270), ptr %t17, align 4
  %t19 = addrspacecast ptr addrspace(270) %t18 to ptr
  %t20 = icmp eq ptr %t19, null
  %t21 = trunc i64 12 to i32
  %t22 = load ptr addrspace(270), ptr @"?k@n5@@3PAXEA", align 4
  %t23 = addrspacecast ptr addrspace(270) %t22 to ptr
  %t24 = ptrtoint ptr %t23 to i64
  %t25 = trunc i64 %t24 to i32
  %t26 = zext i32 %t25 to i64
  %t27 = load ptr addrspace(270), ptr @"?h@n5@@3PAHEA", align 4
  %t28 = addrspacecast ptr addrspace(270) %t27 to ptr
  %t29 = icmp eq ptr %t28, null
  %t30 = load ptr addrspace(270), ptr @"?g@n5@@3PAHEA", align 4
  %t31 = addrspacecast ptr addrspace(270) %t30 to ptr
  %t32 = icmp eq ptr %t31, null
  %t33 = call i32 @"??$printf@_N_N_KH_NHH@n5@@YAHPEBD_N1_KH1HH@Z"(ptr @.str.0, i1 zeroext %t32, i1 zeroext %t29, i64 %t26, i32 %t21, i1 zeroext %t20, i32 %t14, i32 %t12)
  %t34 = load ptr addrspace(270), ptr @"?k@n5@@3PAXEA", align 4
  %t35 = addrspacecast ptr addrspace(270) %t34 to ptr
  %t36 = addrspacecast ptr %t35 to ptr addrspace(270)
  store ptr addrspace(270) %t36, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v81, ptr align 4 %m0, i64 4, i1 false)
  %t37 = load ptr addrspace(270), ptr @"?k@n5@@3PAXEA", align 4
  %t38 = addrspacecast ptr addrspace(270) %t37 to ptr
  %t39 = addrspacecast ptr %t38 to ptr addrspace(270)
  store ptr addrspace(270) %t39, ptr %v84, align 4
  %t40 = load ptr addrspace(270), ptr %v84, align 4
  %t41 = addrspacecast ptr addrspace(270) %t40 to ptr
  %t42 = addrspacecast ptr %t41 to ptr addrspace(270)
  store ptr addrspace(270) %t42, ptr %m1, align 4
  %t43 = getelementptr inbounds i8, ptr %m1, i64 8
  store ptr @"?a@n5@@3PAPAHA", ptr %t43, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v85, ptr align 8 %m1, i64 16, i1 false)
  %t44 = call i64 @"lambda.1"(ptr %v85)
  %t45 = trunc i64 %t44 to i32
  %t46 = load ptr addrspace(270), ptr @"?k@n5@@3PAXEA", align 4
  %t47 = addrspacecast ptr addrspace(270) %t46 to ptr
  %t48 = call zeroext i1 @"lambda.0"(ptr %v81, ptr %t47)
  %t49 = call i32 @"??$printf@_NH@n5@@YAHPEBD_NH@Z"(ptr @.str.1, i1 zeroext %t48, i32 %t45)
  store ptr @"?g@n5@@3PAHEA", ptr %v87, align 8
  %t50 = sext i32 8 to i64
  %t51 = inttoptr i64 %t50 to ptr
  %t52 = load ptr, ptr %v87, align 8
  %t53 = addrspacecast ptr %t51 to ptr addrspace(270)
  store ptr addrspace(270) %t53, ptr %t52, align 4
  store ptr @"?g@n5@@3PAHEA", ptr %v88, align 8
  %t54 = load ptr, ptr %v88, align 8
  %t55 = load ptr addrspace(270), ptr %t54, align 4
  %t56 = addrspacecast ptr addrspace(270) %t55 to ptr
  %t57 = load ptr, ptr %v87, align 8
  %t58 = load ptr addrspace(270), ptr %t57, align 4
  %t59 = addrspacecast ptr addrspace(270) %t58 to ptr
  %t60 = addrspacecast ptr %t56 to ptr addrspace(270)
  %t61 = addrspacecast ptr %t59 to ptr addrspace(270)
  %t62 = icmp eq ptr addrspace(270) %t60, %t61
  %t63 = call i32 @"??$printf@_N@n5@@YAHPEBD_N@Z"(ptr @.str.2, i1 zeroext %t62)
  ret i32 0
}

define dso_local i32 @"?o@n6@@YAHPEAH@Z"(ptr %a0) {
L0:
  %v106 = alloca ptr, align 8
  store ptr %a0, ptr %v106, align 8
  ret i32 1
}

define dso_local i32 @"?o@n6@@YAHPEAX@Z"(ptr %a0) {
L0:
  %v108 = alloca ptr, align 8
  store ptr %a0, ptr %v108, align 8
  ret i32 2
}

define dso_local i32 @"?o2@n6@@YAHPAX@Z"(ptr %a0) {
L0:
  %v110 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v110, align 4
  ret i32 1
}

define dso_local i32 @"?o2@n6@@YAHN@Z"(double %a0) {
L0:
  %v112 = alloca double, align 8
  store double %a0, ptr %v112, align 8
  ret i32 2
}

define dso_local i32 @"?o3@n6@@YAHPEBH@Z"(ptr %a0) {
L0:
  %v114 = alloca ptr, align 8
  store ptr %a0, ptr %v114, align 8
  ret i32 3
}

define dso_local i32 @"?run@n6@@YAHXZ"() {
L0:
  %v117 = alloca ptr addrspace(270), align 4
  %v118 = alloca ptr, align 8
  %v119 = alloca i8, align 1
  %v120 = alloca ptr, align 8
  %t0 = addrspacecast ptr null to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v117, align 4
  store ptr null, ptr %v118, align 8
  %t1 = load ptr addrspace(270), ptr %v117, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  %t3 = call i32 @"?o3@n6@@YAHPEBH@Z"(ptr %t2)
  %t4 = load ptr, ptr %v118, align 8
  %t5 = addrspacecast ptr %t4 to ptr addrspace(270)
  %t6 = addrspacecast ptr addrspace(270) %t5 to ptr
  %t7 = call i32 @"?o2@n6@@YAHPAX@Z"(ptr %t6)
  %t8 = load ptr addrspace(270), ptr %v117, align 4
  %t9 = addrspacecast ptr addrspace(270) %t8 to ptr
  %t10 = call i32 @"?o@n6@@YAHPEAH@Z"(ptr %t9)
  %t11 = load ptr addrspace(270), ptr %v117, align 4
  %t12 = addrspacecast ptr addrspace(270) %t11 to ptr
  %t13 = call i32 @"??$ptr@H@n6@@YAHPEAH@Z"(ptr %t12)
  %t14 = load ptr, ptr %v118, align 8
  %t15 = call i32 @"??$which@PEAH@n6@@YAHPEAH@Z"(ptr %t14)
  %t16 = load ptr addrspace(270), ptr %v117, align 4
  %t17 = addrspacecast ptr addrspace(270) %t16 to ptr
  %t18 = call i32 @"??$which@PAH@n6@@YAHPAH@Z"(ptr %t17)
  %t19 = call i32 @"??$printf@HHHHHH@n6@@YAHPEBDHHHHHH@Z"(ptr @.str.3, i32 %t18, i32 %t15, i32 %t13, i32 %t10, i32 %t7, i32 %t3)
  %t20 = zext i1 true to i8
  store i8 %t20, ptr %v119, align 1
  %t21 = load i8, ptr %v119, align 1
  %t22 = trunc i8 %t21 to i1
  br i1 %t22, label %L1, label %L2
L1:
  %t23 = load ptr addrspace(270), ptr %v117, align 4
  %t24 = addrspacecast ptr addrspace(270) %t23 to ptr
  br label %L3
L2:
  %t25 = load ptr, ptr %v118, align 8
  br label %L3
L3:
  %t26 = phi ptr [ %t24, %L1 ], [ %t25, %L2 ]
  %t27 = load ptr, ptr %v118, align 8
  %t28 = icmp eq ptr %t26, %t27
  %t29 = trunc i64 4 to i32
  %t30 = call i32 @"??$printf@H_N@n6@@YAHPEBDH_N@Z"(ptr @.str.1, i32 %t29, i1 zeroext %t28)
  %t31 = load ptr addrspace(270), ptr %v117, align 4
  %t32 = addrspacecast ptr addrspace(270) %t31 to ptr
  store ptr %t32, ptr %v118, align 8
  %t33 = load ptr, ptr %v118, align 8
  %t34 = addrspacecast ptr %t33 to ptr addrspace(270)
  %t35 = addrspacecast ptr addrspace(270) %t34 to ptr
  %t36 = addrspacecast ptr %t35 to ptr addrspace(270)
  store ptr addrspace(270) %t36, ptr %v117, align 4
  %t37 = load ptr addrspace(270), ptr %v117, align 4
  %t38 = addrspacecast ptr addrspace(270) %t37 to ptr
  store ptr %t38, ptr %v120, align 8
  %t39 = load ptr, ptr %v120, align 8
  %t40 = load ptr addrspace(270), ptr %v117, align 4
  %t41 = addrspacecast ptr addrspace(270) %t40 to ptr
  %t42 = icmp eq ptr %t39, %t41
  %t43 = call i32 @"??$printf@_N@n6@@YAHPEBD_N@Z"(ptr @.str.2, i1 zeroext %t42)
  ret i32 0
}

define dso_local i32 @"?run@n7@@YAHXZ"() {
L0:
  %v123 = alloca i32, align 4
  %v124 = alloca ptr addrspace(270), align 4
  %v125 = alloca i32, align 4
  %v126 = alloca ptr, align 8
  store i32 7, ptr %v123, align 4
  %t0 = addrspacecast ptr %v123 to ptr addrspace(270)
  %t1 = addrspacecast ptr addrspace(270) %t0 to ptr
  %t2 = addrspacecast ptr %t1 to ptr addrspace(270)
  store ptr addrspace(270) %t2, ptr %v124, align 4
  %t3 = trunc i64 4 to i32
  store i32 %t3, ptr %v125, align 4
  store ptr %v124, ptr %v126, align 8
  %t4 = load i32, ptr %v125, align 4
  %t5 = sext i32 10 to i64
  %t6 = mul i64 24, %t5
  %t7 = sext i32 %t4 to i64
  %t8 = add i64 %t7, %t6
  %t9 = sext i32 1000 to i64
  %t10 = mul i64 8, %t9
  %t11 = add i64 %t8, %t10
  %t12 = trunc i64 %t11 to i32
  ret i32 %t12
}

define dso_local ptr @"?id@n8@@YAPAXPAX@Z"(ptr %a0) {
L0:
  %v172 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v172, align 4
  %t1 = load ptr addrspace(270), ptr %v172, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  ret ptr %t2
}

define dso_local ptr @"?toU@n8@@YAPAXPAX@Z"(ptr %a0) {
L0:
  %v174 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v174, align 4
  %t1 = load ptr addrspace(270), ptr %v174, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  %t3 = addrspacecast ptr %t2 to ptr addrspace(271)
  %t4 = addrspacecast ptr addrspace(271) %t3 to ptr
  ret ptr %t4
}

define dso_local ptr @"?wide@n8@@YAPEAXPAX@Z"(ptr %a0) {
L0:
  %v176 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v176, align 4
  %t1 = load ptr addrspace(270), ptr %v176, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  ret ptr %t2
}

define dso_local ptr @"?wideu@n8@@YAPEAXPAX@Z"(ptr %a0) {
L0:
  %v178 = alloca ptr addrspace(271), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(271)
  store ptr addrspace(271) %t0, ptr %v178, align 4
  %t1 = load ptr addrspace(271), ptr %v178, align 4
  %t2 = addrspacecast ptr addrspace(271) %t1 to ptr
  ret ptr %t2
}

define dso_local i64 @"?num@n8@@YA_KPAX@Z"(ptr %a0) {
L0:
  %v180 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v180, align 4
  %t1 = load ptr addrspace(270), ptr %v180, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  %t3 = ptrtoint ptr %t2 to i64
  %t4 = trunc i64 %t3 to i32
  %t5 = zext i32 %t4 to i64
  ret i64 %t5
}

define dso_local i32 @"?run@n8@@YAHXZ"() {
L0:
  %v183 = alloca ptr addrspace(270), align 4
  %v184 = alloca ptr addrspace(271), align 4
  %v185 = alloca [24 x i8], align 8
  %v186 = alloca [24 x i8], align 8
  %t0 = sext i32 2147487744 to i64
  %t1 = inttoptr i64 %t0 to ptr
  %t2 = addrspacecast ptr %t1 to ptr addrspace(270)
  store ptr addrspace(270) %t2, ptr %v183, align 4
  %t3 = zext i32 2147487744 to i64
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = addrspacecast ptr %t4 to ptr addrspace(271)
  store ptr addrspace(271) %t5, ptr %v184, align 4
  call void @llvm.memset.p0.i64(ptr align 8 %v185, i8 0, i64 24, i1 false)
  %t6 = trunc i32 1 to i8
  store i8 %t6, ptr %v185, align 1
  %t7 = getelementptr inbounds i8, ptr %v185, i64 4
  %t8 = load ptr addrspace(270), ptr %v183, align 4
  %t9 = addrspacecast ptr addrspace(270) %t8 to ptr
  %t10 = addrspacecast ptr %t9 to ptr addrspace(270)
  store ptr addrspace(270) %t10, ptr %t7, align 4
  %t11 = getelementptr inbounds i8, ptr %v185, i64 8
  %t12 = load ptr addrspace(271), ptr %v184, align 4
  %t13 = addrspacecast ptr addrspace(271) %t12 to ptr
  %t14 = addrspacecast ptr %t13 to ptr addrspace(271)
  store ptr addrspace(271) %t14, ptr %t11, align 4
  %t15 = getelementptr inbounds i8, ptr %v185, i64 16
  %t16 = load ptr addrspace(270), ptr %v183, align 4
  %t17 = addrspacecast ptr addrspace(270) %t16 to ptr
  store ptr %t17, ptr %t15, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %v186, ptr align 8 %v185, i64 24, i1 false)
  %t18 = getelementptr inbounds i8, ptr %v186, i64 16
  %t19 = load ptr, ptr %t18, align 8
  %t20 = ptrtoint ptr %t19 to i64
  %t21 = getelementptr inbounds i8, ptr %v186, i64 8
  %t22 = load ptr addrspace(271), ptr %t21, align 4
  %t23 = addrspacecast ptr addrspace(271) %t22 to ptr
  %t24 = ptrtoint ptr %t23 to i64
  %t25 = getelementptr inbounds i8, ptr %v186, i64 4
  %t26 = load ptr addrspace(270), ptr %t25, align 4
  %t27 = addrspacecast ptr addrspace(270) %t26 to ptr
  %t28 = ptrtoint ptr %t27 to i64
  %t29 = call i32 @"??$printf@_K_K_K@n8@@YAHPEBD_K11@Z"(ptr @.str.4, i64 %t28, i64 %t24, i64 %t20)
  ret i32 0
}

define dso_local ptr @"?id@n9@@YAPAXPAX@Z"(ptr %a0) {
L0:
  %v227 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v227, align 4
  %t1 = load ptr addrspace(270), ptr %v227, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  ret ptr %t2
}

define dso_local ptr @"?toU@n9@@YAPAXPAX@Z"(ptr %a0) {
L0:
  %v229 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v229, align 4
  %t1 = load ptr addrspace(270), ptr %v229, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  %t3 = addrspacecast ptr %t2 to ptr addrspace(271)
  %t4 = addrspacecast ptr addrspace(271) %t3 to ptr
  ret ptr %t4
}

define dso_local ptr @"?wide@n9@@YAPEAXPAX@Z"(ptr %a0) {
L0:
  %v231 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v231, align 4
  %t1 = load ptr addrspace(270), ptr %v231, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  ret ptr %t2
}

define dso_local ptr @"?wideu@n9@@YAPEAXPAX@Z"(ptr %a0) {
L0:
  %v233 = alloca ptr addrspace(271), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(271)
  store ptr addrspace(271) %t0, ptr %v233, align 4
  %t1 = load ptr addrspace(271), ptr %v233, align 4
  %t2 = addrspacecast ptr addrspace(271) %t1 to ptr
  ret ptr %t2
}

define dso_local i64 @"?num@n9@@YA_KPAX@Z"(ptr %a0) {
L0:
  %v235 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v235, align 4
  %t1 = load ptr addrspace(270), ptr %v235, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  %t3 = ptrtoint ptr %t2 to i64
  %t4 = trunc i64 %t3 to i32
  %t5 = zext i32 %t4 to i64
  ret i64 %t5
}

define dso_local i32 @"?run@n9@@YAHXZ"() {
L0:
  %v238 = alloca ptr addrspace(270), align 4
  %v239 = alloca ptr addrspace(271), align 4
  %t0 = sext i32 2147487744 to i64
  %t1 = inttoptr i64 %t0 to ptr
  %t2 = addrspacecast ptr %t1 to ptr addrspace(270)
  store ptr addrspace(270) %t2, ptr %v238, align 4
  %t3 = zext i32 2147487744 to i64
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = addrspacecast ptr %t4 to ptr addrspace(271)
  store ptr addrspace(271) %t5, ptr %v239, align 4
  %t6 = load ptr addrspace(271), ptr %v239, align 4
  %t7 = addrspacecast ptr addrspace(271) %t6 to ptr
  %t8 = call ptr @"?wideu@n9@@YAPEAXPAX@Z"(ptr %t7)
  %t9 = ptrtoint ptr %t8 to i64
  %t10 = load ptr addrspace(270), ptr %v238, align 4
  %t11 = addrspacecast ptr addrspace(270) %t10 to ptr
  %t12 = call ptr @"?wide@n9@@YAPEAXPAX@Z"(ptr %t11)
  %t13 = ptrtoint ptr %t12 to i64
  %t14 = call i32 @"??$printf@_K_K@n9@@YAHPEBD_K1@Z"(ptr @.str.5, i64 %t13, i64 %t9)
  ret i32 0
}

define dso_local ptr @"?id@n10@@YAPAXPAX@Z"(ptr %a0) {
L0:
  %v280 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v280, align 4
  %t1 = load ptr addrspace(270), ptr %v280, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  ret ptr %t2
}

define dso_local ptr @"?toU@n10@@YAPAXPAX@Z"(ptr %a0) {
L0:
  %v282 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v282, align 4
  %t1 = load ptr addrspace(270), ptr %v282, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  %t3 = addrspacecast ptr %t2 to ptr addrspace(271)
  %t4 = addrspacecast ptr addrspace(271) %t3 to ptr
  ret ptr %t4
}

define dso_local ptr @"?wide@n10@@YAPEAXPAX@Z"(ptr %a0) {
L0:
  %v284 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v284, align 4
  %t1 = load ptr addrspace(270), ptr %v284, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  ret ptr %t2
}

define dso_local ptr @"?wideu@n10@@YAPEAXPAX@Z"(ptr %a0) {
L0:
  %v286 = alloca ptr addrspace(271), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(271)
  store ptr addrspace(271) %t0, ptr %v286, align 4
  %t1 = load ptr addrspace(271), ptr %v286, align 4
  %t2 = addrspacecast ptr addrspace(271) %t1 to ptr
  ret ptr %t2
}

define dso_local i64 @"?num@n10@@YA_KPAX@Z"(ptr %a0) {
L0:
  %v288 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v288, align 4
  %t1 = load ptr addrspace(270), ptr %v288, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  %t3 = ptrtoint ptr %t2 to i64
  %t4 = trunc i64 %t3 to i32
  %t5 = zext i32 %t4 to i64
  ret i64 %t5
}

define dso_local i32 @"?run@n10@@YAHXZ"() {
L0:
  %v291 = alloca ptr addrspace(270), align 4
  %v292 = alloca ptr addrspace(271), align 4
  %t0 = sext i32 2147487744 to i64
  %t1 = inttoptr i64 %t0 to ptr
  %t2 = addrspacecast ptr %t1 to ptr addrspace(270)
  store ptr addrspace(270) %t2, ptr %v291, align 4
  %t3 = zext i32 2147487744 to i64
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = addrspacecast ptr %t4 to ptr addrspace(271)
  store ptr addrspace(271) %t5, ptr %v292, align 4
  %t6 = load ptr addrspace(270), ptr %v291, align 4
  %t7 = addrspacecast ptr addrspace(270) %t6 to ptr
  %t8 = call ptr @"?id@n10@@YAPAXPAX@Z"(ptr %t7)
  %t9 = addrspacecast ptr %t8 to ptr addrspace(270)
  %t10 = addrspacecast ptr addrspace(270) %t9 to ptr
  %t11 = call ptr @"?wide@n10@@YAPEAXPAX@Z"(ptr %t10)
  %t12 = ptrtoint ptr %t11 to i64
  %t13 = load ptr addrspace(270), ptr %v291, align 4
  %t14 = addrspacecast ptr addrspace(270) %t13 to ptr
  %t15 = call i64 @"?num@n10@@YA_KPAX@Z"(ptr %t14)
  %t16 = call i32 @"??$printf@_K_K@n10@@YAHPEBD_K1@Z"(ptr @.str.5, i64 %t15, i64 %t12)
  ret i32 0
}

define dso_local ptr @"?id@n11@@YAPAXPAX@Z"(ptr %a0) {
L0:
  %v333 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v333, align 4
  %t1 = load ptr addrspace(270), ptr %v333, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  ret ptr %t2
}

define dso_local ptr @"?toU@n11@@YAPAXPAX@Z"(ptr %a0) {
L0:
  %v335 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v335, align 4
  %t1 = load ptr addrspace(270), ptr %v335, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  %t3 = addrspacecast ptr %t2 to ptr addrspace(271)
  %t4 = addrspacecast ptr addrspace(271) %t3 to ptr
  ret ptr %t4
}

define dso_local ptr @"?wide@n11@@YAPEAXPAX@Z"(ptr %a0) {
L0:
  %v337 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v337, align 4
  %t1 = load ptr addrspace(270), ptr %v337, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  ret ptr %t2
}

define dso_local ptr @"?wideu@n11@@YAPEAXPAX@Z"(ptr %a0) {
L0:
  %v339 = alloca ptr addrspace(271), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(271)
  store ptr addrspace(271) %t0, ptr %v339, align 4
  %t1 = load ptr addrspace(271), ptr %v339, align 4
  %t2 = addrspacecast ptr addrspace(271) %t1 to ptr
  ret ptr %t2
}

define dso_local i64 @"?num@n11@@YA_KPAX@Z"(ptr %a0) {
L0:
  %v341 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v341, align 4
  %t1 = load ptr addrspace(270), ptr %v341, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  %t3 = ptrtoint ptr %t2 to i64
  %t4 = trunc i64 %t3 to i32
  %t5 = zext i32 %t4 to i64
  ret i64 %t5
}

define dso_local i32 @"?run@n11@@YAHXZ"() {
L0:
  %v344 = alloca ptr addrspace(270), align 4
  %v345 = alloca ptr addrspace(271), align 4
  %t0 = sext i32 2147487744 to i64
  %t1 = inttoptr i64 %t0 to ptr
  %t2 = addrspacecast ptr %t1 to ptr addrspace(270)
  store ptr addrspace(270) %t2, ptr %v344, align 4
  %t3 = zext i32 2147487744 to i64
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = addrspacecast ptr %t4 to ptr addrspace(271)
  store ptr addrspace(271) %t5, ptr %v345, align 4
  %t6 = load ptr addrspace(270), ptr %v344, align 4
  %t7 = addrspacecast ptr addrspace(270) %t6 to ptr
  %t8 = load ptr addrspace(271), ptr %v345, align 4
  %t9 = addrspacecast ptr addrspace(271) %t8 to ptr
  %t10 = addrspacecast ptr %t7 to ptr addrspace(270)
  %t11 = addrspacecast ptr %t9 to ptr addrspace(270)
  %t12 = icmp eq ptr addrspace(270) %t10, %t11
  %t13 = call i32 @"??$printf@_N@n11@@YAHPEBD_N@Z"(ptr @.str.2, i1 zeroext %t12)
  ret i32 0
}

define dso_local ptr @"?id@n12@@YAPAXPAX@Z"(ptr %a0) {
L0:
  %v386 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v386, align 4
  %t1 = load ptr addrspace(270), ptr %v386, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  ret ptr %t2
}

define dso_local ptr @"?toU@n12@@YAPAXPAX@Z"(ptr %a0) {
L0:
  %v388 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v388, align 4
  %t1 = load ptr addrspace(270), ptr %v388, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  %t3 = addrspacecast ptr %t2 to ptr addrspace(271)
  %t4 = addrspacecast ptr addrspace(271) %t3 to ptr
  ret ptr %t4
}

define dso_local ptr @"?wide@n12@@YAPEAXPAX@Z"(ptr %a0) {
L0:
  %v390 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v390, align 4
  %t1 = load ptr addrspace(270), ptr %v390, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  ret ptr %t2
}

define dso_local ptr @"?wideu@n12@@YAPEAXPAX@Z"(ptr %a0) {
L0:
  %v392 = alloca ptr addrspace(271), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(271)
  store ptr addrspace(271) %t0, ptr %v392, align 4
  %t1 = load ptr addrspace(271), ptr %v392, align 4
  %t2 = addrspacecast ptr addrspace(271) %t1 to ptr
  ret ptr %t2
}

define dso_local i64 @"?num@n12@@YA_KPAX@Z"(ptr %a0) {
L0:
  %v394 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v394, align 4
  %t1 = load ptr addrspace(270), ptr %v394, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  %t3 = ptrtoint ptr %t2 to i64
  %t4 = trunc i64 %t3 to i32
  %t5 = zext i32 %t4 to i64
  ret i64 %t5
}

define dso_local i32 @"?run@n12@@YAHXZ"() {
L0:
  %v397 = alloca ptr addrspace(270), align 4
  %v398 = alloca ptr addrspace(271), align 4
  %v399 = alloca [3 x ptr addrspace(270)], align 4
  %t0 = sext i32 2147487744 to i64
  %t1 = inttoptr i64 %t0 to ptr
  %t2 = addrspacecast ptr %t1 to ptr addrspace(270)
  store ptr addrspace(270) %t2, ptr %v397, align 4
  %t3 = zext i32 2147487744 to i64
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = addrspacecast ptr %t4 to ptr addrspace(271)
  store ptr addrspace(271) %t5, ptr %v398, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v399, i8 0, i64 12, i1 false)
  %t6 = load ptr addrspace(270), ptr %v397, align 4
  %t7 = addrspacecast ptr addrspace(270) %t6 to ptr
  %t8 = addrspacecast ptr %t7 to ptr addrspace(270)
  store ptr addrspace(270) %t8, ptr %v399, align 4
  %t9 = getelementptr inbounds i8, ptr %v399, i64 4
  %t10 = addrspacecast ptr null to ptr addrspace(270)
  store ptr addrspace(270) %t10, ptr %t9, align 4
  %t11 = getelementptr inbounds i8, ptr %v399, i64 8
  %t12 = load ptr addrspace(271), ptr %v398, align 4
  %t13 = addrspacecast ptr addrspace(271) %t12 to ptr
  %t14 = addrspacecast ptr %t13 to ptr addrspace(270)
  %t15 = addrspacecast ptr addrspace(270) %t14 to ptr
  %t16 = addrspacecast ptr %t15 to ptr addrspace(270)
  store ptr addrspace(270) %t16, ptr %t11, align 4
  %t17 = sext i32 2 to i64
  %t18 = mul i64 %t17, 4
  %t19 = getelementptr inbounds i8, ptr %v399, i64 %t18
  %t20 = load ptr addrspace(270), ptr %t19, align 4
  %t21 = addrspacecast ptr addrspace(270) %t20 to ptr
  %t22 = load ptr addrspace(270), ptr %v397, align 4
  %t23 = addrspacecast ptr addrspace(270) %t22 to ptr
  %t24 = addrspacecast ptr %t21 to ptr addrspace(270)
  %t25 = addrspacecast ptr %t23 to ptr addrspace(270)
  %t26 = icmp eq ptr addrspace(270) %t24, %t25
  %t27 = sext i32 1 to i64
  %t28 = mul i64 %t27, 4
  %t29 = getelementptr inbounds i8, ptr %v399, i64 %t28
  %t30 = load ptr addrspace(270), ptr %t29, align 4
  %t31 = addrspacecast ptr addrspace(270) %t30 to ptr
  %t32 = icmp eq ptr %t31, null
  %t33 = sext i32 0 to i64
  %t34 = mul i64 %t33, 4
  %t35 = getelementptr inbounds i8, ptr %v399, i64 %t34
  %t36 = load ptr addrspace(270), ptr %t35, align 4
  %t37 = addrspacecast ptr addrspace(270) %t36 to ptr
  %t38 = load ptr addrspace(270), ptr %v397, align 4
  %t39 = addrspacecast ptr addrspace(270) %t38 to ptr
  %t40 = addrspacecast ptr %t37 to ptr addrspace(270)
  %t41 = addrspacecast ptr %t39 to ptr addrspace(270)
  %t42 = icmp eq ptr addrspace(270) %t40, %t41
  %t43 = trunc i64 12 to i32
  %t44 = call i32 @"??$printf@H_N_N_N@n12@@YAHPEBDH_N11@Z"(ptr @.str.6, i32 %t43, i1 zeroext %t42, i1 zeroext %t32, i1 zeroext %t26)
  ret i32 0
}

define dso_local ptr @"?id@n13@@YAPAXPAX@Z"(ptr %a0) {
L0:
  %v440 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v440, align 4
  %t1 = load ptr addrspace(270), ptr %v440, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  ret ptr %t2
}

define dso_local ptr @"?toU@n13@@YAPAXPAX@Z"(ptr %a0) {
L0:
  %v442 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v442, align 4
  %t1 = load ptr addrspace(270), ptr %v442, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  %t3 = addrspacecast ptr %t2 to ptr addrspace(271)
  %t4 = addrspacecast ptr addrspace(271) %t3 to ptr
  ret ptr %t4
}

define dso_local ptr @"?wide@n13@@YAPEAXPAX@Z"(ptr %a0) {
L0:
  %v444 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v444, align 4
  %t1 = load ptr addrspace(270), ptr %v444, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  ret ptr %t2
}

define dso_local ptr @"?wideu@n13@@YAPEAXPAX@Z"(ptr %a0) {
L0:
  %v446 = alloca ptr addrspace(271), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(271)
  store ptr addrspace(271) %t0, ptr %v446, align 4
  %t1 = load ptr addrspace(271), ptr %v446, align 4
  %t2 = addrspacecast ptr addrspace(271) %t1 to ptr
  ret ptr %t2
}

define dso_local i64 @"?num@n13@@YA_KPAX@Z"(ptr %a0) {
L0:
  %v448 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v448, align 4
  %t1 = load ptr addrspace(270), ptr %v448, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  %t3 = ptrtoint ptr %t2 to i64
  %t4 = trunc i64 %t3 to i32
  %t5 = zext i32 %t4 to i64
  ret i64 %t5
}

define dso_local i32 @"?run@n13@@YAHXZ"() {
L0:
  %v451 = alloca ptr addrspace(270), align 4
  %v452 = alloca ptr addrspace(271), align 4
  %v453 = alloca ptr addrspace(270), align 4
  %v454 = alloca ptr, align 8
  %v455 = alloca ptr addrspace(270), align 4
  %t0 = sext i32 2147487744 to i64
  %t1 = inttoptr i64 %t0 to ptr
  %t2 = addrspacecast ptr %t1 to ptr addrspace(270)
  store ptr addrspace(270) %t2, ptr %v451, align 4
  %t3 = zext i32 2147487744 to i64
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = addrspacecast ptr %t4 to ptr addrspace(271)
  store ptr addrspace(271) %t5, ptr %v452, align 4
  %t6 = sext i32 4096 to i64
  %t7 = inttoptr i64 %t6 to ptr
  %t8 = addrspacecast ptr %t7 to ptr addrspace(270)
  store ptr addrspace(270) %t8, ptr %v453, align 4
  %t9 = load ptr addrspace(270), ptr %v453, align 4
  %t10 = addrspacecast ptr addrspace(270) %t9 to ptr
  %t11 = sext i32 5 to i64
  %t12 = getelementptr inbounds i8, ptr %t10, i64 %t11
  %t13 = addrspacecast ptr %t12 to ptr addrspace(270)
  %t14 = addrspacecast ptr addrspace(270) %t13 to ptr
  %t15 = addrspacecast ptr %t14 to ptr addrspace(270)
  store ptr addrspace(270) %t15, ptr %v453, align 4
  %t16 = load ptr addrspace(270), ptr %v453, align 4
  %t17 = addrspacecast ptr addrspace(270) %t16 to ptr
  %t18 = getelementptr inbounds i8, ptr %t17, i64 1
  %t19 = addrspacecast ptr %t18 to ptr addrspace(270)
  store ptr addrspace(270) %t19, ptr %v453, align 4
  %t20 = load ptr addrspace(270), ptr %v453, align 4
  %t21 = addrspacecast ptr addrspace(270) %t20 to ptr
  %t22 = sext i32 1 to i64
  %t23 = getelementptr inbounds i8, ptr %t21, i64 %t22
  %t24 = addrspacecast ptr %t23 to ptr addrspace(270)
  %t25 = addrspacecast ptr addrspace(270) %t24 to ptr
  store ptr %t25, ptr %v454, align 8
  %t26 = load ptr, ptr %v454, align 8
  %t27 = load ptr addrspace(270), ptr %v453, align 4
  %t28 = addrspacecast ptr addrspace(270) %t27 to ptr
  %t29 = ptrtoint ptr %t26 to i64
  %t30 = ptrtoint ptr %t28 to i64
  %t31 = sub i64 %t29, %t30
  %t32 = load ptr addrspace(270), ptr %v453, align 4
  %t33 = addrspacecast ptr addrspace(270) %t32 to ptr
  %t34 = load ptr, ptr %v454, align 8
  %t35 = icmp ult ptr %t33, %t34
  %t36 = load ptr, ptr %v454, align 8
  %t37 = ptrtoint ptr %t36 to i64
  %t38 = call i32 @"??$printf@_K_N_J@n13@@YAHPEBD_K_N_J@Z"(ptr @.str.7, i64 %t37, i1 zeroext %t35, i64 %t31)
  %t39 = load ptr addrspace(270), ptr %v453, align 4
  %t40 = addrspacecast ptr addrspace(270) %t39 to ptr
  %t41 = addrspacecast ptr %t40 to ptr addrspace(270)
  store ptr addrspace(270) %t41, ptr %v455, align 4
  %t42 = load ptr addrspace(270), ptr %v453, align 4
  %t43 = addrspacecast ptr addrspace(270) %t42 to ptr
  %t44 = icmp ne ptr %t43, null
  %t45 = xor i1 %t44, true
  %t46 = trunc i64 4 to i32
  %t47 = call i32 @"??$printf@H_N@n13@@YAHPEBDH_N@Z"(ptr @.str.1, i32 %t46, i1 zeroext %t45)
  ret i32 0
}

define dso_local ptr @"?id@n14@@YAPAXPAX@Z"(ptr %a0) {
L0:
  %v496 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v496, align 4
  %t1 = load ptr addrspace(270), ptr %v496, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  ret ptr %t2
}

define dso_local ptr @"?toU@n14@@YAPAXPAX@Z"(ptr %a0) {
L0:
  %v498 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v498, align 4
  %t1 = load ptr addrspace(270), ptr %v498, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  %t3 = addrspacecast ptr %t2 to ptr addrspace(271)
  %t4 = addrspacecast ptr addrspace(271) %t3 to ptr
  ret ptr %t4
}

define dso_local ptr @"?wide@n14@@YAPEAXPAX@Z"(ptr %a0) {
L0:
  %v500 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v500, align 4
  %t1 = load ptr addrspace(270), ptr %v500, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  ret ptr %t2
}

define dso_local ptr @"?wideu@n14@@YAPEAXPAX@Z"(ptr %a0) {
L0:
  %v502 = alloca ptr addrspace(271), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(271)
  store ptr addrspace(271) %t0, ptr %v502, align 4
  %t1 = load ptr addrspace(271), ptr %v502, align 4
  %t2 = addrspacecast ptr addrspace(271) %t1 to ptr
  ret ptr %t2
}

define dso_local i64 @"?num@n14@@YA_KPAX@Z"(ptr %a0) {
L0:
  %v504 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v504, align 4
  %t1 = load ptr addrspace(270), ptr %v504, align 4
  %t2 = addrspacecast ptr addrspace(270) %t1 to ptr
  %t3 = ptrtoint ptr %t2 to i64
  %t4 = trunc i64 %t3 to i32
  %t5 = zext i32 %t4 to i64
  ret i64 %t5
}

define dso_local i32 @"?run@n14@@YAHXZ"() {
L0:
  %v507 = alloca ptr addrspace(270), align 4
  %v508 = alloca ptr addrspace(271), align 4
  %v509 = alloca ptr addrspace(270), align 4
  %v510 = alloca ptr addrspace(270), align 4
  %v511 = alloca ptr addrspace(270), align 4
  %t0 = sext i32 2147487744 to i64
  %t1 = inttoptr i64 %t0 to ptr
  %t2 = addrspacecast ptr %t1 to ptr addrspace(270)
  store ptr addrspace(270) %t2, ptr %v507, align 4
  %t3 = zext i32 2147487744 to i64
  %t4 = inttoptr i64 %t3 to ptr
  %t5 = addrspacecast ptr %t4 to ptr addrspace(271)
  store ptr addrspace(271) %t5, ptr %v508, align 4
  %t6 = addrspacecast ptr null to ptr addrspace(270)
  store ptr addrspace(270) %t6, ptr %v509, align 4
  %t7 = load ptr addrspace(270), ptr %v509, align 4
  %t8 = addrspacecast ptr addrspace(270) %t7 to ptr
  %t9 = sext i32 3 to i64
  %t10 = mul i64 %t9, 4
  %t11 = getelementptr inbounds i8, ptr %t8, i64 %t10
  %t12 = addrspacecast ptr %t11 to ptr addrspace(270)
  %t13 = addrspacecast ptr addrspace(270) %t12 to ptr
  %t14 = addrspacecast ptr %t13 to ptr addrspace(270)
  store ptr addrspace(270) %t14, ptr %v510, align 4
  %t15 = load ptr addrspace(270), ptr %v510, align 4
  %t16 = addrspacecast ptr addrspace(270) %t15 to ptr
  %t17 = load ptr addrspace(270), ptr %v509, align 4
  %t18 = addrspacecast ptr addrspace(270) %t17 to ptr
  %t19 = ptrtoint ptr %t16 to i64
  %t20 = ptrtoint ptr %t18 to i64
  %t21 = sub i64 %t19, %t20
  %t22 = sdiv exact i64 %t21, 4
  %t23 = trunc i64 %t22 to i32
  %t24 = load ptr addrspace(270), ptr %v510, align 4
  %t25 = addrspacecast ptr addrspace(270) %t24 to ptr
  %t26 = load ptr addrspace(270), ptr %v509, align 4
  %t27 = addrspacecast ptr addrspace(270) %t26 to ptr
  %t28 = ptrtoint ptr %t25 to i64
  %t29 = ptrtoint ptr %t27 to i64
  %t30 = sub i64 %t28, %t29
  %t31 = sdiv exact i64 %t30, 4
  %t32 = trunc i64 %t31 to i32
  %t33 = call i32 @"??$printf@HH@n14@@YAHPEBDHH@Z"(ptr @.str.1, i32 %t32, i32 %t23)
  %t34 = load ptr addrspace(270), ptr %v510, align 4
  %t35 = addrspacecast ptr addrspace(270) %t34 to ptr
  %t36 = sext i32 2 to i64
  %t37 = sub i64 0, %t36
  %t38 = mul i64 %t37, 4
  %t39 = getelementptr inbounds i8, ptr %t35, i64 %t38
  %t40 = addrspacecast ptr %t39 to ptr addrspace(270)
  %t41 = addrspacecast ptr addrspace(270) %t40 to ptr
  %t42 = addrspacecast ptr %t41 to ptr addrspace(270)
  store ptr addrspace(270) %t42, ptr %v510, align 4
  %t43 = load ptr addrspace(270), ptr %v510, align 4
  %t44 = addrspacecast ptr addrspace(270) %t43 to ptr
  %t45 = mul i64 1, 4
  %t46 = getelementptr inbounds i8, ptr %t44, i64 %t45
  %t47 = addrspacecast ptr %t46 to ptr addrspace(270)
  store ptr addrspace(270) %t47, ptr %v510, align 4
  %t48 = load ptr addrspace(270), ptr %v510, align 4
  %t49 = addrspacecast ptr addrspace(270) %t48 to ptr
  %t50 = load ptr addrspace(270), ptr %v509, align 4
  %t51 = addrspacecast ptr addrspace(270) %t50 to ptr
  %t52 = ptrtoint ptr %t49 to i64
  %t53 = ptrtoint ptr %t51 to i64
  %t54 = sub i64 %t52, %t53
  %t55 = sdiv exact i64 %t54, 4
  %t56 = trunc i64 %t55 to i32
  %t57 = call i32 @"??$printf@H@n14@@YAHPEBDH@Z"(ptr @.str.2, i32 %t56)
  %t58 = load ptr addrspace(270), ptr %v510, align 4
  %t59 = addrspacecast ptr addrspace(270) %t58 to ptr
  %t60 = addrspacecast ptr %t59 to ptr addrspace(270)
  store ptr addrspace(270) %t60, ptr %v511, align 4
  %t61 = load ptr addrspace(270), ptr %v511, align 4
  %t62 = addrspacecast ptr addrspace(270) %t61 to ptr
  %t63 = load ptr addrspace(270), ptr %v510, align 4
  %t64 = addrspacecast ptr addrspace(270) %t63 to ptr
  %t65 = addrspacecast ptr %t62 to ptr addrspace(270)
  %t66 = addrspacecast ptr %t64 to ptr addrspace(270)
  %t67 = icmp eq ptr addrspace(270) %t65, %t66
  br i1 %t67, label %L1, label %L2
L1:
  %t68 = load ptr addrspace(270), ptr %v511, align 4
  %t69 = addrspacecast ptr addrspace(270) %t68 to ptr
  %t70 = icmp ne ptr %t69, null
  br label %L2
L2:
  %t71 = phi i1 [ false, %L0 ], [ %t70, %L1 ]
  br i1 %t71, label %L3, label %L4
L3:
  %t72 = load ptr addrspace(270), ptr %v511, align 4
  %t73 = addrspacecast ptr addrspace(270) %t72 to ptr
  %t74 = load ptr addrspace(270), ptr %v509, align 4
  %t75 = addrspacecast ptr addrspace(270) %t74 to ptr
  %t76 = addrspacecast ptr %t73 to ptr addrspace(270)
  %t77 = addrspacecast ptr %t75 to ptr addrspace(270)
  %t78 = icmp ugt ptr addrspace(270) %t76, %t77
  br label %L4
L4:
  %t79 = phi i1 [ false, %L2 ], [ %t78, %L3 ]
  %t80 = call i32 @"??$printf@_N@n14@@YAHPEBD_N@Z"(ptr @.str.8, i1 zeroext %t79)
  ret i32 0
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %v513 = alloca i32, align 4
  store i32 7, ptr %v513, align 4
  %t0 = load i32, ptr %v513, align 4
  %t1 = mul i32 %t0, 31
  %t2 = call i32 @"?run@n0@@YAHXZ"()
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr %v513, align 4
  %t4 = load i32, ptr %v513, align 4
  %t5 = mul i32 %t4, 31
  %t6 = call i32 @"?run@n1@@YAHXZ"()
  %t7 = add i32 %t5, %t6
  store i32 %t7, ptr %v513, align 4
  %t8 = load i32, ptr %v513, align 4
  %t9 = mul i32 %t8, 31
  %t10 = call i32 @"?run@n2@@YAHXZ"()
  %t11 = add i32 %t9, %t10
  store i32 %t11, ptr %v513, align 4
  %t12 = load i32, ptr %v513, align 4
  %t13 = mul i32 %t12, 31
  %t14 = call i32 @"?run@n3@@YAHXZ"()
  %t15 = add i32 %t13, %t14
  store i32 %t15, ptr %v513, align 4
  %t16 = load i32, ptr %v513, align 4
  %t17 = mul i32 %t16, 31
  %t18 = call i32 @"?run@n4@@YAHXZ"()
  %t19 = add i32 %t17, %t18
  store i32 %t19, ptr %v513, align 4
  %t20 = load i32, ptr %v513, align 4
  %t21 = mul i32 %t20, 31
  %t22 = call i32 @"?run@n5@@YAHXZ"()
  %t23 = add i32 %t21, %t22
  store i32 %t23, ptr %v513, align 4
  %t24 = load i32, ptr %v513, align 4
  %t25 = mul i32 %t24, 31
  %t26 = load i32, ptr @"?said@n5@@3IA", align 4
  %t27 = add i32 %t25, %t26
  store i32 %t27, ptr %v513, align 4
  %t28 = load i32, ptr %v513, align 4
  %t29 = mul i32 %t28, 31
  %t30 = call i32 @"?run@n6@@YAHXZ"()
  %t31 = add i32 %t29, %t30
  store i32 %t31, ptr %v513, align 4
  %t32 = load i32, ptr %v513, align 4
  %t33 = mul i32 %t32, 31
  %t34 = load i32, ptr @"?said@n6@@3IA", align 4
  %t35 = add i32 %t33, %t34
  store i32 %t35, ptr %v513, align 4
  %t36 = load i32, ptr %v513, align 4
  %t37 = mul i32 %t36, 31
  %t38 = call i32 @"?run@n7@@YAHXZ"()
  %t39 = add i32 %t37, %t38
  store i32 %t39, ptr %v513, align 4
  %t40 = load i32, ptr %v513, align 4
  %t41 = mul i32 %t40, 31
  %t42 = call i32 @"?run@n8@@YAHXZ"()
  %t43 = add i32 %t41, %t42
  store i32 %t43, ptr %v513, align 4
  %t44 = load i32, ptr %v513, align 4
  %t45 = mul i32 %t44, 31
  %t46 = load i32, ptr @"?said@n8@@3IA", align 4
  %t47 = add i32 %t45, %t46
  store i32 %t47, ptr %v513, align 4
  %t48 = load i32, ptr %v513, align 4
  %t49 = mul i32 %t48, 31
  %t50 = call i32 @"?run@n9@@YAHXZ"()
  %t51 = add i32 %t49, %t50
  store i32 %t51, ptr %v513, align 4
  %t52 = load i32, ptr %v513, align 4
  %t53 = mul i32 %t52, 31
  %t54 = load i32, ptr @"?said@n9@@3IA", align 4
  %t55 = add i32 %t53, %t54
  store i32 %t55, ptr %v513, align 4
  %t56 = load i32, ptr %v513, align 4
  %t57 = mul i32 %t56, 31
  %t58 = call i32 @"?run@n10@@YAHXZ"()
  %t59 = add i32 %t57, %t58
  store i32 %t59, ptr %v513, align 4
  %t60 = load i32, ptr %v513, align 4
  %t61 = mul i32 %t60, 31
  %t62 = load i32, ptr @"?said@n10@@3IA", align 4
  %t63 = add i32 %t61, %t62
  store i32 %t63, ptr %v513, align 4
  %t64 = load i32, ptr %v513, align 4
  %t65 = mul i32 %t64, 31
  %t66 = call i32 @"?run@n11@@YAHXZ"()
  %t67 = add i32 %t65, %t66
  store i32 %t67, ptr %v513, align 4
  %t68 = load i32, ptr %v513, align 4
  %t69 = mul i32 %t68, 31
  %t70 = load i32, ptr @"?said@n11@@3IA", align 4
  %t71 = add i32 %t69, %t70
  store i32 %t71, ptr %v513, align 4
  %t72 = load i32, ptr %v513, align 4
  %t73 = mul i32 %t72, 31
  %t74 = call i32 @"?run@n12@@YAHXZ"()
  %t75 = add i32 %t73, %t74
  store i32 %t75, ptr %v513, align 4
  %t76 = load i32, ptr %v513, align 4
  %t77 = mul i32 %t76, 31
  %t78 = load i32, ptr @"?said@n12@@3IA", align 4
  %t79 = add i32 %t77, %t78
  store i32 %t79, ptr %v513, align 4
  %t80 = load i32, ptr %v513, align 4
  %t81 = mul i32 %t80, 31
  %t82 = call i32 @"?run@n13@@YAHXZ"()
  %t83 = add i32 %t81, %t82
  store i32 %t83, ptr %v513, align 4
  %t84 = load i32, ptr %v513, align 4
  %t85 = mul i32 %t84, 31
  %t86 = load i32, ptr @"?said@n13@@3IA", align 4
  %t87 = add i32 %t85, %t86
  store i32 %t87, ptr %v513, align 4
  %t88 = load i32, ptr %v513, align 4
  %t89 = mul i32 %t88, 31
  %t90 = call i32 @"?run@n14@@YAHXZ"()
  %t91 = add i32 %t89, %t90
  store i32 %t91, ptr %v513, align 4
  %t92 = load i32, ptr %v513, align 4
  %t93 = mul i32 %t92, 31
  %t94 = load i32, ptr @"?said@n14@@3IA", align 4
  %t95 = add i32 %t93, %t94
  store i32 %t95, ptr %v513, align 4
  %t96 = load i32, ptr %v513, align 4
  ret i32 %t96
}

define linkonce_odr dso_local i32 @"??$printf@_N_N_KH_NHH@n5@@YAHPEBD_N1_KH1HH@Z"(ptr %a0, i1 zeroext %a1, i1 zeroext %a2, i64 %a3, i32 %a4, i1 zeroext %a5, i32 %a6, i32 %a7) comdat {
L0:
  %v62 = alloca ptr, align 8
  %v515 = alloca i8, align 1
  %v516 = alloca i8, align 1
  %v517 = alloca i64, align 8
  %v518 = alloca i32, align 4
  %v519 = alloca i8, align 1
  %v520 = alloca i32, align 4
  %v521 = alloca i32, align 4
  store ptr %a0, ptr %v62, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v515, align 1
  %t1 = zext i1 %a2 to i8
  store i8 %t1, ptr %v516, align 1
  store i64 %a3, ptr %v517, align 8
  store i32 %a4, ptr %v518, align 4
  %t2 = zext i1 %a5 to i8
  store i8 %t2, ptr %v519, align 1
  store i32 %a6, ptr %v520, align 4
  store i32 %a7, ptr %v521, align 4
  br label %L1
L1:
  %t3 = load ptr, ptr %v62, align 8
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load ptr, ptr %v62, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 1
  store ptr %t8, ptr %v62, align 8
  %t9 = load i8, ptr %t7, align 1
  %t10 = sext i8 %t9 to i32
  call void @"?say@n5@@YAXH@Z"(i32 %t10)
  br label %L1
L3:
  %t11 = load i8, ptr %v515, align 1
  %t12 = trunc i8 %t11 to i1
  %t13 = zext i1 %t12 to i32
  call void @"?say@n5@@YAXH@Z"(i32 %t13)
  %t14 = load i8, ptr %v516, align 1
  %t15 = trunc i8 %t14 to i1
  %t16 = zext i1 %t15 to i32
  call void @"?say@n5@@YAXH@Z"(i32 %t16)
  %t17 = load i64, ptr %v517, align 8
  %t18 = trunc i64 %t17 to i32
  call void @"?say@n5@@YAXH@Z"(i32 %t18)
  %t19 = load i32, ptr %v518, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t19)
  %t20 = load i8, ptr %v519, align 1
  %t21 = trunc i8 %t20 to i1
  %t22 = zext i1 %t21 to i32
  call void @"?say@n5@@YAXH@Z"(i32 %t22)
  %t23 = load i32, ptr %v520, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t23)
  %t24 = load i32, ptr %v521, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t24)
  ret i32 0
}

$"??$printf@_N_N_KH_NHH@n5@@YAHPEBD_N1_KH1HH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_NH@n5@@YAHPEBD_NH@Z"(ptr %a0, i1 zeroext %a1, i32 %a2) comdat {
L0:
  %v62 = alloca ptr, align 8
  %v515 = alloca i8, align 1
  %v516 = alloca i32, align 4
  store ptr %a0, ptr %v62, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v515, align 1
  store i32 %a2, ptr %v516, align 4
  br label %L1
L1:
  %t1 = load ptr, ptr %v62, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = load ptr, ptr %v62, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v62, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  call void @"?say@n5@@YAXH@Z"(i32 %t8)
  br label %L1
L3:
  %t9 = load i8, ptr %v515, align 1
  %t10 = trunc i8 %t9 to i1
  %t11 = zext i1 %t10 to i32
  call void @"?say@n5@@YAXH@Z"(i32 %t11)
  %t12 = load i32, ptr %v516, align 4
  call void @"?say@n5@@YAXH@Z"(i32 %t12)
  ret i32 0
}

$"??$printf@_NH@n5@@YAHPEBD_NH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N@n5@@YAHPEBD_N@Z"(ptr %a0, i1 zeroext %a1) comdat {
L0:
  %v62 = alloca ptr, align 8
  %v515 = alloca i8, align 1
  store ptr %a0, ptr %v62, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v515, align 1
  br label %L1
L1:
  %t1 = load ptr, ptr %v62, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = load ptr, ptr %v62, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v62, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  call void @"?say@n5@@YAXH@Z"(i32 %t8)
  br label %L1
L3:
  %t9 = load i8, ptr %v515, align 1
  %t10 = trunc i8 %t9 to i1
  %t11 = zext i1 %t10 to i32
  call void @"?say@n5@@YAXH@Z"(i32 %t11)
  ret i32 0
}

$"??$printf@_N@n5@@YAHPEBD_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$ptr@H@n6@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v103 = alloca ptr, align 8
  store ptr %a0, ptr %v103, align 8
  %t0 = trunc i64 4 to i32
  ret i32 %t0
}

$"??$ptr@H@n6@@YAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$which@PEAH@n6@@YAHPEAH@Z"(ptr %a0) comdat {
L0:
  %v99 = alloca ptr, align 8
  store ptr %a0, ptr %v99, align 8
  %t0 = trunc i64 8 to i32
  ret i32 %t0
}

$"??$which@PEAH@n6@@YAHPEAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$which@PAH@n6@@YAHPAH@Z"(ptr %a0) comdat {
L0:
  %v99 = alloca ptr addrspace(270), align 4
  %t0 = addrspacecast ptr %a0 to ptr addrspace(270)
  store ptr addrspace(270) %t0, ptr %v99, align 4
  %t1 = trunc i64 4 to i32
  ret i32 %t1
}

$"??$which@PAH@n6@@YAHPAH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HHHHHH@n6@@YAHPEBDHHHHHH@Z"(ptr %a0, i32 %a1, i32 %a2, i32 %a3, i32 %a4, i32 %a5, i32 %a6) comdat {
L0:
  %v94 = alloca ptr, align 8
  %v515 = alloca i32, align 4
  %v516 = alloca i32, align 4
  %v517 = alloca i32, align 4
  %v518 = alloca i32, align 4
  %v519 = alloca i32, align 4
  %v520 = alloca i32, align 4
  store ptr %a0, ptr %v94, align 8
  store i32 %a1, ptr %v515, align 4
  store i32 %a2, ptr %v516, align 4
  store i32 %a3, ptr %v517, align 4
  store i32 %a4, ptr %v518, align 4
  store i32 %a5, ptr %v519, align 4
  store i32 %a6, ptr %v520, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v94, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v94, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v94, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n6@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v515, align 4
  call void @"?say@n6@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v516, align 4
  call void @"?say@n6@@YAXH@Z"(i32 %t9)
  %t10 = load i32, ptr %v517, align 4
  call void @"?say@n6@@YAXH@Z"(i32 %t10)
  %t11 = load i32, ptr %v518, align 4
  call void @"?say@n6@@YAXH@Z"(i32 %t11)
  %t12 = load i32, ptr %v519, align 4
  call void @"?say@n6@@YAXH@Z"(i32 %t12)
  %t13 = load i32, ptr %v520, align 4
  call void @"?say@n6@@YAXH@Z"(i32 %t13)
  ret i32 0
}

$"??$printf@HHHHHH@n6@@YAHPEBDHHHHHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H_N@n6@@YAHPEBDH_N@Z"(ptr %a0, i32 %a1, i1 zeroext %a2) comdat {
L0:
  %v94 = alloca ptr, align 8
  %v515 = alloca i32, align 4
  %v516 = alloca i8, align 1
  store ptr %a0, ptr %v94, align 8
  store i32 %a1, ptr %v515, align 4
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v516, align 1
  br label %L1
L1:
  %t1 = load ptr, ptr %v94, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = load ptr, ptr %v94, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v94, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  call void @"?say@n6@@YAXH@Z"(i32 %t8)
  br label %L1
L3:
  %t9 = load i32, ptr %v515, align 4
  call void @"?say@n6@@YAXH@Z"(i32 %t9)
  %t10 = load i8, ptr %v516, align 1
  %t11 = trunc i8 %t10 to i1
  %t12 = zext i1 %t11 to i32
  call void @"?say@n6@@YAXH@Z"(i32 %t12)
  ret i32 0
}

$"??$printf@H_N@n6@@YAHPEBDH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N@n6@@YAHPEBD_N@Z"(ptr %a0, i1 zeroext %a1) comdat {
L0:
  %v94 = alloca ptr, align 8
  %v515 = alloca i8, align 1
  store ptr %a0, ptr %v94, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v515, align 1
  br label %L1
L1:
  %t1 = load ptr, ptr %v94, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = load ptr, ptr %v94, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v94, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  call void @"?say@n6@@YAXH@Z"(i32 %t8)
  br label %L1
L3:
  %t9 = load i8, ptr %v515, align 1
  %t10 = trunc i8 %t9 to i1
  %t11 = zext i1 %t10 to i32
  call void @"?say@n6@@YAXH@Z"(i32 %t11)
  ret i32 0
}

$"??$printf@_N@n6@@YAHPEBD_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_K_K_K@n8@@YAHPEBD_K11@Z"(ptr %a0, i64 %a1, i64 %a2, i64 %a3) comdat {
L0:
  %v139 = alloca ptr, align 8
  %v515 = alloca i64, align 8
  %v516 = alloca i64, align 8
  %v517 = alloca i64, align 8
  store ptr %a0, ptr %v139, align 8
  store i64 %a1, ptr %v515, align 8
  store i64 %a2, ptr %v516, align 8
  store i64 %a3, ptr %v517, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v139, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v139, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v139, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n8@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i64, ptr %v515, align 8
  %t9 = trunc i64 %t8 to i32
  call void @"?say@n8@@YAXH@Z"(i32 %t9)
  %t10 = load i64, ptr %v516, align 8
  %t11 = trunc i64 %t10 to i32
  call void @"?say@n8@@YAXH@Z"(i32 %t11)
  %t12 = load i64, ptr %v517, align 8
  %t13 = trunc i64 %t12 to i32
  call void @"?say@n8@@YAXH@Z"(i32 %t13)
  ret i32 0
}

$"??$printf@_K_K_K@n8@@YAHPEBD_K11@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_K_K@n9@@YAHPEBD_K1@Z"(ptr %a0, i64 %a1, i64 %a2) comdat {
L0:
  %v194 = alloca ptr, align 8
  %v515 = alloca i64, align 8
  %v516 = alloca i64, align 8
  store ptr %a0, ptr %v194, align 8
  store i64 %a1, ptr %v515, align 8
  store i64 %a2, ptr %v516, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v194, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v194, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v194, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n9@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i64, ptr %v515, align 8
  %t9 = trunc i64 %t8 to i32
  call void @"?say@n9@@YAXH@Z"(i32 %t9)
  %t10 = load i64, ptr %v516, align 8
  %t11 = trunc i64 %t10 to i32
  call void @"?say@n9@@YAXH@Z"(i32 %t11)
  ret i32 0
}

$"??$printf@_K_K@n9@@YAHPEBD_K1@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_K_K@n10@@YAHPEBD_K1@Z"(ptr %a0, i64 %a1, i64 %a2) comdat {
L0:
  %v247 = alloca ptr, align 8
  %v515 = alloca i64, align 8
  %v516 = alloca i64, align 8
  store ptr %a0, ptr %v247, align 8
  store i64 %a1, ptr %v515, align 8
  store i64 %a2, ptr %v516, align 8
  br label %L1
L1:
  %t0 = load ptr, ptr %v247, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v247, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v247, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n10@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i64, ptr %v515, align 8
  %t9 = trunc i64 %t8 to i32
  call void @"?say@n10@@YAXH@Z"(i32 %t9)
  %t10 = load i64, ptr %v516, align 8
  %t11 = trunc i64 %t10 to i32
  call void @"?say@n10@@YAXH@Z"(i32 %t11)
  ret i32 0
}

$"??$printf@_K_K@n10@@YAHPEBD_K1@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N@n11@@YAHPEBD_N@Z"(ptr %a0, i1 zeroext %a1) comdat {
L0:
  %v300 = alloca ptr, align 8
  %v515 = alloca i8, align 1
  store ptr %a0, ptr %v300, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v515, align 1
  br label %L1
L1:
  %t1 = load ptr, ptr %v300, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = load ptr, ptr %v300, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v300, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  call void @"?say@n11@@YAXH@Z"(i32 %t8)
  br label %L1
L3:
  %t9 = load i8, ptr %v515, align 1
  %t10 = trunc i8 %t9 to i1
  %t11 = zext i1 %t10 to i32
  call void @"?say@n11@@YAXH@Z"(i32 %t11)
  ret i32 0
}

$"??$printf@_N@n11@@YAHPEBD_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H_N_N_N@n12@@YAHPEBDH_N11@Z"(ptr %a0, i32 %a1, i1 zeroext %a2, i1 zeroext %a3, i1 zeroext %a4) comdat {
L0:
  %v353 = alloca ptr, align 8
  %v515 = alloca i32, align 4
  %v516 = alloca i8, align 1
  %v517 = alloca i8, align 1
  %v518 = alloca i8, align 1
  store ptr %a0, ptr %v353, align 8
  store i32 %a1, ptr %v515, align 4
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v516, align 1
  %t1 = zext i1 %a3 to i8
  store i8 %t1, ptr %v517, align 1
  %t2 = zext i1 %a4 to i8
  store i8 %t2, ptr %v518, align 1
  br label %L1
L1:
  %t3 = load ptr, ptr %v353, align 8
  %t4 = load i8, ptr %t3, align 1
  %t5 = sext i8 %t4 to i32
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %L2, label %L3
L2:
  %t7 = load ptr, ptr %v353, align 8
  %t8 = getelementptr inbounds i8, ptr %t7, i64 1
  store ptr %t8, ptr %v353, align 8
  %t9 = load i8, ptr %t7, align 1
  %t10 = sext i8 %t9 to i32
  call void @"?say@n12@@YAXH@Z"(i32 %t10)
  br label %L1
L3:
  %t11 = load i32, ptr %v515, align 4
  call void @"?say@n12@@YAXH@Z"(i32 %t11)
  %t12 = load i8, ptr %v516, align 1
  %t13 = trunc i8 %t12 to i1
  %t14 = zext i1 %t13 to i32
  call void @"?say@n12@@YAXH@Z"(i32 %t14)
  %t15 = load i8, ptr %v517, align 1
  %t16 = trunc i8 %t15 to i1
  %t17 = zext i1 %t16 to i32
  call void @"?say@n12@@YAXH@Z"(i32 %t17)
  %t18 = load i8, ptr %v518, align 1
  %t19 = trunc i8 %t18 to i1
  %t20 = zext i1 %t19 to i32
  call void @"?say@n12@@YAXH@Z"(i32 %t20)
  ret i32 0
}

$"??$printf@H_N_N_N@n12@@YAHPEBDH_N11@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_K_N_J@n13@@YAHPEBD_K_N_J@Z"(ptr %a0, i64 %a1, i1 zeroext %a2, i64 %a3) comdat {
L0:
  %v407 = alloca ptr, align 8
  %v515 = alloca i64, align 8
  %v516 = alloca i8, align 1
  %v517 = alloca i64, align 8
  store ptr %a0, ptr %v407, align 8
  store i64 %a1, ptr %v515, align 8
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v516, align 1
  store i64 %a3, ptr %v517, align 8
  br label %L1
L1:
  %t1 = load ptr, ptr %v407, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = load ptr, ptr %v407, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v407, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  call void @"?say@n13@@YAXH@Z"(i32 %t8)
  br label %L1
L3:
  %t9 = load i64, ptr %v515, align 8
  %t10 = trunc i64 %t9 to i32
  call void @"?say@n13@@YAXH@Z"(i32 %t10)
  %t11 = load i8, ptr %v516, align 1
  %t12 = trunc i8 %t11 to i1
  %t13 = zext i1 %t12 to i32
  call void @"?say@n13@@YAXH@Z"(i32 %t13)
  %t14 = load i64, ptr %v517, align 8
  %t15 = trunc i64 %t14 to i32
  call void @"?say@n13@@YAXH@Z"(i32 %t15)
  ret i32 0
}

$"??$printf@_K_N_J@n13@@YAHPEBD_K_N_J@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H_N@n13@@YAHPEBDH_N@Z"(ptr %a0, i32 %a1, i1 zeroext %a2) comdat {
L0:
  %v407 = alloca ptr, align 8
  %v515 = alloca i32, align 4
  %v516 = alloca i8, align 1
  store ptr %a0, ptr %v407, align 8
  store i32 %a1, ptr %v515, align 4
  %t0 = zext i1 %a2 to i8
  store i8 %t0, ptr %v516, align 1
  br label %L1
L1:
  %t1 = load ptr, ptr %v407, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = load ptr, ptr %v407, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v407, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  call void @"?say@n13@@YAXH@Z"(i32 %t8)
  br label %L1
L3:
  %t9 = load i32, ptr %v515, align 4
  call void @"?say@n13@@YAXH@Z"(i32 %t9)
  %t10 = load i8, ptr %v516, align 1
  %t11 = trunc i8 %t10 to i1
  %t12 = zext i1 %t11 to i32
  call void @"?say@n13@@YAXH@Z"(i32 %t12)
  ret i32 0
}

$"??$printf@H_N@n13@@YAHPEBDH_N@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@HH@n14@@YAHPEBDHH@Z"(ptr %a0, i32 %a1, i32 %a2) comdat {
L0:
  %v463 = alloca ptr, align 8
  %v515 = alloca i32, align 4
  %v516 = alloca i32, align 4
  store ptr %a0, ptr %v463, align 8
  store i32 %a1, ptr %v515, align 4
  store i32 %a2, ptr %v516, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v463, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v463, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v463, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n14@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v515, align 4
  call void @"?say@n14@@YAXH@Z"(i32 %t8)
  %t9 = load i32, ptr %v516, align 4
  call void @"?say@n14@@YAXH@Z"(i32 %t9)
  ret i32 0
}

$"??$printf@HH@n14@@YAHPEBDHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@H@n14@@YAHPEBDH@Z"(ptr %a0, i32 %a1) comdat {
L0:
  %v463 = alloca ptr, align 8
  %v515 = alloca i32, align 4
  store ptr %a0, ptr %v463, align 8
  store i32 %a1, ptr %v515, align 4
  br label %L1
L1:
  %t0 = load ptr, ptr %v463, align 8
  %t1 = load i8, ptr %t0, align 1
  %t2 = sext i8 %t1 to i32
  %t3 = icmp ne i32 %t2, 0
  br i1 %t3, label %L2, label %L3
L2:
  %t4 = load ptr, ptr %v463, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 1
  store ptr %t5, ptr %v463, align 8
  %t6 = load i8, ptr %t4, align 1
  %t7 = sext i8 %t6 to i32
  call void @"?say@n14@@YAXH@Z"(i32 %t7)
  br label %L1
L3:
  %t8 = load i32, ptr %v515, align 4
  call void @"?say@n14@@YAXH@Z"(i32 %t8)
  ret i32 0
}

$"??$printf@H@n14@@YAHPEBDH@Z" = comdat any

define linkonce_odr dso_local i32 @"??$printf@_N@n14@@YAHPEBD_N@Z"(ptr %a0, i1 zeroext %a1) comdat {
L0:
  %v463 = alloca ptr, align 8
  %v515 = alloca i8, align 1
  store ptr %a0, ptr %v463, align 8
  %t0 = zext i1 %a1 to i8
  store i8 %t0, ptr %v515, align 1
  br label %L1
L1:
  %t1 = load ptr, ptr %v463, align 8
  %t2 = load i8, ptr %t1, align 1
  %t3 = sext i8 %t2 to i32
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %L2, label %L3
L2:
  %t5 = load ptr, ptr %v463, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 1
  store ptr %t6, ptr %v463, align 8
  %t7 = load i8, ptr %t5, align 1
  %t8 = sext i8 %t7 to i32
  call void @"?say@n14@@YAXH@Z"(i32 %t8)
  br label %L1
L3:
  %t9 = load i8, ptr %v515, align 1
  %t10 = trunc i8 %t9 to i1
  %t11 = zext i1 %t10 to i32
  call void @"?say@n14@@YAXH@Z"(i32 %t11)
  ret i32 0
}

$"??$printf@_N@n14@@YAHPEBD_N@Z" = comdat any

define internal void @"?say@n5@@YAXH@Z"(i32 %a0) {
L0:
  %v59 = alloca i32, align 4
  store i32 %a0, ptr %v59, align 4
  %t0 = load i32, ptr @"?said@n5@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v59, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n5@@3IA", align 4
  ret void
}

define internal void @"?say@n6@@YAXH@Z"(i32 %a0) {
L0:
  %v91 = alloca i32, align 4
  store i32 %a0, ptr %v91, align 4
  %t0 = load i32, ptr @"?said@n6@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v91, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n6@@3IA", align 4
  ret void
}

define internal void @"?say@n8@@YAXH@Z"(i32 %a0) {
L0:
  %v136 = alloca i32, align 4
  store i32 %a0, ptr %v136, align 4
  %t0 = load i32, ptr @"?said@n8@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v136, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n8@@3IA", align 4
  ret void
}

define internal void @"?say@n9@@YAXH@Z"(i32 %a0) {
L0:
  %v191 = alloca i32, align 4
  store i32 %a0, ptr %v191, align 4
  %t0 = load i32, ptr @"?said@n9@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v191, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n9@@3IA", align 4
  ret void
}

define internal void @"?say@n10@@YAXH@Z"(i32 %a0) {
L0:
  %v244 = alloca i32, align 4
  store i32 %a0, ptr %v244, align 4
  %t0 = load i32, ptr @"?said@n10@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v244, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n10@@3IA", align 4
  ret void
}

define internal void @"?say@n11@@YAXH@Z"(i32 %a0) {
L0:
  %v297 = alloca i32, align 4
  store i32 %a0, ptr %v297, align 4
  %t0 = load i32, ptr @"?said@n11@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v297, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n11@@3IA", align 4
  ret void
}

define internal void @"?say@n12@@YAXH@Z"(i32 %a0) {
L0:
  %v350 = alloca i32, align 4
  store i32 %a0, ptr %v350, align 4
  %t0 = load i32, ptr @"?said@n12@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v350, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n12@@3IA", align 4
  ret void
}

define internal void @"?say@n13@@YAXH@Z"(i32 %a0) {
L0:
  %v404 = alloca i32, align 4
  store i32 %a0, ptr %v404, align 4
  %t0 = load i32, ptr @"?said@n13@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v404, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n13@@3IA", align 4
  ret void
}

define internal void @"?say@n14@@YAXH@Z"(i32 %a0) {
L0:
  %v460 = alloca i32, align 4
  store i32 %a0, ptr %v460, align 4
  %t0 = load i32, ptr @"?said@n14@@3IA", align 4
  %t1 = mul i32 %t0, 31
  %t2 = load i32, ptr %v460, align 4
  %t3 = add i32 %t1, %t2
  store i32 %t3, ptr @"?said@n14@@3IA", align 4
  ret void
}

define internal void @"global.init.ordered"() {
L0:
  call void @"global.init.0"()
  ret void
}

@llvm.global_ctors = appending global [1 x { i32, ptr, ptr }] [{ i32, ptr, ptr } { i32 65535, ptr @"global.init.ordered", ptr null }]

@.str.0 = private unnamed_addr constant [24 x i8] c"%d %d %llx %d %d %d %d\0A\00", align 1

@.str.1 = private unnamed_addr constant [7 x i8] c"%d %d\0A\00", align 1

@.str.2 = private unnamed_addr constant [4 x i8] c"%d\0A\00", align 1

@.str.3 = private unnamed_addr constant [19 x i8] c"%d %d %d %d %d %d\0A\00", align 1

@.str.4 = private unnamed_addr constant [16 x i8] c"%llx %llx %llx\0A\00", align 1

@.str.5 = private unnamed_addr constant [11 x i8] c"%llx %llx\0A\00", align 1

@.str.6 = private unnamed_addr constant [13 x i8] c"%d %d %d %d\0A\00", align 1

@.str.7 = private unnamed_addr constant [14 x i8] c"%llx %d %lld\0A\00", align 1

@.str.8 = private unnamed_addr constant [3 x i8] c"%d\00", align 1

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

