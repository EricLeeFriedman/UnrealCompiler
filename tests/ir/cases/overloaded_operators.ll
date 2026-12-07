target datalayout = "e-m:w-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-f80:128-n8:16:32:64-S128"
target triple = "x86_64-pc-windows-msvc"

define dso_local i64 @"??H@YA?AUVec@@U0@0@Z"(i64 %a0, i64 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v15 = alloca [8 x i8], align 4
  %v16 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v15, align 4
  store i64 %a1, ptr %v16, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load i32, ptr %v15, align 4
  %t1 = load i32, ptr %v16, align 4
  %t2 = add nsw i32 %t0, %t1
  store i32 %t2, ptr %m0, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 4
  %t4 = getelementptr inbounds i8, ptr %v15, i64 4
  %t5 = load i32, ptr %t4, align 4
  %t6 = getelementptr inbounds i8, ptr %v16, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = add nsw i32 %t5, %t7
  store i32 %t8, ptr %t3, align 4
  %t9 = load i64, ptr %m0, align 4
  ret i64 %t9
}

define dso_local i64 @"??G@YA?AUVec@@AEBU0@@Z"(ptr %a0) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v18 = alloca ptr, align 8
  store ptr %a0, ptr %v18, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v18, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr %m0, align 4
  %t3 = getelementptr inbounds i8, ptr %m0, i64 4
  %t4 = load ptr, ptr %v18, align 8
  %t5 = getelementptr inbounds i8, ptr %t4, i64 4
  %t6 = load i32, ptr %t5, align 4
  %t7 = sub nsw i32 0, %t6
  store i32 %t7, ptr %t3, align 4
  %t8 = load i64, ptr %m0, align 4
  ret i64 %t8
}

define dso_local i64 @"??D@YA?AUVec@@AEBU0@H@Z"(ptr %a0, i32 %a1) {
L0:
  %m0 = alloca [8 x i8], align 4
  %v20 = alloca ptr, align 8
  %v21 = alloca i32, align 4
  store ptr %a0, ptr %v20, align 8
  store i32 %a1, ptr %v21, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %m0, i8 0, i64 8, i1 false)
  %t0 = load ptr, ptr %v20, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v21, align 4
  %t3 = mul nsw i32 %t1, %t2
  store i32 %t3, ptr %m0, align 4
  %t4 = getelementptr inbounds i8, ptr %m0, i64 4
  %t5 = load ptr, ptr %v20, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = load i32, ptr %v21, align 4
  %t9 = mul nsw i32 %t7, %t8
  store i32 %t9, ptr %t4, align 4
  %t10 = load i64, ptr %m0, align 4
  ret i64 %t10
}

define dso_local zeroext i1 @"??8@YA_NAEBUVec@@0@Z"(ptr %a0, ptr %a1) {
L0:
  %v23 = alloca ptr, align 8
  %v24 = alloca ptr, align 8
  store ptr %a0, ptr %v23, align 8
  store ptr %a1, ptr %v24, align 8
  %t0 = load ptr, ptr %v23, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v24, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp eq i32 %t1, %t3
  br i1 %t4, label %L1, label %L2
L1:
  %t5 = load ptr, ptr %v23, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %v24, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp eq i32 %t7, %t10
  br label %L2
L2:
  %t12 = phi i1 [ false, %L0 ], [ %t11, %L1 ]
  ret i1 %t12
}

define dso_local zeroext i1 @"??M@YA_NUVec@@0@Z"(i64 %a0, i64 %a1) {
L0:
  %v26 = alloca [8 x i8], align 4
  %v27 = alloca [8 x i8], align 4
  store i64 %a0, ptr %v26, align 4
  store i64 %a1, ptr %v27, align 4
  %t0 = load i32, ptr %v26, align 4
  %t1 = load i32, ptr %v27, align 4
  %t2 = icmp slt i32 %t0, %t1
  ret i1 %t2
}

define dso_local ptr @"??Y@YAAEAUVec@@AEAU0@AEBU0@@Z"(ptr %a0, ptr %a1) {
L0:
  %v29 = alloca ptr, align 8
  %v30 = alloca ptr, align 8
  store ptr %a0, ptr %v29, align 8
  store ptr %a1, ptr %v30, align 8
  %t0 = load ptr, ptr %v30, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v29, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t3, %t1
  store i32 %t4, ptr %t2, align 4
  %t5 = load ptr, ptr %v30, align 8
  %t6 = getelementptr inbounds i8, ptr %t5, i64 4
  %t7 = load i32, ptr %t6, align 4
  %t8 = load ptr, ptr %v29, align 8
  %t9 = getelementptr inbounds i8, ptr %t8, i64 4
  %t10 = load i32, ptr %t9, align 4
  %t11 = add nsw i32 %t10, %t7
  store i32 %t11, ptr %t9, align 4
  %t12 = load ptr, ptr %v29, align 8
  ret ptr %t12
}

define dso_local void @"??H@YA?AUBig@@AEBU0@0@Z"(ptr sret([24 x i8]) align 8 %ret, ptr %a0, ptr %a1) {
L0:
  %v35 = alloca ptr, align 8
  %v36 = alloca ptr, align 8
  %v38 = alloca [24 x i8], align 8
  store ptr %a0, ptr %v35, align 8
  store ptr %a1, ptr %v36, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v38, i8 0, i64 24, i1 false)
  %t0 = load ptr, ptr %v35, align 8
  %t1 = sext i32 0 to i64
  %t2 = mul i64 %t1, 8
  %t3 = getelementptr inbounds i8, ptr %t0, i64 %t2
  %t4 = load i64, ptr %t3, align 8
  %t5 = load ptr, ptr %v36, align 8
  %t6 = sext i32 0 to i64
  %t7 = mul i64 %t6, 8
  %t8 = getelementptr inbounds i8, ptr %t5, i64 %t7
  %t9 = load i64, ptr %t8, align 8
  %t10 = add nsw i64 %t4, %t9
  store i64 %t10, ptr %v38, align 8
  %t11 = getelementptr inbounds i8, ptr %v38, i64 8
  %t12 = load ptr, ptr %v35, align 8
  %t13 = sext i32 1 to i64
  %t14 = mul i64 %t13, 8
  %t15 = getelementptr inbounds i8, ptr %t12, i64 %t14
  %t16 = load i64, ptr %t15, align 8
  %t17 = load ptr, ptr %v36, align 8
  %t18 = sext i32 1 to i64
  %t19 = mul i64 %t18, 8
  %t20 = getelementptr inbounds i8, ptr %t17, i64 %t19
  %t21 = load i64, ptr %t20, align 8
  %t22 = add nsw i64 %t16, %t21
  store i64 %t22, ptr %t11, align 8
  %t23 = getelementptr inbounds i8, ptr %v38, i64 16
  %t24 = load ptr, ptr %v35, align 8
  %t25 = sext i32 2 to i64
  %t26 = mul i64 %t25, 8
  %t27 = getelementptr inbounds i8, ptr %t24, i64 %t26
  %t28 = load i64, ptr %t27, align 8
  %t29 = load ptr, ptr %v36, align 8
  %t30 = sext i32 2 to i64
  %t31 = mul i64 %t30, 8
  %t32 = getelementptr inbounds i8, ptr %t29, i64 %t31
  %t33 = load i64, ptr %t32, align 8
  %t34 = add nsw i64 %t28, %t33
  store i64 %t34, ptr %t23, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 8 %ret, ptr align 8 %v38, i64 24, i1 false)
  ret void
}

define dso_local i32 @"?run@@YAHXZ"() {
L0:
  %m0 = alloca [8 x i8], align 4
  %m1 = alloca [8 x i8], align 4
  %m2 = alloca [8 x i8], align 4
  %m3 = alloca [8 x i8], align 4
  %m4 = alloca [8 x i8], align 4
  %m5 = alloca [8 x i8], align 4
  %m6 = alloca [24 x i8], align 8
  %m7 = alloca [4 x i8], align 4
  %m8 = alloca [4 x i8], align 4
  %m9 = alloca [8 x i8], align 4
  %m10 = alloca [8 x i8], align 4
  %m11 = alloca [4 x i8], align 4
  %v68 = alloca [8 x i8], align 4
  %v69 = alloca [8 x i8], align 4
  %v70 = alloca [8 x i8], align 4
  %v71 = alloca [8 x i8], align 4
  %v72 = alloca [24 x i8], align 8
  %v73 = alloca [24 x i8], align 8
  %v74 = alloca [24 x i8], align 8
  %v75 = alloca [4 x i8], align 4
  %v76 = alloca [4 x i8], align 4
  %v77 = alloca [4 x i8], align 4
  %v78 = alloca [4 x i8], align 4
  %v79 = alloca [16 x i8], align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v68, i8 0, i64 8, i1 false)
  store i32 1, ptr %v68, align 4
  %t0 = getelementptr inbounds i8, ptr %v68, i64 4
  store i32 2, ptr %t0, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v69, i8 0, i64 8, i1 false)
  store i32 10, ptr %v69, align 4
  %t1 = getelementptr inbounds i8, ptr %v69, i64 4
  store i32 20, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m0, ptr align 4 %v68, i64 8, i1 false)
  %t2 = load i64, ptr %m0, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m1, ptr align 4 %v69, i64 8, i1 false)
  %t3 = load i64, ptr %m1, align 4
  %t4 = call i64 @"??H@YA?AUVec@@U0@0@Z"(i64 %t2, i64 %t3)
  store i64 %t4, ptr %v70, align 4
  %t5 = call i64 @"??G@YA?AUVec@@AEBU0@@Z"(ptr %v70)
  store i64 %t5, ptr %m2, align 4
  %t6 = call i64 @"??D@YA?AUVec@@AEBU0@H@Z"(ptr %m2, i32 3)
  store i64 %t6, ptr %v71, align 4
  %t7 = call ptr @"??Y@YAAEAUVec@@AEAU0@AEBU0@@Z"(ptr %v68, ptr %v69)
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m3, ptr align 4 %v68, i64 8, i1 false)
  %t8 = load i64, ptr %m3, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m4, ptr align 4 %v69, i64 8, i1 false)
  %t9 = load i64, ptr %m4, align 4
  %t10 = call i64 @"??H@YA?AUVec@@U0@0@Z"(i64 %t8, i64 %t9)
  store i64 %t10, ptr %m5, align 4
  %t11 = call ptr @"??Y@YAAEAUVec@@AEAU0@AEBU0@@Z"(ptr %v68, ptr %m5)
  call void @llvm.memset.p0.i64(ptr align 8 %v72, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v72, i8 0, i64 24, i1 false)
  %t12 = sext i32 1 to i64
  store i64 %t12, ptr %v72, align 8
  %t13 = getelementptr inbounds i8, ptr %v72, i64 8
  %t14 = sext i32 2 to i64
  store i64 %t14, ptr %t13, align 8
  %t15 = getelementptr inbounds i8, ptr %v72, i64 16
  %t16 = sext i32 3 to i64
  store i64 %t16, ptr %t15, align 8
  call void @llvm.memset.p0.i64(ptr align 8 %v73, i8 0, i64 24, i1 false)
  call void @llvm.memset.p0.i64(ptr align 8 %v73, i8 0, i64 24, i1 false)
  %t17 = sext i32 10 to i64
  store i64 %t17, ptr %v73, align 8
  %t18 = getelementptr inbounds i8, ptr %v73, i64 8
  %t19 = sext i32 20 to i64
  store i64 %t19, ptr %t18, align 8
  %t20 = getelementptr inbounds i8, ptr %v73, i64 16
  %t21 = sext i32 30 to i64
  store i64 %t21, ptr %t20, align 8
  call void @"??H@YA?AUBig@@AEBU0@0@Z"(ptr sret([24 x i8]) align 8 %m6, ptr %v72, ptr %v73)
  call void @"??H@YA?AUBig@@AEBU0@0@Z"(ptr sret([24 x i8]) align 8 %v74, ptr %m6, ptr %v72)
  call void @llvm.memset.p0.i64(ptr align 4 %v75, i8 0, i64 4, i1 false)
  store i32 5, ptr %v75, align 4
  call void @llvm.memset.p0.i64(ptr align 4 %v76, i8 0, i64 4, i1 false)
  store i32 7, ptr %v76, align 4
  call void @"??HNum@@QEBA?AU0@AEBU0@@Z"(ptr %v75, ptr sret([4 x i8]) align 4 %m7, ptr %v76)
  call void @"??GNum@@QEBA?AU0@XZ"(ptr %v75, ptr sret([4 x i8]) align 4 %m8)
  call void @"??HNum@@QEBA?AU0@AEBU0@@Z"(ptr %m7, ptr sret([4 x i8]) align 4 %v77, ptr %m8)
  %t22 = call ptr @"??ENum@@QEAAAEAU0@XZ"(ptr %v77)
  call void @"??ENum@@QEAA?AU0@H@Z"(ptr %v77, ptr sret([4 x i8]) align 4 %v78, i32 0)
  %t23 = call ptr @"??ZNum@@QEAAAEAU0@H@Z"(ptr %v77, i32 3)
  %t24 = call ptr @"??6Num@@QEAAAEAU0@H@Z"(ptr %v75, i32 1)
  %t25 = call ptr @"??6Num@@QEAAAEAU0@H@Z"(ptr %t24, i32 2)
  call void @llvm.memset.p0.i64(ptr align 4 %v79, i8 0, i64 16, i1 false)
  %t26 = call ptr @"??ATable@@QEAAAEAHH@Z"(ptr %v79, i32 2)
  store i32 9, ptr %t26, align 4
  %t27 = call ptr @"??ATable@@QEAAAEAHH@Z"(ptr %v79, i32 2)
  %t28 = load i32, ptr %t27, align 4
  %t29 = add nsw i32 %t28, 1
  %t30 = call ptr @"??ATable@@QEAAAEAHH@Z"(ptr %v79, i32 3)
  store i32 %t29, ptr %t30, align 4
  %t31 = load i32, ptr %v70, align 4
  %t32 = getelementptr inbounds i8, ptr %v70, i64 4
  %t33 = load i32, ptr %t32, align 4
  %t34 = add nsw i32 %t31, %t33
  %t35 = load i32, ptr %v71, align 4
  %t36 = add nsw i32 %t34, %t35
  %t37 = getelementptr inbounds i8, ptr %v71, i64 4
  %t38 = load i32, ptr %t37, align 4
  %t39 = add nsw i32 %t36, %t38
  %t40 = load i32, ptr %v68, align 4
  %t41 = add nsw i32 %t39, %t40
  %t42 = getelementptr inbounds i8, ptr %v68, i64 4
  %t43 = load i32, ptr %t42, align 4
  %t44 = add nsw i32 %t41, %t43
  %t45 = call zeroext i1 @"??8@YA_NAEBUVec@@0@Z"(ptr %v68, ptr %v68)
  %t46 = zext i1 %t45 to i32
  %t47 = mul nsw i32 %t46, 1000
  %t48 = add nsw i32 %t44, %t47
  %t49 = call zeroext i1 @"??8@YA_NAEBUVec@@0@Z"(ptr %v70, ptr %v71)
  %t50 = zext i1 %t49 to i32
  %t51 = add nsw i32 %t48, %t50
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m9, ptr align 4 %v68, i64 8, i1 false)
  %t52 = load i64, ptr %m9, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %m10, ptr align 4 %v69, i64 8, i1 false)
  %t53 = load i64, ptr %m10, align 4
  %t54 = call zeroext i1 @"??M@YA_NUVec@@0@Z"(i64 %t52, i64 %t53)
  %t55 = zext i1 %t54 to i32
  %t56 = add nsw i32 %t51, %t55
  %t57 = sext i32 2 to i64
  %t58 = mul i64 %t57, 8
  %t59 = getelementptr inbounds i8, ptr %v74, i64 %t58
  %t60 = load i64, ptr %t59, align 8
  %t61 = trunc i64 %t60 to i32
  %t62 = add nsw i32 %t56, %t61
  %t63 = load i32, ptr %v77, align 4
  %t64 = add nsw i32 %t62, %t63
  %t65 = load i32, ptr %v78, align 4
  %t66 = add nsw i32 %t64, %t65
  %t67 = call zeroext i1 @"??7Num@@QEBA_NXZ"(ptr %v75)
  %t68 = zext i1 %t67 to i32
  %t69 = add nsw i32 %t66, %t68
  call void @llvm.memset.p0.i64(ptr align 4 %m11, i8 0, i64 4, i1 false)
  store i32 0, ptr %m11, align 4
  %t70 = call zeroext i1 @"??7Num@@QEBA_NXZ"(ptr %m11)
  %t71 = zext i1 %t70 to i32
  %t72 = mul nsw i32 %t71, 50
  %t73 = add nsw i32 %t69, %t72
  %t74 = call i32 @"??ANum@@QEBAHH@Z"(ptr %v75, i32 3)
  %t75 = add nsw i32 %t73, %t74
  %t76 = call i32 @"??RNum@@QEBAHHH@Z"(ptr %v75, i32 2, i32 3)
  %t77 = add nsw i32 %t75, %t76
  %t78 = call zeroext i1 @"??MNum@@QEBA_NAEBU0@@Z"(ptr %v75, ptr %v76)
  %t79 = zext i1 %t78 to i32
  %t80 = add nsw i32 %t77, %t79
  %t81 = load i32, ptr %v75, align 4
  %t82 = add nsw i32 %t80, %t81
  %t83 = call i32 @"??DNum@@QEBAHXZ"(ptr %v76)
  %t84 = add nsw i32 %t82, %t83
  %t85 = call ptr @"??ATable@@QEAAAEAHH@Z"(ptr %v79, i32 3)
  %t86 = load i32, ptr %t85, align 4
  %t87 = add nsw i32 %t84, %t86
  %t88 = sext i32 2 to i64
  %t89 = mul i64 %t88, 4
  %t90 = getelementptr inbounds i8, ptr %v79, i64 %t89
  %t91 = load i32, ptr %t90, align 4
  %t92 = add nsw i32 %t87, %t91
  %t93 = load i32, ptr %v76, align 4
  %t94 = add nsw i32 %t92, %t93
  ret i32 %t94
}

define linkonce_odr dso_local void @"??HNum@@QEBA?AU0@AEBU0@@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v42 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v42, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v42, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = add nsw i32 %t1, %t3
  store i32 %t4, ptr %ret, align 4
  ret void
}

$"??HNum@@QEBA?AU0@AEBU0@@Z" = comdat any

define linkonce_odr dso_local void @"??GNum@@QEBA?AU0@XZ"(ptr %this, ptr sret([4 x i8]) align 4 %ret) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  call void @llvm.memset.p0.i64(ptr align 4 %ret, i8 0, i64 4, i1 false)
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = sub nsw i32 0, %t1
  store i32 %t2, ptr %ret, align 4
  ret void
}

$"??GNum@@QEBA?AU0@XZ" = comdat any

define linkonce_odr dso_local ptr @"??ENum@@QEAAAEAU0@XZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = add nsw i32 %t1, 1
  store i32 %t2, ptr %t0, align 4
  %t3 = load ptr, ptr %this.addr, align 8
  ret ptr %t3
}

$"??ENum@@QEAAAEAU0@XZ" = comdat any

define linkonce_odr dso_local void @"??ENum@@QEAA?AU0@H@Z"(ptr %this, ptr sret([4 x i8]) align 4 %ret, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v46 = alloca i32, align 4
  %v61 = alloca [4 x i8], align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v46, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %v61, ptr align 4 %t0, i64 4, i1 false)
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = add nsw i32 %t2, 10
  store i32 %t3, ptr %t1, align 4
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %ret, ptr align 4 %v61, i64 4, i1 false)
  ret void
}

$"??ENum@@QEAA?AU0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??ZNum@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v48 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v48, align 4
  %t0 = load i32, ptr %v48, align 4
  %t1 = load ptr, ptr %this.addr, align 8
  %t2 = load i32, ptr %t1, align 4
  %t3 = sub nsw i32 %t2, %t0
  store i32 %t3, ptr %t1, align 4
  %t4 = load ptr, ptr %this.addr, align 8
  ret ptr %t4
}

$"??ZNum@@QEAAAEAU0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??6Num@@QEAAAEAU0@H@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v58 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v58, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 2
  %t3 = load i32, ptr %v58, align 4
  %t4 = add nsw i32 %t2, %t3
  %t5 = load ptr, ptr %this.addr, align 8
  store i32 %t4, ptr %t5, align 4
  %t6 = load ptr, ptr %this.addr, align 8
  ret ptr %t6
}

$"??6Num@@QEAAAEAU0@H@Z" = comdat any

define linkonce_odr dso_local ptr @"??ATable@@QEAAAEAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v65 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v65, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %v65, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = mul i64 %t2, 4
  %t4 = getelementptr inbounds i8, ptr %t0, i64 %t3
  ret ptr %t4
}

$"??ATable@@QEAAAEAHH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??7Num@@QEBA_NXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = icmp eq i32 %t1, 0
  ret i1 %t2
}

$"??7Num@@QEBA_NXZ" = comdat any

define linkonce_odr dso_local i32 @"??ANum@@QEBAHH@Z"(ptr %this, i32 %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v51 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v51, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v51, align 4
  %t3 = mul nsw i32 %t1, %t2
  ret i32 %t3
}

$"??ANum@@QEBAHH@Z" = comdat any

define linkonce_odr dso_local i32 @"??RNum@@QEBAHHH@Z"(ptr %this, i32 %a0, i32 %a1) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v53 = alloca i32, align 4
  %v54 = alloca i32, align 4
  store ptr %this, ptr %this.addr, align 8
  store i32 %a0, ptr %v53, align 4
  store i32 %a1, ptr %v54, align 4
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load i32, ptr %v53, align 4
  %t3 = load i32, ptr %v54, align 4
  %t4 = mul nsw i32 %t2, %t3
  %t5 = add nsw i32 %t1, %t4
  ret i32 %t5
}

$"??RNum@@QEBAHHH@Z" = comdat any

define linkonce_odr dso_local zeroext i1 @"??MNum@@QEBA_NAEBU0@@Z"(ptr %this, ptr %a0) comdat {
L0:
  %this.addr = alloca ptr, align 8
  %v56 = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  store ptr %a0, ptr %v56, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = load ptr, ptr %v56, align 8
  %t3 = load i32, ptr %t2, align 4
  %t4 = icmp slt i32 %t1, %t3
  ret i1 %t4
}

$"??MNum@@QEBA_NAEBU0@@Z" = comdat any

define linkonce_odr dso_local i32 @"??DNum@@QEBAHXZ"(ptr %this) comdat {
L0:
  %this.addr = alloca ptr, align 8
  store ptr %this, ptr %this.addr, align 8
  %t0 = load ptr, ptr %this.addr, align 8
  %t1 = load i32, ptr %t0, align 4
  %t2 = mul nsw i32 %t1, 100
  ret i32 %t2
}

$"??DNum@@QEBAHXZ" = comdat any

declare void @llvm.memcpy.p0.p0.i64(ptr, ptr, i64, i1)

declare void @llvm.memset.p0.i64(ptr, i8, i64, i1)

